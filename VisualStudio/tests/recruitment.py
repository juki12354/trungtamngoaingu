"""Local MVC recruitment test. Usage: python recruitment.py [port]. No real CV is sent."""
import html
import os
import re
import secrets
import sys
from pathlib import Path
from urllib.error import HTTPError
from urllib.request import Request

import accounts
from accounts import Session

PDF = b"%PDF-1.4\n%Synthetic CV fixture\n%%EOF"


def match(pattern, page):
    found = re.search(pattern, page, re.I)
    assert found, f"Missing {pattern}"
    return found[1]


def forbidden(action, code):
    try:
        action()
    except HTTPError as err:
        assert err.code == code, err.code
        return
    raise AssertionError(f"Expected HTTP {code}")


def upload(client, name, content=PDF, level="B1", category="1", extension="pdf"):
    form = client.request("/ung-tuyen?newCv=true")
    token = match(r'name="__RequestVerificationToken"[^>]*value="([^"]+)"', form)
    fields = {
        "__RequestVerificationToken": token, "Name": name, "Phone": "0912345678",
        "Qualifications": "Teaching certificate and classroom experience", "Experience": "3",
        "CategoryId": category, "Level": level, "Status": "approved", "Email": "not-used@example.org"
    }
    boundary = secrets.token_hex(18)
    body = "".join(f'--{boundary}\r\nContent-Disposition: form-data; name="{key}"\r\n\r\n{val}\r\n'
                   for key, val in fields.items()).encode()
    body += (f'--{boundary}\r\nContent-Disposition: form-data; name="Cv"; filename="cv.{extension}"\r\n'
             f'Content-Type: application/octet-stream\r\n\r\n').encode()
    body += content + f'\r\n--{boundary}--\r\n'.encode()
    req = Request(accounts.BASE + "/ung-tuyen", body, {"Content-Type": "multipart/form-data; boundary=" + boundary})
    with client.browser.open(req, timeout=20) as res:
        return html.unescape(res.read().decode())


