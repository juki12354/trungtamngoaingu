"""Kiểm tra các trang công khai và chấm điểm cho từng ngôn ngữ trên localhost."""
import re
from accounts import Session

guest = Session()
for path, expected in [
    ('/', 'Mở lời'), ('/gioi-thieu', 'Vinh Languages'), ('/khoa-hoc', 'IELTS'),
    ('/khoa-hoc/100','THU-1K-SANG'), ('/khoa-hoc?language=ja', 'Tiếng Nhật'),
    ('/tin-tuc','Tin tức'), ('/tin-tuc/1','Vinh Languages'), ('/giao-vien','kinh nghiệm'),
    ('/lich-khai-giang', 'Đăng ký lớp'), ('/dang-ky?classId=1', 'IELTS'),
    ('/kiem-tra', 'Kiểm tra trình độ'), ('/lien-he', 'Liên hệ')
]:
    page = guest.request(path)
    assert expected in page, path
print("Public pages OK")
for code in 'en zh ko ja fr de it es pt ru ar hi th id vi tr'.split():
    path = '/kiem-tra?language=' + code
    questions = guest.request(path)
    category = re.search(r'name="categoryId" value="(\d+)"', questions)[1]
    items = set(re.findall(r'name="(answers\[\d+\])"', questions))
    assert len(items) >= 10
    response = guest.post('/kiem-tra', {'categoryId':category, **{key:'0' for key in items}}, form_page=path)
    assert 'câu đúng' in response and '/dang-ky?classId=' in response, code
print("16 language assessments, scoring and class links OK")
