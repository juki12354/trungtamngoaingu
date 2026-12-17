"""Run against a local MVC profile. Pass --live for one real Gemini request."""
import argparse
import json
import re
from urllib.error import HTTPError
from urllib.request import Request

import accounts


def check(port, live):
    accounts.BASE = f"http://localhost:{port}"
    session = accounts.Session()
    status = session.request("/api/chat/status", ajax=True)
    assert set(status) == {"enabled"} and isinstance(status["enabled"], bool)
    page = session.request("/")
    assert 'id="chat-launch"' in page
    form = re.search(r'<form id="chat-form".*?</form>', page, re.S)[0]
    token = re.search(r'name="__RequestVerificationToken"[^>]*value="([^"]+)"', form)[1]
    assert 'id="chat-launch"' not in session.request("/kiem-tra")

    def ask(message, history=None, expected=200, csrf=True):
        headers = {"Content-Type": "application/json"}
        if csrf:
            headers["RequestVerificationToken"] = token
        payload = json.dumps({"message": message, "history": history}).encode()
        try:
            with session.browser.open(Request(accounts.BASE + "/api/chat", payload, headers), timeout=40) as response:
                assert response.status == expected
                result = json.load(response)
        except HTTPError as error:
            assert error.code == expected, (error.code, expected)
            return
        assert result["reply"].strip() and result["source"] in ("gemini", "catalog")
        assert all(re.fullmatch(r"/[a-z0-9][a-z0-9/-]*", link["url"]) for link in result["links"])
        return result

    ask("IELTS", expected=400, csrf=False)
    ask("  ", expected=400)
    ask("a" * 2001, expected=400)
    ask("IELTS", [{"role": "model", "text": "X"}], expected=400)
    ask("Tư vấn qua sample@example.com", expected=400)
    ask("IELTS", [{"role": "user", "text": "OTP=123456"}, {"role": "model", "text": "Y"}], expected=400)
    print("PASS: chat widget, CSRF, message limits, transcript validation and privacy guard")
    if live:
        assert status["enabled"], "Gemini key/model not configured"
    elif status["enabled"]:
        print("Gemini configured. Skipping provider request. Pass --live to test it.")
        return

    message = "Học phí IELTS Foundation là bao nhiêu?"
    result = ask(message)
    assert "IELTS" in result["links"][0]["label"].upper()
    if live:
        assert result["source"] == "gemini", "Local fallback used. Check provider status in server logs."
        print("PASS: Gemini response received")
        return
    assert result["source"] == "catalog" and "tuần" in result["reply"] and "buổi" in result["reply"]
    jp = ask("Tôi muốn học tiếng Nhật buổi tối")
    assert "Tiếng Nhật" in jp["reply"] and "18:30" in jp["reply"]
    followup = ask("Lịch cuối tuần thế nào?", [
        {"role": "user", "text": "Tôi muốn học tiếng Nhật"}, {"role": "model", "text": jp["reply"]}])
    assert "Tiếng Nhật" in followup["reply"] and "Thứ 7" in followup["reply"]
    assert ask("Thanh toán qua payOS")["links"][0]["url"] == "/hoc-vien"
    assert ask("Tôi muốn nộp CV")["links"][0]["url"] == "/ung-tuyen"
    print("PASS: catalog, schedule, follow-up, payment and recruitment guidance")


if __name__ == "__main__":
    parser = argparse.ArgumentParser()
    parser.add_argument("--port", type=int, default=5286)
    parser.add_argument("--live", action="store_true")
    check(**vars(parser.parse_args()))
