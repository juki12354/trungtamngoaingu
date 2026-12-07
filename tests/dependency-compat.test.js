import { test } from "node:test";
import assert from "node:assert/strict";
import { mkdtemp, writeFile, unlink, rmdir } from "node:fs/promises";
import { tmpdir } from "node:os";
import { join } from "node:path";
import { createRequire } from "node:module";
import { Readable } from "node:stream";
import ExcelJS from "exceljs";

const require = createRequire(import.meta.url);
const excelRequire = createRequire(require.resolve("exceljs"));
const archiverRequire = createRequire(excelRequire.resolve("archiver"));

test("archiver glob expansion preserves absolute ignore rules in a directory containing braces", async (t) => {
  const directory = await mkdtemp(join(tmpdir(), "vinh-glob-{7,8}-"));
  const files = ["keep.txt", "skip.log"];
  t.after(async () => {
    await Promise.all(files.map((name) => unlink(join(directory, name))));
    await rmdir(directory);
  });
  await Promise.all(files.map((name) => writeFile(join(directory, name), name)));
  const { file } = archiverRequire("archiver-utils");
  const result = file.expand(
    { cwd: directory, root: directory, ignore: ["/skip.log"] },
    "*",
  );
  assert.deepEqual(result, ["keep.txt"]);
});

test("ExcelJS archive overrides preserve multilingual XLSX reports and streaming ZIP entries", async () => {
  const workbook = new ExcelJS.Workbook();
  const names = ["Học viên", "Khóa học", "Lịch khai giảng"];
  const rows = [
    ["Tên", "Ngôn ngữ", "Học phí"],
    ["Nguyễn An {7,8}", "日本語 / 한국어 / Français", 3500000],
    ["Trần Bình", "Tiếng Việt", 2400000],
  ];
  for (const name of names) workbook.addWorksheet(name).addRows(rows);
  const buffer = Buffer.from(await workbook.xlsx.writeBuffer());
  assert.equal(buffer.subarray(0, 2).toString(), "PK");

  const loaded = new ExcelJS.Workbook();
  await loaded.xlsx.load(buffer);
  assert.deepEqual(loaded.worksheets.map((sheet) => sheet.name), names);
  for (const sheet of loaded.worksheets)
    assert.deepEqual(sheet.getSheetValues().slice(1).map((row) => row.slice(1)), rows);

  const unzipper = excelRequire("unzipper");
  const entries = [];
  for await (const entry of Readable.from([buffer]).pipe(unzipper.Parse({ forceStream: true }))) {
    entries.push(entry.path);
    await entry.autodrain().promise();
  }
  assert.ok(entries.includes("xl/workbook.xml"));
  assert.equal(entries.filter((path) => /^xl\/worksheets\/sheet\d+\.xml$/.test(path)).length, 3);
});
