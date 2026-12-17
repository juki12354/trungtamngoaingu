"""Kiểm thử thực hành 9–11 trên VinhLanguages_Practice, không dùng dịch vụ ngoài."""
from html import unescape
from http.cookiejar import CookieJar
import json
import os
from pathlib import Path
import re
from urllib.parse import urlencode
from urllib.request import build_opener, HTTPRedirectHandler, HTTPCookieProcessor, ProxyHandler, Request
from uuid import uuid4

SITE = "http://localhost:5287" if os.environ.get("VINH_TEST_PORT") == "5287" else "http://localhost:5286"
ROOT = Path(__file__).resolve().parents[1] / "VinhLanguages"


class LocalRedirect(HTTPRedirectHandler):
    def redirect_request(self, req, fp, code, msg, headers, newurl):
        if not newurl.startswith(SITE + "/"):
            raise ValueError("Không chuyển hướng ra ngoài website thực hành.")
        return super().redirect_request(req, fp, code, msg, headers, newurl)


browser = build_opener(ProxyHandler({}), LocalRedirect(), HTTPCookieProcessor(CookieJar()))


def page(path, fields=None):
    body = urlencode(fields, doseq=True).encode() if fields is not None else None
    with browser.open(SITE + path, data=body, timeout=25) as response:
        return unescape(response.read().decode())


def csrf(form):
    return re.search(r'name="__RequestVerificationToken"[^>]*value="([^"]+)"', form)[1]


def post(path, fields):
    return page(path, {"__RequestVerificationToken": csrf(page(path)), **fields})


def created_id(table, resource, title):
    for row in re.findall(r"<tr\b[^>]*>(.*?)</tr>", table, re.S | re.I):
        if title in row:
            return re.search(fr'/Admin/{resource}/Edit/(\d+)', row, re.I)[1]
    raise AssertionError(f"Thiếu bản ghi {title}")


def upload():
    boundary = "----" + uuid4().hex
    token = csrf(page("/Admin/file-manager"))
    body = (
        f'--{boundary}\r\nContent-Disposition: form-data; name="__RequestVerificationToken"\r\n\r\n{token}\r\n'
        f'--{boundary}\r\nContent-Disposition: form-data; name="file"; filename="class.jpg"\r\n'
        "Content-Type: image/jpeg\r\n\r\n"
    ).encode() + (ROOT / "wwwroot/images/adults.jpg").read_bytes() + f"\r\n--{boundary}--\r\n".encode()
    req = Request(SITE + "/Admin/FileSystem/Upload", body, {
        "Accept": "application/json", "Content-Type": "multipart/form-data; boundary=" + boundary
    })
    with browser.open(req, timeout=30) as response:
        url = json.load(response)["url"]
    assert re.fullmatch(r"/files/[a-f0-9]{32}\.webp", url)
    return url


def main():
    email, password = (Path(os.environ["LOCALAPPDATA"]) / "VinhLanguagesPractice/Admin.txt").read_text(
        encoding="utf-8-sig").splitlines()[1:3]
    assert 'name="Password"' in page("/Admin/Courses")
    post("/dang-nhap", {"Email": email, "Password": password})
    unique = "Demo-" + uuid4().hex[:10]
    menu_id = course_id = url = None
    try:
        menu = dict(Title=unique, Url="/khoa-hoc", SortOrder=15, IsActive="true")
        menu_id = created_id(post("/Admin/Menus/Create", menu), "Menus", unique)
        assert unique in page("/lien-he")
        menu.update(Title=unique + "-sub", ParentId=3, Url="/lien-he")
        assert menu["Title"] in post("/Admin/Menus/Edit/" + menu_id, menu)
        assert menu["Title"] in page("/lien-he")
        print("OK 09: menu")

        url = upload()
        assert url in page("/Admin/file-manager")
        with browser.open(SITE + url, timeout=10) as image:
            assert image.headers.get_content_type() == "image/webp"
            assert image.read(12)[8:] == b"WEBP"
        form = dict(Name=unique, CategoryId=1, TeacherId=1, Level="A1",
                    Tuition=1100000, Duration=6, Lessons=12, Description="Khóa học thử",
                    Details="<p><b>Thực hành</b></p>", Image=url,
                    Gallery=["/images/ielts.jpg", "/images/kids.jpg"], IsActive="true")
        created = post("/Admin/Courses/Create", form)
        course_id = created_id(page("/Admin/Courses?" + urlencode({"q": unique})), "Courses", unique)
        assert "Đã thêm khóa học" in created and 'action="/Admin/Courses"' in created
        path = "/Admin/Courses/Edit/" + course_id
        details = page(path)
        assert url in details and "summernote-lite.min.js" in details
        assert "<b>Thực hành</b>" in details
        token = csrf(details)
        msg = page("/Admin/FileSystem/Delete", {"url": url, "__RequestVerificationToken": token})
        assert url in msg and "Ảnh đang được sử dụng" in msg
        form.update(Name=unique + "-updated", Tuition=1200000, Gallery=["/images/kids.jpg"])
        assert form["Name"] in post(path, form)
        assert "1200000" in page(path)
        assert unique in page("/Admin/Courses?" + urlencode({"q": unique, "categoryId": 1}))
        print("OK 10-11: courses, gallery, image upload, text formatting")
    finally:
        try:
            if course_id:
                post("/Admin/Courses/Delete/" + course_id, {})
                filtered = page("/Admin/Courses?" + urlencode({"q": unique}))
                assert "/Admin/Courses/Edit/" + course_id not in filtered
            if url:
                token = csrf(page("/Admin/file-manager"))
                images = page("/Admin/FileSystem/Delete", {"url": url, "__RequestVerificationToken": token})
                assert url not in images
        finally:
            if menu_id:
                assert unique not in post("/Admin/Menus/Delete/" + menu_id, {})
    print("OK: cleaned temporary data")


if __name__ == "__main__":
    main()
