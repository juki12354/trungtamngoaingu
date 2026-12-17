"""Run on localhost with Development PayOS:Mode=demo only."""
import os
import re
import secrets
from pathlib import Path
from urllib.error import HTTPError

from accounts import Session


def blocked(action, status):
    try:
        action()
    except HTTPError as err:
        assert err.code == status, err.code
        return
    raise AssertionError(f"Expected HTTP {status}")


def check():
    student, guest, admin = Session(), Session(), Session()
    login = Path(os.environ["LOCALAPPDATA"]) / "VinhLanguagesPractice" / "Admin.txt"
    _, admin_email, admin_password = login.read_text(encoding="utf-8-sig").splitlines()[:3]
    admin.post("/dang-nhap", {"Email": admin_email, "Password": admin_password})
    if "mô phỏng trên máy" not in admin.request("/Admin/Payments"):
        raise RuntimeError("Requires VinhLanguages-Demo. Refusing to create a real payment.")
    assert guest.request("/Admin/Payments") and guest.path == "/dang-nhap"
    run = secrets.token_hex(6)
    print("Local demo marker:", run, flush=True)
    ids = []
    for client, role in [(guest, "guest"), (student, "student")]:
        person = {"FullName": "Học viên thử", "Email": f"vl-bill-{role}-{run}@example.com", "Phone": "0912345678"}
        if role == "student":
            pw = secrets.token_urlsafe(24)
            client.post("/dang-ky-tai-khoan", {**person, "Password": pw, "ConfirmPassword": pw})
            client.post("/dang-nhap", {"Email": person["Email"], "Password": pw})
            blocked(lambda: client.request("/Admin/Payments"), 403)
            blocked(lambda: client.request(ids[0]), 404)
        options = client.request("/dang-ky")
        cid = re.search(r'<option value="(\d+)"[^>]+data-price="1000"[^>]+data-class="THU-1K-[^"]+"', options)[1]
        page = client.post("/dang-ky", {**person, "ClassId": cid, "Tuition":"3", "Note":"payment-" + run})
        path = client.path
        ids.append(path)
        assert path.startswith("/thanh-toan/") and "Đăng ký thành công" in page and "Chờ duyệt" in page
        assert "1.000 ₫" in page and "QR mô phỏng" in page and "data:image/png;base64,iVBOR" in page
        order = re.search(r'name="orderCode" value="(\d+)"', page)[1]
        assert order in client.request(path + "?status=PAID&code=00")
        assert "Đã thanh toán thử" not in client.request(path + "?status=PAID")
        assert order in client.post(path + "/tao", {}, form_page=path)
        simulate = path + "/mo-phong"
        args = {"decision": "success", "orderCode": order}
        blocked(lambda: Session().request(path), 404)
        blocked(lambda: Session().post(simulate, args, form_page="/dang-ky"), 404)
        blocked(lambda: client.request(simulate, args), 400)
        if role == "guest":
            cancelled = client.post(simulate, {**args, "decision":"cancel"}, form_page=path)
            assert "Chưa có mã thanh toán" in cancelled
            fresh = client.post(path + "/tao", {}, form_page=path)
            assert "QR mô phỏng" in fresh and order not in fresh
            assert "Đã thanh toán thử" not in client.post(simulate, args, form_page=path)
            args["orderCode"] = re.search(r'name="orderCode" value="(\d+)"', fresh)[1]
        paid = client.post(simulate, args, form_page=path)
        assert "Đã thanh toán thử" in paid and "Chờ duyệt" in paid
        assert "Đã thanh toán thử" in client.post(simulate, {**args, "decision":"cancel"}, form_page="/dang-ky")
        eid = path.rsplit("/", 1)[1]
        report = admin.request("/Admin/Payments?enrollmentId=" + eid)
        assert args["orderCode"] in report and "Đã thanh toán thử" in report
        assert "Thực thu theo bộ lọc <strong>0 ₫" in report
        if role == "student":
            assert "Đã thanh toán thử" in client.request("/hoc-vien")
            assert "Đã duyệt đăng ký #" in admin.post("/Admin/Enrollments/Decide/" + eid,
                {"decision": "Confirmed"}, form_page="/Admin/Enrollments")
            updated = client.request("/hoc-vien")
            assert "Đã duyệt" in updated and "Đã thanh toán thử" in updated and "Phòng " in updated
        print(f"PASS: {role} enrollment #{eid}, QR, amount, privacy, admin reconciliation and status")
    blocked(lambda: guest.request(ids[1]), 404)


if __name__ == "__main__":
    check()
