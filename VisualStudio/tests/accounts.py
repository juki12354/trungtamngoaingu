"""Run against the local Visual Studio profile with Python 3; no external services."""
import html
import json
import os
import re
import secrets
from http.cookiejar import CookieJar
from pathlib import Path
from urllib.error import HTTPError
from urllib.parse import urlencode, urlsplit
from urllib.request import HTTPCookieProcessor, HTTPRedirectHandler, Request, build_opener

BASE = "http://localhost:5287" if os.environ.get("VINH_TEST_PORT") == "5287" else "http://localhost:5286"


class LocalRedirect(HTTPRedirectHandler):
    def redirect_request(self, req, fp, code, msg, headers, new_url):
        assert new_url.startswith(BASE + "/"), "Unexpected redirect outside local MVC site"
        return super().redirect_request(req, fp, code, msg, headers, new_url)


class Session:
    def __init__(self):
        self.browser = build_opener(HTTPCookieProcessor(CookieJar()), LocalRedirect())
        self.path = ""

    def request(self, path, fields=None, ajax=False):
        headers = {"X-Requested-With": "XMLHttpRequest"} if ajax else {}
        body = urlencode(fields).encode() if fields is not None else None
        req = Request(BASE + path, body, headers)
        with self.browser.open(req, timeout=20) as response:
            self.path = urlsplit(response.url).path
            text = response.read().decode()
            return json.loads(text) if ajax else html.unescape(text)

    def post(self, path, fields, form_page=None, ajax=False):
        page = self.request(form_page or path)
        token = re.search(r'name="__RequestVerificationToken"[^>]*value="([^"]+)"', page)
        assert token, f"Missing antiforgery token on {form_page or path}"
        return self.request(path, {**fields, "__RequestVerificationToken": token[1]}, ajax)


def check():
    creds = Path(os.environ["LOCALAPPDATA"]) / "VinhLanguagesPractice" / "Admin.txt"
    _, admin_email, admin_password = creds.read_text(encoding="utf-8-sig").splitlines()[:3]
    student, admin = Session(), Session()
    marker = "vl-mvc-test-" + secrets.token_hex(6)
    email = marker + "@example.com"
    person = {"Email": email, "FullName": "Học viên thử", "Phone": "0912345678"}
    password = secrets.token_urlsafe(22)
    print(f"Test records in tb_Account, tb_Contact and tb_Enrollment: Email={email}", flush=True)

    admin.request("/Admin/Enrollments")
    assert admin.path == "/dang-nhap"
    admin.post("/dang-nhap", {"Email": admin_email, "Password": admin_password})
    assert admin.path.rstrip("/").lower() == "/admin"
    if "mô phỏng trên máy" not in admin.request("/Admin/Payments"):
        raise RuntimeError("Requires VinhLanguages-Demo. Refusing to create a real payment.")
    result = student.post("/Contact/Create", {**person, "Subject": marker, "Message": "Tư vấn khóa học"},
                          form_page="/lien-he", ajax=True)
    assert result["status"] is True
    page = student.post("/dang-ky-tai-khoan", {
        **person, "Password": password, "ConfirmPassword": password, "Role": "Admin"
    })
    assert student.path == "/dang-nhap" and "Đã tạo tài khoản" in page
    student.post("/dang-nhap", {"Email": email, "Password": password, "ReturnUrl": "https://example.com/"})
    assert student.path == "/hoc-vien"
    try:
        student.request("/Admin/Enrollments")
        assert student.path == "/khong-du-quyen"
    except HTTPError as err:
        assert err.code == 403

    options = student.request("/dang-ky")
    option = re.search(r'<option value="(\d+)"[^>]*data-schedule="([^"]+)"[^>]*data-class="([^"]+)"', options)
    assert option, "No class available"
    class_id, schedule, class_name = option.groups()
    submission = {**person, "ClassId": class_id, "Note": marker, "Status": "Confirmed", "Tuition": "0"}
    page = student.post("/dang-ky", submission)
    assert (student.path == "/hoc-vien" or student.path.startswith("/thanh-toan/")) and "Chờ duyệt" in page
    enrollment = re.search(r"Mã đăng ký #(\d+)", page)
    assert enrollment, "Registration ID not displayed"
    assert "đã đăng ký lớp này" in student.post("/dang-ky", submission)

    contacts = admin.request("/Admin/Contacts")
    article = next(a for a in re.findall(r"<article\b.*?</article>", contacts, re.S) if marker in a)
    mark = re.search(r'action="(/Admin/Contacts/MarkRead/(\d+))"', article, re.I)
    assert mark, "Missing mark-as-read action"
    admin.post(mark[1], {}, form_page="/Admin/Contacts")
    assert marker not in admin.request("/Admin/Contacts?unread=true")

    page = admin.post("/Admin/Enrollments/Decide/" + enrollment[1],
                      {"decision": "Confirmed"}, form_page="/Admin/Enrollments")
    assert "Đã duyệt đăng ký #" + enrollment[1] in page
    page = student.request("/hoc-vien")
    assert "Đã duyệt" in page and class_name in page and schedule in page
    for browser, page_path in [(student, "/hoc-vien"), (admin, "/Admin/Enrollments")]:
        browser.post("/dang-xuat", {}, form_page=page_path)
        assert browser.path == "/dang-nhap"
        browser.request(page_path)
        assert browser.path == "/dang-nhap"
    print(f"PASS: contact #{mark[2]}, enrollment #{enrollment[1]}, class #{class_id}, account and authorization")


if __name__ == "__main__":
    check()