def check():
    creds = Path(os.environ["LOCALAPPDATA"]) / "VinhLanguagesPractice" / "Admin.txt"
    _, admin_email, admin_password = creds.read_text(encoding="utf-8-sig").splitlines()[:3]
    candidate, other, admin = Session(), Session(), Session()
    marker = "vl-cv-" + secrets.token_hex(8)
    print(f"Test data in tb_Account, tb_TeacherApplication, tb_TeacherCv, tb_TeacherAssessment: {marker}", flush=True)
    assert "Đăng nhập để gửi CV" in candidate.request("/ung-tuyen")
    for browser, suffix in [(candidate, ""), (other, "-other")]:
        email = marker + suffix + "@example.com"
        pwd = secrets.token_urlsafe(22)
        browser.post("/dang-ky-tai-khoan", {
            "FullName": "Ứng viên mẫu", "Phone": "0912345678", "Email": email,
            "Password": pwd, "ConfirmPassword": pwd
        })
        browser.post("/dang-nhap", {"Email": email, "Password": pwd, "ReturnUrl": "/ung-tuyen"})
        assert browser.path == "/ung-tuyen"
    admin.post("/dang-nhap", {"Email": admin_email, "Password": admin_password})
    forbidden(lambda: candidate.request("/Admin/Recruitment"), 403)
    forbidden(lambda: candidate.request("/ung-tuyen", {}), 400)
    assert "Chỉ nhận tệp" in upload(candidate, marker, b"not a PDF")
    assert "Chỉ nhận tệp" in upload(candidate, marker, PDF, extension="docx")
    assert "Cấp độ chưa khớp" in upload(candidate, marker, level="N1")
    page = upload(candidate, marker)
    assert "Đã nhận hồ sơ" in page and marker + "@example.com" in page
    assert "Bạn đã có hồ sơ" in upload(candidate, marker)
    app_id = match(r'href="/ung-tuyen/(\d+)/cv"', page)
    cv_path = "/ung-tuyen/" + app_id + "/cv"
    detail = "/ung-tuyen?id=" + app_id
    review = "/Admin/Recruitment/Details/" + app_id
    forbidden(lambda: other.request(cv_path), 404)
    forbidden(lambda: other.request(detail), 404)
    for browser in (candidate, admin):
        with browser.browser.open(accounts.BASE + cv_path) as file:
            assert file.read() == PDF and "attachment" in file.headers["Content-Disposition"]
            assert "no-store" in file.headers["Cache-Control"]
    assert marker in admin.request("/Admin/Recruitment?categoryId=1&status=submitted")
    assert marker not in admin.request("/Admin/Recruitment?status=approved")

    def decide(action, fields):
        page = admin.request(review)
        version = match(r'name="Version" value="([^"]+)"', page)
        return admin.post("/Admin/Recruitment/" + action + "/" + app_id,
                          {"Version": version, "CvVerified": "true", **fields}, form_page=review)

    scores = {"Decision": "approved", "LanguageUse": "18", "LessonPlanning": "28", "FeedbackSkill": "17",
              "Feedback": "Bài viết rõ ràng, đủ ví dụ.", "InternalNote": "private-note-" + marker}
    assignment = {"CategoryId": "1", "Level": "B1", "Basis": "verified-experience-" + marker}
    assert "phải nộp bài" in decide("Review", scores)
    assert "Cần xác nhận" in decide("Assign", {**assignment, "CvVerified": "false"})
    assert "không thuộc" in decide("Assign", {**assignment, "Level": "TOPIK1"})
    assert "Đã giao đề" in decide("Assign", assignment)
    assert "lý do giao lại" in decide("Assign", assignment)
    assigned = candidate.request(detail)
    first = match(r'name="assessmentId" value="(\d+)"', assigned)
    assert "Bắt đầu bài kiểm tra" in assigned and assignment["Basis"] not in assigned
    assert "Đã giao đề" in decide("Assign", {**assignment, "Reason": "Cập nhật đề theo chứng chỉ mới."})
    exam_id = match(r'name="assessmentId" value="(\d+)"', candidate.request(detail))
    assert first != exam_id
    prefix = "/ung-tuyen/" + app_id + "/"
    forbidden(lambda: other.post(prefix + "bat-dau", {"assessmentId": exam_id}, form_page="/ung-tuyen"), 404)
    page = candidate.post(prefix + "bat-dau", {"assessmentId": exam_id}, form_page=detail)
    assert 'name="q8"' in page and 'name="q9"' not in page and "Đáp án" not in page and "Answer" not in page
    payload = {"assessmentId": exam_id, "q0": "1", "Lesson": "This is a short draft"}
    forbidden(lambda: candidate.post(prefix + "luu-nhap", {**payload, "assessmentId": first},
                                      form_page=detail, ajax=True), 409)
    assert candidate.post(prefix + "luu-nhap", payload, form_page=detail, ajax=True)["saved"]
    assert payload["Lesson"] in candidate.request(detail)
    assert "Đã lưu nháp" in candidate.post(prefix + "nop-bai", payload, form_page=detail)
    assert "phải nộp bài" in decide("Review", scores)
    payload.update({f"q{i}": str(i % 4) for i in range(9)})
    payload.update(Lesson="Use classroom examples and a short discussion. " * 3,
                   Correction="Help learners identify the error and show their progress. " * 2, Score="999")
    page = candidate.post(prefix + "nop-bai", payload, form_page=detail)
    correct = int(match(r"Trắc nghiệm đúng (\d+)/9 câu", page))
    assert 0 <= correct <= 9
    assert "Đề đã đóng" in candidate.post(prefix + "nop-bai", payload, form_page=detail)
    assert "Cần chấm đủ" in decide("Review", {**scores, "LanguageUse": ""})
    assert "Kiểm tra lại điểm" in decide("Review", {**scores, "LanguageUse": "21"})
    assert "Đã lưu đánh giá" in decide("Review", {**scores, "Decision": "review"})
    assert "Đã lưu đánh giá" in decide("Review", scores)
    page = candidate.request(detail)
    assert "Đã duyệt" in page and scores["Feedback"] in page and scores["InternalNote"] not in page
    assert f"Tổng điểm {round(30 * correct / 9) + 63}/100" in page
    print(f"PASS: CV #{app_id}, private download, roles, antiforgery, assignment, reissue, draft, grading and approval")


if __name__ == "__main__":
    if len(sys.argv) > 1:
        accounts.BASE = "http://localhost:" + str(int(sys.argv[1]))
    check()
