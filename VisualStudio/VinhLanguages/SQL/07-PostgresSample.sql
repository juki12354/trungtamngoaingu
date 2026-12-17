-- Generated from SQL/02-Sample.sql by tests/postgres_seed.py. Do not edit.

SET LOCAL TIME ZONE 'Asia/Ho_Chi_Minh';

SET LOCAL standard_conforming_strings = on;

INSERT INTO vinh_mvc."tb_Menu" ("Id", "Title", "Url", "ParentId", "SortOrder", "IsActive") VALUES
(1,'Trang chủ','/',NULL,1,TRUE),
(2,'Giới thiệu','/gioi-thieu',NULL,2,TRUE),
(3,'Khóa học','/khoa-hoc',NULL,3,TRUE),
(4,'Giáo viên','/giao-vien',NULL,4,TRUE),
(5,'Lịch khai giảng','/lich-khai-giang',NULL,5,TRUE),
(6,'Tin tức','/tin-tuc',NULL,6,TRUE),
(7,'Liên hệ','/lien-he',NULL,7,TRUE),
(8,'Kiểm tra trình độ','/kiem-tra',3,1,TRUE),
(9,'Đăng ký lớp','/dang-ky',3,2,TRUE);

SELECT setval(pg_get_serial_sequence('vinh_mvc."tb_Menu"', 'Id'), MAX("Id")) FROM vinh_mvc."tb_Menu";

INSERT INTO vinh_mvc."tb_Category" ("Id", "Name", "Code") VALUES
(1,'Tiếng Anh','en'),
(2,'Tiếng Trung','zh'),
(3,'Tiếng Hàn','ko'),
(4,'Tiếng Nhật','ja'),
(5,'Tiếng Pháp','fr'),
(6,'Tiếng Đức','de'),
(7,'Tiếng Ý','it'),
(8,'Tiếng Tây Ban Nha','es'),
(9,'Tiếng Bồ Đào Nha','pt'),
(10,'Tiếng Nga','ru'),
(11,'Tiếng Ả Rập','ar'),
(12,'Tiếng Hindi','hi'),
(13,'Tiếng Thái','th'),
(14,'Tiếng Indonesia','id'),
(15,'Tiếng Việt','vi'),
(16,'Tiếng Thổ Nhĩ Kỳ','tr');

SELECT setval(pg_get_serial_sequence('vinh_mvc."tb_Category"', 'Id'), MAX("Id")) FROM vinh_mvc."tb_Category";

INSERT INTO vinh_mvc."tb_Teacher" ("Id", "Name", "Image", "Bio", "Degree", "Achievements", "Experience") VALUES
(1,'Nguyễn Minh Anh','/images/teacher1.jpg','Cô Minh Anh tin rằng mỗi học viên đều có một cách học riêng. Các buổi học của cô kết hợp tư duy phản biện với những hoạt động thực hành gần gũi.','Thạc sĩ TESOL · IELTS 8.5','IELTS Academic 8.5
Biên soạn lộ trình IELTS Foundation gồm 24 buổi
Phụ trách chuyên đề phản hồi bài viết và luyện Speaking tại trung tâm',8),
(2,'David Wilson','/images/teacher2.jpg','Thầy David tạo ra một không gian học cởi mở, nơi mọi câu hỏi đều được chào đón. Thầy chú trọng phát âm và khả năng sử dụng tiếng Anh thực tế.','CELTA · University of Leeds','Chứng chỉ giảng dạy tiếng Anh CELTA
Thiết kế bộ tình huống giao tiếp dành cho người đi làm
Điều phối câu lạc bộ English Speaking Club',10),
(3,'Trần Thảo Linh','/images/teacher3.jpg','Cô Linh mang những câu chuyện, trò chơi và dự án sáng tạo vào lớp học, giúp các bạn nhỏ học tiếng Anh với sự tò mò và niềm vui.','Cử nhân Sư phạm Anh · TESOL','Chứng chỉ TESOL
Xây dựng bộ hoạt động học qua truyện và trò chơi cho trẻ 6–11 tuổi
Hướng dẫn dự án thuyết trình My Green School cho học viên thiếu niên',6),
(4,'Lê Hoàng Nam','/images/teacher4.svg','Thầy Nam giúp học viên xây nền tảng đọc hiểu, lập dàn ý và viết bài có dẫn chứng. Mỗi buổi học có bài luyện tập ngắn và phản hồi cụ thể để học viên tự theo dõi tiến bộ.','Cử nhân Ngôn ngữ Anh · IELTS 8.0','IELTS Academic 8.0
Biên soạn bộ chuyên đề IELTS Writing Task 1 và Task 2
Phụ trách workshop lập kế hoạch tự học IELTS cho sinh viên',7),
(5,'Phạm Thu Hà','/images/teacher5.svg','Cô Hà chú trọng phát âm dễ hiểu và phản xạ trong tình huống đời sống. Học viên được luyện nói theo cặp, ghi âm và nhận góp ý trong không khí thân thiện.','Cử nhân Ngôn ngữ Anh · CELTA','Chứng chỉ giảng dạy CELTA
Xây dựng bộ học liệu phát âm và nối âm cho người Việt
Tổ chức chuỗi hoạt động giao tiếp English in Daily Life',6),
(6,'Nguyễn Mai Chi','/images/teacher6.svg','Cô Chi kết hợp vận động, bài hát và kể chuyện để trẻ làm quen tiếng Anh tự nhiên. Cô ưu tiên sự tự tin và tạo cơ hội để mỗi bạn nhỏ đều được tham gia.','Cử nhân Sư phạm Anh · TESOL','Chứng chỉ TESOL
Thiết kế bộ trò chơi từ vựng cho chương trình Kids English
Hướng dẫn hoạt động kể chuyện tiếng Anh Storytelling Day',5),
(7,'Trần Gia Bảo','/images/teacher7.svg','Thầy Bảo đồng hành cùng học sinh ở phần ngữ pháp học đường và kỹ năng trình bày ý tưởng. Các dự án nhóm giúp học viên ứng dụng tiếng Anh vào chủ đề gần gũi.','Cử nhân Sư phạm Anh · IELTS 8.0','IELTS Academic 8.0
Xây dựng chuyên đề thuyết trình bằng tiếng Anh cho học sinh 12–15 tuổi
Hướng dẫn câu lạc bộ tranh biện tiếng Anh tại trung tâm',5),
(8,'Đặng Ngọc Lan','/images/teacher8.svg','Cô Lan chia nhỏ kiến thức và hướng dẫn từng bước cho người bắt đầu lại. Bài học kết hợp phát âm, mẫu câu ngắn và ôn tập có hệ thống để học viên dễ duy trì thói quen.','Cử nhân Ngôn ngữ Anh · TESOL','Chứng chỉ TESOL
Biên soạn chương trình tiếng Anh căn bản 16 buổi
Phát triển bộ bài tập ôn phát âm và ngữ pháp nền tảng',4),
(9,'Võ Quốc Huy','/images/teacher9.svg','Thầy Huy hướng dẫn sử dụng tiếng Anh trong email, cuộc họp và phỏng vấn. Lớp học tập trung vào các tình huống công việc và cách diễn đạt rõ ràng, lịch sự.','Cử nhân Tiếng Anh thương mại · TOEIC 980','TOEIC Listening & Reading 980/990
Thiết kế bộ tình huống viết email và họp bằng tiếng Anh
Phụ trách chuyên đề phỏng vấn tiếng Anh cho sinh viên mới tốt nghiệp',9),
(10,'Lưu Minh Châu','/images/teacher4.svg','Giáo viên tiếng trung đồng hành cùng người mới bắt đầu. Bài học kết hợp luyện phát âm, hoạt động theo cặp và phản hồi cá nhân. Hồ sơ minh họa cho đồ án.','Cử nhân Ngôn ngữ Trung','Biên soạn học liệu tiếng trung nhập môn
Thiết kế bộ hội thoại theo tình huống đời sống
Phụ trách câu lạc bộ giao tiếp và hoạt động tìm hiểu văn hóa',5),
(11,'Nguyễn Hà Yến','/images/teacher5.svg','Giáo viên tiếng hàn đồng hành cùng người mới bắt đầu. Bài học kết hợp luyện phát âm, hoạt động theo cặp và phản hồi cá nhân. Hồ sơ minh họa cho đồ án.','Cử nhân Ngôn ngữ Hàn','Biên soạn học liệu tiếng hàn nhập môn
Thiết kế bộ hội thoại theo tình huống đời sống
Phụ trách câu lạc bộ giao tiếp và hoạt động tìm hiểu văn hóa',6),
(12,'Phạm Nhật Minh','/images/teacher6.svg','Giáo viên tiếng nhật đồng hành cùng người mới bắt đầu. Bài học kết hợp luyện phát âm, hoạt động theo cặp và phản hồi cá nhân. Hồ sơ minh họa cho đồ án.','Cử nhân Ngôn ngữ Nhật','Biên soạn học liệu tiếng nhật nhập môn
Thiết kế bộ hội thoại theo tình huống đời sống
Phụ trách câu lạc bộ giao tiếp và hoạt động tìm hiểu văn hóa',7),
(13,'Lê Thanh Trúc','/images/teacher7.svg','Giáo viên tiếng pháp đồng hành cùng người mới bắt đầu. Bài học kết hợp luyện phát âm, hoạt động theo cặp và phản hồi cá nhân. Hồ sơ minh họa cho đồ án.','Thạc sĩ Giảng dạy tiếng Pháp','Biên soạn học liệu tiếng pháp nhập môn
Thiết kế bộ hội thoại theo tình huống đời sống
Phụ trách câu lạc bộ giao tiếp và hoạt động tìm hiểu văn hóa',8),
(14,'Trần Đức Khang','/images/teacher8.svg','Giáo viên tiếng đức đồng hành cùng người mới bắt đầu. Bài học kết hợp luyện phát âm, hoạt động theo cặp và phản hồi cá nhân. Hồ sơ minh họa cho đồ án.','Cử nhân Ngôn ngữ Đức','Biên soạn học liệu tiếng đức nhập môn
Thiết kế bộ hội thoại theo tình huống đời sống
Phụ trách câu lạc bộ giao tiếp và hoạt động tìm hiểu văn hóa',9),
(15,'Nguyễn Ý Nhi','/images/teacher9.svg','Giáo viên tiếng ý đồng hành cùng người mới bắt đầu. Bài học kết hợp luyện phát âm, hoạt động theo cặp và phản hồi cá nhân. Hồ sơ minh họa cho đồ án.','Cử nhân Ngôn ngữ Ý','Biên soạn học liệu tiếng ý nhập môn
Thiết kế bộ hội thoại theo tình huống đời sống
Phụ trách câu lạc bộ giao tiếp và hoạt động tìm hiểu văn hóa',5),
(16,'Vũ Hoàng Mai','/images/teacher4.svg','Giáo viên tiếng tây ban nha đồng hành cùng người mới bắt đầu. Bài học kết hợp luyện phát âm, hoạt động theo cặp và phản hồi cá nhân. Hồ sơ minh họa cho đồ án.','Cử nhân Ngôn ngữ Tây Ban Nha','Biên soạn học liệu tiếng tây ban nha nhập môn
Thiết kế bộ hội thoại theo tình huống đời sống
Phụ trách câu lạc bộ giao tiếp và hoạt động tìm hiểu văn hóa',6),
(17,'Đỗ Minh Tâm','/images/teacher5.svg','Giáo viên tiếng bồ đào nha đồng hành cùng người mới bắt đầu. Bài học kết hợp luyện phát âm, hoạt động theo cặp và phản hồi cá nhân. Hồ sơ minh họa cho đồ án.','Cử nhân Ngôn ngữ Bồ Đào Nha','Biên soạn học liệu tiếng bồ đào nha nhập môn
Thiết kế bộ hội thoại theo tình huống đời sống
Phụ trách câu lạc bộ giao tiếp và hoạt động tìm hiểu văn hóa',7),
(18,'Bùi Ngọc Ánh','/images/teacher6.svg','Giáo viên tiếng nga đồng hành cùng người mới bắt đầu. Bài học kết hợp luyện phát âm, hoạt động theo cặp và phản hồi cá nhân. Hồ sơ minh họa cho đồ án.','Cử nhân Ngôn ngữ Nga','Biên soạn học liệu tiếng nga nhập môn
Thiết kế bộ hội thoại theo tình huống đời sống
Phụ trách câu lạc bộ giao tiếp và hoạt động tìm hiểu văn hóa',8),
(19,'Hoàng Minh Quân','/images/teacher7.svg','Giáo viên tiếng ả rập đồng hành cùng người mới bắt đầu. Bài học kết hợp luyện phát âm, hoạt động theo cặp và phản hồi cá nhân. Hồ sơ minh họa cho đồ án.','Cử nhân Ngôn ngữ Ả Rập','Biên soạn học liệu tiếng ả rập nhập môn
Thiết kế bộ hội thoại theo tình huống đời sống
Phụ trách câu lạc bộ giao tiếp và hoạt động tìm hiểu văn hóa',9),
(20,'Nguyễn An Bình','/images/teacher8.svg','Giáo viên tiếng hindi đồng hành cùng người mới bắt đầu. Bài học kết hợp luyện phát âm, hoạt động theo cặp và phản hồi cá nhân. Hồ sơ minh họa cho đồ án.','Cử nhân Ngôn ngữ Hindi','Biên soạn học liệu tiếng hindi nhập môn
Thiết kế bộ hội thoại theo tình huống đời sống
Phụ trách câu lạc bộ giao tiếp và hoạt động tìm hiểu văn hóa',5),
(21,'Trịnh Thảo Vy','/images/teacher9.svg','Giáo viên tiếng thái đồng hành cùng người mới bắt đầu. Bài học kết hợp luyện phát âm, hoạt động theo cặp và phản hồi cá nhân. Hồ sơ minh họa cho đồ án.','Cử nhân Ngôn ngữ Thái','Biên soạn học liệu tiếng thái nhập môn
Thiết kế bộ hội thoại theo tình huống đời sống
Phụ trách câu lạc bộ giao tiếp và hoạt động tìm hiểu văn hóa',6),
(22,'Phan Gia Hân','/images/teacher4.svg','Giáo viên tiếng indonesia đồng hành cùng người mới bắt đầu. Bài học kết hợp luyện phát âm, hoạt động theo cặp và phản hồi cá nhân. Hồ sơ minh họa cho đồ án.','Cử nhân Ngôn ngữ Indonesia','Biên soạn học liệu tiếng indonesia nhập môn
Thiết kế bộ hội thoại theo tình huống đời sống
Phụ trách câu lạc bộ giao tiếp và hoạt động tìm hiểu văn hóa',7),
(23,'Đặng Khánh Hòa','/images/teacher5.svg','Giáo viên tiếng việt đồng hành cùng người mới bắt đầu. Bài học kết hợp luyện phát âm, hoạt động theo cặp và phản hồi cá nhân. Hồ sơ minh họa cho đồ án.','Thạc sĩ Việt Nam học','Biên soạn học liệu tiếng việt nhập môn
Thiết kế bộ hội thoại theo tình huống đời sống
Phụ trách câu lạc bộ giao tiếp và hoạt động tìm hiểu văn hóa',8),
(24,'Trần Tuấn Kiệt','/images/teacher6.svg','Giáo viên tiếng thổ nhĩ kỳ đồng hành cùng người mới bắt đầu. Bài học kết hợp luyện phát âm, hoạt động theo cặp và phản hồi cá nhân. Hồ sơ minh họa cho đồ án.','Cử nhân Ngôn ngữ Thổ Nhĩ Kỳ','Biên soạn học liệu tiếng thổ nhĩ kỳ nhập môn
Thiết kế bộ hội thoại theo tình huống đời sống
Phụ trách câu lạc bộ giao tiếp và hoạt động tìm hiểu văn hóa',9);

SELECT setval(pg_get_serial_sequence('vinh_mvc."tb_Teacher"', 'Id'), MAX("Id")) FROM vinh_mvc."tb_Teacher";

INSERT INTO vinh_mvc."tb_Course" ("Id", "Name", "CategoryId", "TeacherId", "Level", "Duration", "Lessons", "Tuition", "Image", "Description", "Details", "IsActive", "IsFeatured", "CreatedAt") VALUES
(1,'IELTS Foundation',1,1,'A2 – B1',12,24,3500000,'/images/ielts.jpg','Xây nền tảng vững chắc, chinh phục mục tiêu IELTS đầu tiên. Phát triển đồng đều bốn kỹ năng với lộ trình cá nhân và phản hồi sau mỗi buổi học.','<p>Tuần 1: Present simple &amp; present continuous. Viết một đoạn 100 từ giới thiệu bản thân.</p><p>Tuần 2: Đọc một bài báo ngắn, ghi lại 10 từ mới và đặt câu.</p><p>Tuần 3: Luyện mô tả biểu đồ đường và cách diễn đạt xu hướng.</p>',TRUE,TRUE,CURRENT_DATE + (-100)),
(2,'Tiếng Anh giao tiếp',1,2,'A2 – B1',10,20,2800000,'/images/adults.jpg','Tự tin mở lời trong những tình huống đời thường. Học qua thảo luận, đóng vai và các dự án thực tế trong một lớp học luôn khuyến khích bạn lên tiếng.','<p>Chủ đề 1: Introduce yourself.</p><p>Chủ đề 2: Ordering food — thực hành hội thoại với bạn học.</p><p>Chủ đề 3: Giving directions — mô tả đường từ nhà đến trường.</p>',TRUE,TRUE,CURRENT_DATE + (-99)),
(3,'Tiếng Anh trẻ em',1,3,'Pre-A1 – A1',12,24,3200000,'/images/kids.jpg','Nuôi dưỡng niềm yêu thích tiếng Anh qua câu chuyện, trò chơi và hoạt động sáng tạo. Giúp con tự tin khám phá thế giới theo cách của riêng mình.','<p>Ôn tập từ vựng: colors, animals, family.</p><p>Vẽ gia đình và giới thiệu từng thành viên bằng tiếng Anh.</p>',TRUE,TRUE,CURRENT_DATE + (-98)),
(4,'Tiếng Anh thiếu niên',1,3,'A1 – B1',12,24,3300000,'/images/teens.jpg','Phát triển tư duy, kỹ năng thuyết trình và sự tự tin. Chương trình kết hợp kiến thức học đường với những dự án gần gũi với tuổi teen.','<p>Dự án: My green school. Chuẩn bị bài thuyết trình 3 phút về một ý tưởng bảo vệ môi trường.</p>',TRUE,FALSE,CURRENT_DATE + (-97)),
(5,'Tiếng Anh căn bản',1,1,'A1',8,16,2200000,'/images/basics.jpg','Bắt đầu lại từ những điều đơn giản nhất. Nắm chắc phát âm, từ vựng và ngữ pháp thiết yếu với tốc độ học vừa sức và sự hỗ trợ sát sao.','<p>Học bảng phiên âm cơ bản.</p><p>Ôn động từ to be; viết 10 câu với I am, You are, She is.</p>',TRUE,FALSE,CURRENT_DATE + (-96)),
(6,'English for Work',1,2,'B1 – B2',10,20,3800000,'/images/work.jpg','Để tiếng Anh trở thành lợi thế nghề nghiệp. Thực hành viết email, phỏng vấn, thuyết trình và làm việc cùng đồng nghiệp quốc tế.','<p>Viết email ứng tuyển 150 từ.</p><p>Chuẩn bị câu trả lời: Tell me about yourself.</p><p>Thực hành cách lên lịch họp qua email.</p>',TRUE,FALSE,CURRENT_DATE + (-95)),
(7,'TOEIC 650+',1,9,'A2 – B1',12,24,3600000,'/images/work.jpg','Củng cố ngữ pháp, từ vựng công sở và kỹ năng nghe, đọc theo định dạng TOEIC Listening & Reading. Mục tiêu 650+ được điều chỉnh sau kiểm tra đầu vào, không phải cam kết điểm thi.','<p>Tuần 1–4: ngữ pháp nền tảng và từ vựng công sở.</p><p>Tuần 5–8: luyện nghe hội thoại, đọc email và thông báo.</p><p>Tuần 9–12: luyện đề theo thời gian và phân tích lỗi.</p>',TRUE,FALSE,CURRENT_DATE + (-94)),
(8,'Tiếng Trung nhập môn',2,10,'HSK 1',12,24,2600000,'/images/language-zh.svg','Làm quen âm, chữ viết và từ vựng tiếng trung. Xây nền tảng nghe, nói, đọc, viết qua các chủ đề gần gũi, dành cho người bắt đầu từ đầu.','<p>Tuần 1–4: Phát âm, chữ viết và lời chào 你好.</p><p>Tuần 5–8: Gia đình, số đếm, thời gian và sinh hoạt.</p><p>Tuần 9–12: Hội thoại thực tế, ôn tập và dự án cuối khóa.</p>',TRUE,TRUE,CURRENT_DATE + (-93)),
(9,'Tiếng Trung giao tiếp',2,10,'HSK 2',12,24,3000000,'/images/language-zh.svg','Thực hành tiếng trung trong giới thiệu bản thân, mua sắm, du lịch và công việc. Luyện nghe nói theo cặp, học mẫu câu và nhận phản hồi sau mỗi buổi.','<p>Tuần 1–4: Phát âm, chữ viết và lời chào 你好.</p><p>Tuần 5–8: Gia đình, số đếm, thời gian và sinh hoạt.</p><p>Tuần 9–12: Hội thoại thực tế, ôn tập và dự án cuối khóa.</p>',TRUE,FALSE,CURRENT_DATE + (-92)),
(10,'Tiếng Hàn nhập môn',3,11,'TOPIK 1',12,24,2800000,'/images/language-ko.svg','Làm quen âm, chữ viết và từ vựng tiếng hàn. Xây nền tảng nghe, nói, đọc, viết qua các chủ đề gần gũi, dành cho người bắt đầu từ đầu.','<p>Tuần 1–4: Phát âm, chữ viết và lời chào 안녕하세요.</p><p>Tuần 5–8: Gia đình, số đếm, thời gian và sinh hoạt.</p><p>Tuần 9–12: Hội thoại thực tế, ôn tập và dự án cuối khóa.</p>',TRUE,FALSE,CURRENT_DATE + (-91)),
(11,'Tiếng Hàn giao tiếp',3,11,'TOPIK 2',12,24,3200000,'/images/language-ko.svg','Thực hành tiếng hàn trong giới thiệu bản thân, mua sắm, du lịch và công việc. Luyện nghe nói theo cặp, học mẫu câu và nhận phản hồi sau mỗi buổi.','<p>Tuần 1–4: Phát âm, chữ viết và lời chào 안녕하세요.</p><p>Tuần 5–8: Gia đình, số đếm, thời gian và sinh hoạt.</p><p>Tuần 9–12: Hội thoại thực tế, ôn tập và dự án cuối khóa.</p>',TRUE,FALSE,CURRENT_DATE + (-90)),
(12,'Tiếng Nhật nhập môn',4,12,'N5',12,24,3000000,'/images/language-ja.svg','Làm quen âm, chữ viết và từ vựng tiếng nhật. Xây nền tảng nghe, nói, đọc, viết qua các chủ đề gần gũi, dành cho người bắt đầu từ đầu.','<p>Tuần 1–4: Phát âm, chữ viết và lời chào こんにちは.</p><p>Tuần 5–8: Gia đình, số đếm, thời gian và sinh hoạt.</p><p>Tuần 9–12: Hội thoại thực tế, ôn tập và dự án cuối khóa.</p>',TRUE,FALSE,CURRENT_DATE + (-89)),
(13,'Tiếng Nhật giao tiếp',4,12,'N4',12,24,3400000,'/images/language-ja.svg','Thực hành tiếng nhật trong giới thiệu bản thân, mua sắm, du lịch và công việc. Luyện nghe nói theo cặp, học mẫu câu và nhận phản hồi sau mỗi buổi.','<p>Tuần 1–4: Phát âm, chữ viết và lời chào こんにちは.</p><p>Tuần 5–8: Gia đình, số đếm, thời gian và sinh hoạt.</p><p>Tuần 9–12: Hội thoại thực tế, ôn tập và dự án cuối khóa.</p>',TRUE,FALSE,CURRENT_DATE + (-88)),
(14,'Tiếng Pháp nhập môn',5,13,'A1',12,24,3200000,'/images/language-fr.svg','Làm quen âm, chữ viết và từ vựng tiếng pháp. Xây nền tảng nghe, nói, đọc, viết qua các chủ đề gần gũi, dành cho người bắt đầu từ đầu.','<p>Tuần 1–4: Phát âm, chữ viết và lời chào Bonjour.</p><p>Tuần 5–8: Gia đình, số đếm, thời gian và sinh hoạt.</p><p>Tuần 9–12: Hội thoại thực tế, ôn tập và dự án cuối khóa.</p>',TRUE,FALSE,CURRENT_DATE + (-87)),
(15,'Tiếng Pháp giao tiếp',5,13,'A2',12,24,3600000,'/images/language-fr.svg','Thực hành tiếng pháp trong giới thiệu bản thân, mua sắm, du lịch và công việc. Luyện nghe nói theo cặp, học mẫu câu và nhận phản hồi sau mỗi buổi.','<p>Tuần 1–4: Phát âm, chữ viết và lời chào Bonjour.</p><p>Tuần 5–8: Gia đình, số đếm, thời gian và sinh hoạt.</p><p>Tuần 9–12: Hội thoại thực tế, ôn tập và dự án cuối khóa.</p>',TRUE,TRUE,CURRENT_DATE + (-86)),
(16,'Tiếng Đức nhập môn',6,14,'A1',12,24,3400000,'/images/language-de.svg','Làm quen âm, chữ viết và từ vựng tiếng đức. Xây nền tảng nghe, nói, đọc, viết qua các chủ đề gần gũi, dành cho người bắt đầu từ đầu.','<p>Tuần 1–4: Phát âm, chữ viết và lời chào Hallo.</p><p>Tuần 5–8: Gia đình, số đếm, thời gian và sinh hoạt.</p><p>Tuần 9–12: Hội thoại thực tế, ôn tập và dự án cuối khóa.</p>',TRUE,FALSE,CURRENT_DATE + (-85)),
(17,'Tiếng Đức giao tiếp',6,14,'A2',12,24,3800000,'/images/language-de.svg','Thực hành tiếng đức trong giới thiệu bản thân, mua sắm, du lịch và công việc. Luyện nghe nói theo cặp, học mẫu câu và nhận phản hồi sau mỗi buổi.','<p>Tuần 1–4: Phát âm, chữ viết và lời chào Hallo.</p><p>Tuần 5–8: Gia đình, số đếm, thời gian và sinh hoạt.</p><p>Tuần 9–12: Hội thoại thực tế, ôn tập và dự án cuối khóa.</p>',TRUE,FALSE,CURRENT_DATE + (-84)),
(18,'Tiếng Ý nhập môn',7,15,'A1',12,24,2600000,'/images/language-it.svg','Làm quen âm, chữ viết và từ vựng tiếng ý. Xây nền tảng nghe, nói, đọc, viết qua các chủ đề gần gũi, dành cho người bắt đầu từ đầu.','<p>Tuần 1–4: Phát âm, chữ viết và lời chào Ciao.</p><p>Tuần 5–8: Gia đình, số đếm, thời gian và sinh hoạt.</p><p>Tuần 9–12: Hội thoại thực tế, ôn tập và dự án cuối khóa.</p>',TRUE,FALSE,CURRENT_DATE + (-83)),
(19,'Tiếng Ý giao tiếp',7,15,'A2',12,24,3000000,'/images/language-it.svg','Thực hành tiếng ý trong giới thiệu bản thân, mua sắm, du lịch và công việc. Luyện nghe nói theo cặp, học mẫu câu và nhận phản hồi sau mỗi buổi.','<p>Tuần 1–4: Phát âm, chữ viết và lời chào Ciao.</p><p>Tuần 5–8: Gia đình, số đếm, thời gian và sinh hoạt.</p><p>Tuần 9–12: Hội thoại thực tế, ôn tập và dự án cuối khóa.</p>',TRUE,FALSE,CURRENT_DATE + (-82)),
(20,'Tiếng Tây Ban Nha nhập môn',8,16,'A1',12,24,2800000,'/images/language-es.svg','Làm quen âm, chữ viết và từ vựng tiếng tây ban nha. Xây nền tảng nghe, nói, đọc, viết qua các chủ đề gần gũi, dành cho người bắt đầu từ đầu.','<p>Tuần 1–4: Phát âm, chữ viết và lời chào Hola.</p><p>Tuần 5–8: Gia đình, số đếm, thời gian và sinh hoạt.</p><p>Tuần 9–12: Hội thoại thực tế, ôn tập và dự án cuối khóa.</p>',TRUE,FALSE,CURRENT_DATE + (-81)),
(21,'Tiếng Tây Ban Nha giao tiếp',8,16,'A2',12,24,3200000,'/images/language-es.svg','Thực hành tiếng tây ban nha trong giới thiệu bản thân, mua sắm, du lịch và công việc. Luyện nghe nói theo cặp, học mẫu câu và nhận phản hồi sau mỗi buổi.','<p>Tuần 1–4: Phát âm, chữ viết và lời chào Hola.</p><p>Tuần 5–8: Gia đình, số đếm, thời gian và sinh hoạt.</p><p>Tuần 9–12: Hội thoại thực tế, ôn tập và dự án cuối khóa.</p>',TRUE,TRUE,CURRENT_DATE + (-80)),
(22,'Tiếng Bồ Đào Nha nhập môn',9,17,'A1',12,24,3000000,'/images/language-pt.svg','Làm quen âm, chữ viết và từ vựng tiếng bồ đào nha. Xây nền tảng nghe, nói, đọc, viết qua các chủ đề gần gũi, dành cho người bắt đầu từ đầu.','<p>Tuần 1–4: Phát âm, chữ viết và lời chào Olá.</p><p>Tuần 5–8: Gia đình, số đếm, thời gian và sinh hoạt.</p><p>Tuần 9–12: Hội thoại thực tế, ôn tập và dự án cuối khóa.</p>',TRUE,FALSE,CURRENT_DATE + (-79)),
(23,'Tiếng Bồ Đào Nha giao tiếp',9,17,'A2',12,24,3400000,'/images/language-pt.svg','Thực hành tiếng bồ đào nha trong giới thiệu bản thân, mua sắm, du lịch và công việc. Luyện nghe nói theo cặp, học mẫu câu và nhận phản hồi sau mỗi buổi.','<p>Tuần 1–4: Phát âm, chữ viết và lời chào Olá.</p><p>Tuần 5–8: Gia đình, số đếm, thời gian và sinh hoạt.</p><p>Tuần 9–12: Hội thoại thực tế, ôn tập và dự án cuối khóa.</p>',TRUE,FALSE,CURRENT_DATE + (-78)),
(24,'Tiếng Nga nhập môn',10,18,'A1',12,24,3200000,'/images/language-ru.svg','Làm quen âm, chữ viết và từ vựng tiếng nga. Xây nền tảng nghe, nói, đọc, viết qua các chủ đề gần gũi, dành cho người bắt đầu từ đầu.','<p>Tuần 1–4: Phát âm, chữ viết và lời chào Здравствуйте.</p><p>Tuần 5–8: Gia đình, số đếm, thời gian và sinh hoạt.</p><p>Tuần 9–12: Hội thoại thực tế, ôn tập và dự án cuối khóa.</p>',TRUE,FALSE,CURRENT_DATE + (-77)),
(25,'Tiếng Nga giao tiếp',10,18,'A2',12,24,3600000,'/images/language-ru.svg','Thực hành tiếng nga trong giới thiệu bản thân, mua sắm, du lịch và công việc. Luyện nghe nói theo cặp, học mẫu câu và nhận phản hồi sau mỗi buổi.','<p>Tuần 1–4: Phát âm, chữ viết và lời chào Здравствуйте.</p><p>Tuần 5–8: Gia đình, số đếm, thời gian và sinh hoạt.</p><p>Tuần 9–12: Hội thoại thực tế, ôn tập và dự án cuối khóa.</p>',TRUE,FALSE,CURRENT_DATE + (-76)),
(26,'Tiếng Ả Rập nhập môn',11,19,'A1',12,24,3400000,'/images/language-ar.svg','Làm quen âm, chữ viết và từ vựng tiếng ả rập. Xây nền tảng nghe, nói, đọc, viết qua các chủ đề gần gũi, dành cho người bắt đầu từ đầu.','<p>Tuần 1–4: Phát âm, chữ viết và lời chào مرحبا.</p><p>Tuần 5–8: Gia đình, số đếm, thời gian và sinh hoạt.</p><p>Tuần 9–12: Hội thoại thực tế, ôn tập và dự án cuối khóa.</p>',TRUE,FALSE,CURRENT_DATE + (-75)),
(27,'Tiếng Ả Rập giao tiếp',11,19,'A2',12,24,3800000,'/images/language-ar.svg','Thực hành tiếng ả rập trong giới thiệu bản thân, mua sắm, du lịch và công việc. Luyện nghe nói theo cặp, học mẫu câu và nhận phản hồi sau mỗi buổi.','<p>Tuần 1–4: Phát âm, chữ viết và lời chào مرحبا.</p><p>Tuần 5–8: Gia đình, số đếm, thời gian và sinh hoạt.</p><p>Tuần 9–12: Hội thoại thực tế, ôn tập và dự án cuối khóa.</p>',TRUE,FALSE,CURRENT_DATE + (-74)),
(28,'Tiếng Hindi nhập môn',12,20,'A1',12,24,2600000,'/images/language-hi.svg','Làm quen âm, chữ viết và từ vựng tiếng hindi. Xây nền tảng nghe, nói, đọc, viết qua các chủ đề gần gũi, dành cho người bắt đầu từ đầu.','<p>Tuần 1–4: Phát âm, chữ viết và lời chào नमस्ते.</p><p>Tuần 5–8: Gia đình, số đếm, thời gian và sinh hoạt.</p><p>Tuần 9–12: Hội thoại thực tế, ôn tập và dự án cuối khóa.</p>',TRUE,FALSE,CURRENT_DATE + (-73)),
(29,'Tiếng Hindi giao tiếp',12,20,'A2',12,24,3000000,'/images/language-hi.svg','Thực hành tiếng hindi trong giới thiệu bản thân, mua sắm, du lịch và công việc. Luyện nghe nói theo cặp, học mẫu câu và nhận phản hồi sau mỗi buổi.','<p>Tuần 1–4: Phát âm, chữ viết và lời chào नमस्ते.</p><p>Tuần 5–8: Gia đình, số đếm, thời gian và sinh hoạt.</p><p>Tuần 9–12: Hội thoại thực tế, ôn tập và dự án cuối khóa.</p>',TRUE,FALSE,CURRENT_DATE + (-72)),
(30,'Tiếng Thái nhập môn',13,21,'A1',12,24,2800000,'/images/language-th.svg','Làm quen âm, chữ viết và từ vựng tiếng thái. Xây nền tảng nghe, nói, đọc, viết qua các chủ đề gần gũi, dành cho người bắt đầu từ đầu.','<p>Tuần 1–4: Phát âm, chữ viết và lời chào สวัสดี.</p><p>Tuần 5–8: Gia đình, số đếm, thời gian và sinh hoạt.</p><p>Tuần 9–12: Hội thoại thực tế, ôn tập và dự án cuối khóa.</p>',TRUE,FALSE,CURRENT_DATE + (-71)),
(31,'Tiếng Thái giao tiếp',13,21,'A2',12,24,3200000,'/images/language-th.svg','Thực hành tiếng thái trong giới thiệu bản thân, mua sắm, du lịch và công việc. Luyện nghe nói theo cặp, học mẫu câu và nhận phản hồi sau mỗi buổi.','<p>Tuần 1–4: Phát âm, chữ viết và lời chào สวัสดี.</p><p>Tuần 5–8: Gia đình, số đếm, thời gian và sinh hoạt.</p><p>Tuần 9–12: Hội thoại thực tế, ôn tập và dự án cuối khóa.</p>',TRUE,FALSE,CURRENT_DATE + (-70)),
(32,'Tiếng Indonesia nhập môn',14,22,'A1',12,24,3000000,'/images/language-id.svg','Làm quen âm, chữ viết và từ vựng tiếng indonesia. Xây nền tảng nghe, nói, đọc, viết qua các chủ đề gần gũi, dành cho người bắt đầu từ đầu.','<p>Tuần 1–4: Phát âm, chữ viết và lời chào Halo.</p><p>Tuần 5–8: Gia đình, số đếm, thời gian và sinh hoạt.</p><p>Tuần 9–12: Hội thoại thực tế, ôn tập và dự án cuối khóa.</p>',TRUE,FALSE,CURRENT_DATE + (-69)),
(33,'Tiếng Indonesia giao tiếp',14,22,'A2',12,24,3400000,'/images/language-id.svg','Thực hành tiếng indonesia trong giới thiệu bản thân, mua sắm, du lịch và công việc. Luyện nghe nói theo cặp, học mẫu câu và nhận phản hồi sau mỗi buổi.','<p>Tuần 1–4: Phát âm, chữ viết và lời chào Halo.</p><p>Tuần 5–8: Gia đình, số đếm, thời gian và sinh hoạt.</p><p>Tuần 9–12: Hội thoại thực tế, ôn tập và dự án cuối khóa.</p>',TRUE,FALSE,CURRENT_DATE + (-68)),
(34,'Tiếng Việt nhập môn',15,23,'A1',12,24,3200000,'/images/language-vi.svg','Làm quen âm, chữ viết và từ vựng tiếng việt. Xây nền tảng nghe, nói, đọc, viết qua các chủ đề gần gũi, dành cho người bắt đầu từ đầu.','<p>Tuần 1–4: Phát âm, chữ viết và lời chào Xin chào.</p><p>Tuần 5–8: Gia đình, số đếm, thời gian và sinh hoạt.</p><p>Tuần 9–12: Hội thoại thực tế, ôn tập và dự án cuối khóa.</p>',TRUE,FALSE,CURRENT_DATE + (-67)),
(35,'Tiếng Việt giao tiếp',15,23,'A2',12,24,3600000,'/images/language-vi.svg','Thực hành tiếng việt trong giới thiệu bản thân, mua sắm, du lịch và công việc. Luyện nghe nói theo cặp, học mẫu câu và nhận phản hồi sau mỗi buổi.','<p>Tuần 1–4: Phát âm, chữ viết và lời chào Xin chào.</p><p>Tuần 5–8: Gia đình, số đếm, thời gian và sinh hoạt.</p><p>Tuần 9–12: Hội thoại thực tế, ôn tập và dự án cuối khóa.</p>',TRUE,FALSE,CURRENT_DATE + (-66)),
(36,'Tiếng Thổ Nhĩ Kỳ nhập môn',16,24,'A1',12,24,3400000,'/images/language-tr.svg','Làm quen âm, chữ viết và từ vựng tiếng thổ nhĩ kỳ. Xây nền tảng nghe, nói, đọc, viết qua các chủ đề gần gũi, dành cho người bắt đầu từ đầu.','<p>Tuần 1–4: Phát âm, chữ viết và lời chào Merhaba.</p><p>Tuần 5–8: Gia đình, số đếm, thời gian và sinh hoạt.</p><p>Tuần 9–12: Hội thoại thực tế, ôn tập và dự án cuối khóa.</p>',TRUE,FALSE,CURRENT_DATE + (-65)),
(37,'Tiếng Thổ Nhĩ Kỳ giao tiếp',16,24,'A2',12,24,3800000,'/images/language-tr.svg','Thực hành tiếng thổ nhĩ kỳ trong giới thiệu bản thân, mua sắm, du lịch và công việc. Luyện nghe nói theo cặp, học mẫu câu và nhận phản hồi sau mỗi buổi.','<p>Tuần 1–4: Phát âm, chữ viết và lời chào Merhaba.</p><p>Tuần 5–8: Gia đình, số đếm, thời gian và sinh hoạt.</p><p>Tuần 9–12: Hội thoại thực tế, ôn tập và dự án cuối khóa.</p>',TRUE,FALSE,CURRENT_DATE + (-64)),
(38,'Tiếng Anh C1',1,1,'C1',12,24,3800000,'/images/language-en.svg','Phân tích nội dung phức tạp, diễn đạt linh hoạt theo ngữ cảnh. Khóa tiếng anh hướng tới C1; cần trao đổi thêm với giáo viên khi xếp lớp.','<p>Nghe nói, từ vựng, ngữ pháp và đọc viết theo lộ trình C1.</p><p>Ôn tập theo chủ đề, thực hành và đánh giá cuối khóa.</p>',TRUE,FALSE,CURRENT_DATE + (-63)),
(39,'Tiếng Anh C2',1,1,'C2',12,24,4000000,'/images/language-en.svg','Phân biệt sắc thái, tổng hợp và phản biện nội dung trừu tượng. Khóa tiếng anh hướng tới C2; cần trao đổi thêm với giáo viên khi xếp lớp.','<p>Nghe nói, từ vựng, ngữ pháp và đọc viết theo lộ trình C2.</p><p>Ôn tập theo chủ đề, thực hành và đánh giá cuối khóa.</p>',TRUE,FALSE,CURRENT_DATE + (-62)),
(40,'Tiếng Trung HSK 3',2,10,'HSK 3',12,24,3400000,'/images/language-zh.svg','Xử lý tình huống quen thuộc, trình bày trải nghiệm và ý kiến. Khóa tiếng trung hướng tới HSK 3; cần trao đổi thêm với giáo viên khi xếp lớp.','<p>Nghe nói, từ vựng, ngữ pháp và đọc viết theo lộ trình HSK 3.</p><p>Ôn tập theo chủ đề, thực hành và đánh giá cuối khóa.</p>',TRUE,FALSE,CURRENT_DATE + (-61)),
(41,'Tiếng Trung HSK 4',2,10,'HSK 4',12,24,3600000,'/images/language-zh.svg','Đọc nội dung dài hơn và giải thích quan điểm với lập luận. Khóa tiếng trung hướng tới HSK 4; cần trao đổi thêm với giáo viên khi xếp lớp.','<p>Nghe nói, từ vựng, ngữ pháp và đọc viết theo lộ trình HSK 4.</p><p>Ôn tập theo chủ đề, thực hành và đánh giá cuối khóa.</p>',TRUE,FALSE,CURRENT_DATE + (-60)),
(42,'Tiếng Trung HSK 5',2,10,'HSK 5',12,24,3800000,'/images/language-zh.svg','Phân tích nội dung phức tạp, diễn đạt linh hoạt theo ngữ cảnh. Khóa tiếng trung hướng tới HSK 5; cần trao đổi thêm với giáo viên khi xếp lớp.','<p>Nghe nói, từ vựng, ngữ pháp và đọc viết theo lộ trình HSK 5.</p><p>Ôn tập theo chủ đề, thực hành và đánh giá cuối khóa.</p>',TRUE,FALSE,CURRENT_DATE + (-59)),
(43,'Tiếng Trung HSK 6',2,10,'HSK 6',12,24,4000000,'/images/language-zh.svg','Phân biệt sắc thái, tổng hợp và phản biện nội dung trừu tượng. Khóa tiếng trung hướng tới HSK 6; cần trao đổi thêm với giáo viên khi xếp lớp.','<p>Nghe nói, từ vựng, ngữ pháp và đọc viết theo lộ trình HSK 6.</p><p>Ôn tập theo chủ đề, thực hành và đánh giá cuối khóa.</p>',TRUE,FALSE,CURRENT_DATE + (-58)),
(44,'Tiếng Trung HSK 7-9',2,10,'HSK 7-9',12,24,4200000,'/images/language-zh.svg','Phân biệt sắc thái, tổng hợp và phản biện nội dung trừu tượng. Khóa tiếng trung hướng tới HSK 7-9; cần trao đổi thêm với giáo viên khi xếp lớp.','<p>Nghe nói, từ vựng, ngữ pháp và đọc viết theo lộ trình HSK 7-9.</p><p>Ôn tập theo chủ đề, thực hành và đánh giá cuối khóa.</p>',TRUE,FALSE,CURRENT_DATE + (-57)),
(45,'Tiếng Hàn TOPIK 3',3,11,'TOPIK 3',12,24,3400000,'/images/language-ko.svg','Xử lý tình huống quen thuộc, trình bày trải nghiệm và ý kiến. Khóa tiếng hàn hướng tới TOPIK 3; cần trao đổi thêm với giáo viên khi xếp lớp.','<p>Nghe nói, từ vựng, ngữ pháp và đọc viết theo lộ trình TOPIK 3.</p><p>Ôn tập theo chủ đề, thực hành và đánh giá cuối khóa.</p>',TRUE,FALSE,CURRENT_DATE + (-56)),
(46,'Tiếng Hàn TOPIK 4',3,11,'TOPIK 4',12,24,3600000,'/images/language-ko.svg','Đọc nội dung dài hơn và giải thích quan điểm với lập luận. Khóa tiếng hàn hướng tới TOPIK 4; cần trao đổi thêm với giáo viên khi xếp lớp.','<p>Nghe nói, từ vựng, ngữ pháp và đọc viết theo lộ trình TOPIK 4.</p><p>Ôn tập theo chủ đề, thực hành và đánh giá cuối khóa.</p>',TRUE,FALSE,CURRENT_DATE + (-55)),
(47,'Tiếng Hàn TOPIK 5',3,11,'TOPIK 5',12,24,3800000,'/images/language-ko.svg','Phân tích nội dung phức tạp, diễn đạt linh hoạt theo ngữ cảnh. Khóa tiếng hàn hướng tới TOPIK 5; cần trao đổi thêm với giáo viên khi xếp lớp.','<p>Nghe nói, từ vựng, ngữ pháp và đọc viết theo lộ trình TOPIK 5.</p><p>Ôn tập theo chủ đề, thực hành và đánh giá cuối khóa.</p>',TRUE,FALSE,CURRENT_DATE + (-54)),
(48,'Tiếng Hàn TOPIK 6',3,11,'TOPIK 6',12,24,4000000,'/images/language-ko.svg','Phân biệt sắc thái, tổng hợp và phản biện nội dung trừu tượng. Khóa tiếng hàn hướng tới TOPIK 6; cần trao đổi thêm với giáo viên khi xếp lớp.','<p>Nghe nói, từ vựng, ngữ pháp và đọc viết theo lộ trình TOPIK 6.</p><p>Ôn tập theo chủ đề, thực hành và đánh giá cuối khóa.</p>',TRUE,FALSE,CURRENT_DATE + (-53)),
(49,'Tiếng Nhật N3',4,12,'N3',12,24,3400000,'/images/language-ja.svg','Xử lý tình huống quen thuộc, trình bày trải nghiệm và ý kiến. Khóa tiếng nhật hướng tới N3; cần trao đổi thêm với giáo viên khi xếp lớp.','<p>Nghe nói, từ vựng, ngữ pháp và đọc viết theo lộ trình N3.</p><p>Ôn tập theo chủ đề, thực hành và đánh giá cuối khóa.</p>',TRUE,FALSE,CURRENT_DATE + (-52)),
(50,'Tiếng Nhật N2',4,12,'N2',12,24,3600000,'/images/language-ja.svg','Đọc nội dung dài hơn và giải thích quan điểm với lập luận. Khóa tiếng nhật hướng tới N2; cần trao đổi thêm với giáo viên khi xếp lớp.','<p>Nghe nói, từ vựng, ngữ pháp và đọc viết theo lộ trình N2.</p><p>Ôn tập theo chủ đề, thực hành và đánh giá cuối khóa.</p>',TRUE,FALSE,CURRENT_DATE + (-51)),
(51,'Tiếng Nhật N1',4,12,'N1',12,24,3800000,'/images/language-ja.svg','Phân tích nội dung phức tạp, diễn đạt linh hoạt theo ngữ cảnh. Khóa tiếng nhật hướng tới N1; cần trao đổi thêm với giáo viên khi xếp lớp.','<p>Nghe nói, từ vựng, ngữ pháp và đọc viết theo lộ trình N1.</p><p>Ôn tập theo chủ đề, thực hành và đánh giá cuối khóa.</p>',TRUE,FALSE,CURRENT_DATE + (-50)),
(52,'Tiếng Pháp B1',5,13,'B1',12,24,3400000,'/images/language-fr.svg','Xử lý tình huống quen thuộc, trình bày trải nghiệm và ý kiến. Khóa tiếng pháp hướng tới B1; cần trao đổi thêm với giáo viên khi xếp lớp.','<p>Nghe nói, từ vựng, ngữ pháp và đọc viết theo lộ trình B1.</p><p>Ôn tập theo chủ đề, thực hành và đánh giá cuối khóa.</p>',TRUE,FALSE,CURRENT_DATE + (-49)),
(53,'Tiếng Pháp B2',5,13,'B2',12,24,3600000,'/images/language-fr.svg','Đọc nội dung dài hơn và giải thích quan điểm với lập luận. Khóa tiếng pháp hướng tới B2; cần trao đổi thêm với giáo viên khi xếp lớp.','<p>Nghe nói, từ vựng, ngữ pháp và đọc viết theo lộ trình B2.</p><p>Ôn tập theo chủ đề, thực hành và đánh giá cuối khóa.</p>',TRUE,FALSE,CURRENT_DATE + (-48)),
(54,'Tiếng Pháp C1',5,13,'C1',12,24,3800000,'/images/language-fr.svg','Phân tích nội dung phức tạp, diễn đạt linh hoạt theo ngữ cảnh. Khóa tiếng pháp hướng tới C1; cần trao đổi thêm với giáo viên khi xếp lớp.','<p>Nghe nói, từ vựng, ngữ pháp và đọc viết theo lộ trình C1.</p><p>Ôn tập theo chủ đề, thực hành và đánh giá cuối khóa.</p>',TRUE,FALSE,CURRENT_DATE + (-47)),
(55,'Tiếng Pháp C2',5,13,'C2',12,24,4000000,'/images/language-fr.svg','Phân biệt sắc thái, tổng hợp và phản biện nội dung trừu tượng. Khóa tiếng pháp hướng tới C2; cần trao đổi thêm với giáo viên khi xếp lớp.','<p>Nghe nói, từ vựng, ngữ pháp và đọc viết theo lộ trình C2.</p><p>Ôn tập theo chủ đề, thực hành và đánh giá cuối khóa.</p>',TRUE,FALSE,CURRENT_DATE + (-46)),
(56,'Tiếng Đức B1',6,14,'B1',12,24,3400000,'/images/language-de.svg','Xử lý tình huống quen thuộc, trình bày trải nghiệm và ý kiến. Khóa tiếng đức hướng tới B1; cần trao đổi thêm với giáo viên khi xếp lớp.','<p>Nghe nói, từ vựng, ngữ pháp và đọc viết theo lộ trình B1.</p><p>Ôn tập theo chủ đề, thực hành và đánh giá cuối khóa.</p>',TRUE,FALSE,CURRENT_DATE + (-45)),
(57,'Tiếng Đức B2',6,14,'B2',12,24,3600000,'/images/language-de.svg','Đọc nội dung dài hơn và giải thích quan điểm với lập luận. Khóa tiếng đức hướng tới B2; cần trao đổi thêm với giáo viên khi xếp lớp.','<p>Nghe nói, từ vựng, ngữ pháp và đọc viết theo lộ trình B2.</p><p>Ôn tập theo chủ đề, thực hành và đánh giá cuối khóa.</p>',TRUE,FALSE,CURRENT_DATE + (-44)),
(58,'Tiếng Đức C1',6,14,'C1',12,24,3800000,'/images/language-de.svg','Phân tích nội dung phức tạp, diễn đạt linh hoạt theo ngữ cảnh. Khóa tiếng đức hướng tới C1; cần trao đổi thêm với giáo viên khi xếp lớp.','<p>Nghe nói, từ vựng, ngữ pháp và đọc viết theo lộ trình C1.</p><p>Ôn tập theo chủ đề, thực hành và đánh giá cuối khóa.</p>',TRUE,FALSE,CURRENT_DATE + (-43)),
(59,'Tiếng Đức C2',6,14,'C2',12,24,4000000,'/images/language-de.svg','Phân biệt sắc thái, tổng hợp và phản biện nội dung trừu tượng. Khóa tiếng đức hướng tới C2; cần trao đổi thêm với giáo viên khi xếp lớp.','<p>Nghe nói, từ vựng, ngữ pháp và đọc viết theo lộ trình C2.</p><p>Ôn tập theo chủ đề, thực hành và đánh giá cuối khóa.</p>',TRUE,FALSE,CURRENT_DATE + (-42)),
(60,'Tiếng Ý B1',7,15,'B1',12,24,3400000,'/images/language-it.svg','Xử lý tình huống quen thuộc, trình bày trải nghiệm và ý kiến. Khóa tiếng ý hướng tới B1; cần trao đổi thêm với giáo viên khi xếp lớp.','<p>Nghe nói, từ vựng, ngữ pháp và đọc viết theo lộ trình B1.</p><p>Ôn tập theo chủ đề, thực hành và đánh giá cuối khóa.</p>',TRUE,FALSE,CURRENT_DATE + (-41)),
(61,'Tiếng Ý B2',7,15,'B2',12,24,3600000,'/images/language-it.svg','Đọc nội dung dài hơn và giải thích quan điểm với lập luận. Khóa tiếng ý hướng tới B2; cần trao đổi thêm với giáo viên khi xếp lớp.','<p>Nghe nói, từ vựng, ngữ pháp và đọc viết theo lộ trình B2.</p><p>Ôn tập theo chủ đề, thực hành và đánh giá cuối khóa.</p>',TRUE,FALSE,CURRENT_DATE + (-40)),
(62,'Tiếng Ý C1',7,15,'C1',12,24,3800000,'/images/language-it.svg','Phân tích nội dung phức tạp, diễn đạt linh hoạt theo ngữ cảnh. Khóa tiếng ý hướng tới C1; cần trao đổi thêm với giáo viên khi xếp lớp.','<p>Nghe nói, từ vựng, ngữ pháp và đọc viết theo lộ trình C1.</p><p>Ôn tập theo chủ đề, thực hành và đánh giá cuối khóa.</p>',TRUE,FALSE,CURRENT_DATE + (-39)),
(63,'Tiếng Ý C2',7,15,'C2',12,24,4000000,'/images/language-it.svg','Phân biệt sắc thái, tổng hợp và phản biện nội dung trừu tượng. Khóa tiếng ý hướng tới C2; cần trao đổi thêm với giáo viên khi xếp lớp.','<p>Nghe nói, từ vựng, ngữ pháp và đọc viết theo lộ trình C2.</p><p>Ôn tập theo chủ đề, thực hành và đánh giá cuối khóa.</p>',TRUE,FALSE,CURRENT_DATE + (-38)),
(64,'Tiếng Tây Ban Nha B1',8,16,'B1',12,24,3400000,'/images/language-es.svg','Xử lý tình huống quen thuộc, trình bày trải nghiệm và ý kiến. Khóa tiếng tây ban nha hướng tới B1; cần trao đổi thêm với giáo viên khi xếp lớp.','<p>Nghe nói, từ vựng, ngữ pháp và đọc viết theo lộ trình B1.</p><p>Ôn tập theo chủ đề, thực hành và đánh giá cuối khóa.</p>',TRUE,FALSE,CURRENT_DATE + (-37)),
(65,'Tiếng Tây Ban Nha B2',8,16,'B2',12,24,3600000,'/images/language-es.svg','Đọc nội dung dài hơn và giải thích quan điểm với lập luận. Khóa tiếng tây ban nha hướng tới B2; cần trao đổi thêm với giáo viên khi xếp lớp.','<p>Nghe nói, từ vựng, ngữ pháp và đọc viết theo lộ trình B2.</p><p>Ôn tập theo chủ đề, thực hành và đánh giá cuối khóa.</p>',TRUE,FALSE,CURRENT_DATE + (-36)),
(66,'Tiếng Tây Ban Nha C1',8,16,'C1',12,24,3800000,'/images/language-es.svg','Phân tích nội dung phức tạp, diễn đạt linh hoạt theo ngữ cảnh. Khóa tiếng tây ban nha hướng tới C1; cần trao đổi thêm với giáo viên khi xếp lớp.','<p>Nghe nói, từ vựng, ngữ pháp và đọc viết theo lộ trình C1.</p><p>Ôn tập theo chủ đề, thực hành và đánh giá cuối khóa.</p>',TRUE,FALSE,CURRENT_DATE + (-35)),
(67,'Tiếng Tây Ban Nha C2',8,16,'C2',12,24,4000000,'/images/language-es.svg','Phân biệt sắc thái, tổng hợp và phản biện nội dung trừu tượng. Khóa tiếng tây ban nha hướng tới C2; cần trao đổi thêm với giáo viên khi xếp lớp.','<p>Nghe nói, từ vựng, ngữ pháp và đọc viết theo lộ trình C2.</p><p>Ôn tập theo chủ đề, thực hành và đánh giá cuối khóa.</p>',TRUE,FALSE,CURRENT_DATE + (-34)),
(68,'Tiếng Bồ Đào Nha B1',9,17,'B1',12,24,3400000,'/images/language-pt.svg','Xử lý tình huống quen thuộc, trình bày trải nghiệm và ý kiến. Khóa tiếng bồ đào nha hướng tới B1; cần trao đổi thêm với giáo viên khi xếp lớp.','<p>Nghe nói, từ vựng, ngữ pháp và đọc viết theo lộ trình B1.</p><p>Ôn tập theo chủ đề, thực hành và đánh giá cuối khóa.</p>',TRUE,FALSE,CURRENT_DATE + (-33)),
(69,'Tiếng Bồ Đào Nha B2',9,17,'B2',12,24,3600000,'/images/language-pt.svg','Đọc nội dung dài hơn và giải thích quan điểm với lập luận. Khóa tiếng bồ đào nha hướng tới B2; cần trao đổi thêm với giáo viên khi xếp lớp.','<p>Nghe nói, từ vựng, ngữ pháp và đọc viết theo lộ trình B2.</p><p>Ôn tập theo chủ đề, thực hành và đánh giá cuối khóa.</p>',TRUE,FALSE,CURRENT_DATE + (-32)),
(70,'Tiếng Bồ Đào Nha C1',9,17,'C1',12,24,3800000,'/images/language-pt.svg','Phân tích nội dung phức tạp, diễn đạt linh hoạt theo ngữ cảnh. Khóa tiếng bồ đào nha hướng tới C1; cần trao đổi thêm với giáo viên khi xếp lớp.','<p>Nghe nói, từ vựng, ngữ pháp và đọc viết theo lộ trình C1.</p><p>Ôn tập theo chủ đề, thực hành và đánh giá cuối khóa.</p>',TRUE,FALSE,CURRENT_DATE + (-31)),
(71,'Tiếng Bồ Đào Nha C2',9,17,'C2',12,24,4000000,'/images/language-pt.svg','Phân biệt sắc thái, tổng hợp và phản biện nội dung trừu tượng. Khóa tiếng bồ đào nha hướng tới C2; cần trao đổi thêm với giáo viên khi xếp lớp.','<p>Nghe nói, từ vựng, ngữ pháp và đọc viết theo lộ trình C2.</p><p>Ôn tập theo chủ đề, thực hành và đánh giá cuối khóa.</p>',TRUE,FALSE,CURRENT_DATE + (-30)),
(72,'Tiếng Nga B1',10,18,'B1',12,24,3400000,'/images/language-ru.svg','Xử lý tình huống quen thuộc, trình bày trải nghiệm và ý kiến. Khóa tiếng nga hướng tới B1; cần trao đổi thêm với giáo viên khi xếp lớp.','<p>Nghe nói, từ vựng, ngữ pháp và đọc viết theo lộ trình B1.</p><p>Ôn tập theo chủ đề, thực hành và đánh giá cuối khóa.</p>',TRUE,FALSE,CURRENT_DATE + (-29)),
(73,'Tiếng Nga B2',10,18,'B2',12,24,3600000,'/images/language-ru.svg','Đọc nội dung dài hơn và giải thích quan điểm với lập luận. Khóa tiếng nga hướng tới B2; cần trao đổi thêm với giáo viên khi xếp lớp.','<p>Nghe nói, từ vựng, ngữ pháp và đọc viết theo lộ trình B2.</p><p>Ôn tập theo chủ đề, thực hành và đánh giá cuối khóa.</p>',TRUE,FALSE,CURRENT_DATE + (-28)),
(74,'Tiếng Nga C1',10,18,'C1',12,24,3800000,'/images/language-ru.svg','Phân tích nội dung phức tạp, diễn đạt linh hoạt theo ngữ cảnh. Khóa tiếng nga hướng tới C1; cần trao đổi thêm với giáo viên khi xếp lớp.','<p>Nghe nói, từ vựng, ngữ pháp và đọc viết theo lộ trình C1.</p><p>Ôn tập theo chủ đề, thực hành và đánh giá cuối khóa.</p>',TRUE,FALSE,CURRENT_DATE + (-27)),
(75,'Tiếng Nga C2',10,18,'C2',12,24,4000000,'/images/language-ru.svg','Phân biệt sắc thái, tổng hợp và phản biện nội dung trừu tượng. Khóa tiếng nga hướng tới C2; cần trao đổi thêm với giáo viên khi xếp lớp.','<p>Nghe nói, từ vựng, ngữ pháp và đọc viết theo lộ trình C2.</p><p>Ôn tập theo chủ đề, thực hành và đánh giá cuối khóa.</p>',TRUE,FALSE,CURRENT_DATE + (-26)),
(76,'Tiếng Ả Rập B1',11,19,'B1',12,24,3400000,'/images/language-ar.svg','Xử lý tình huống quen thuộc, trình bày trải nghiệm và ý kiến. Khóa tiếng ả rập hướng tới B1; cần trao đổi thêm với giáo viên khi xếp lớp.','<p>Nghe nói, từ vựng, ngữ pháp và đọc viết theo lộ trình B1.</p><p>Ôn tập theo chủ đề, thực hành và đánh giá cuối khóa.</p>',TRUE,FALSE,CURRENT_DATE + (-25)),
(77,'Tiếng Ả Rập B2',11,19,'B2',12,24,3600000,'/images/language-ar.svg','Đọc nội dung dài hơn và giải thích quan điểm với lập luận. Khóa tiếng ả rập hướng tới B2; cần trao đổi thêm với giáo viên khi xếp lớp.','<p>Nghe nói, từ vựng, ngữ pháp và đọc viết theo lộ trình B2.</p><p>Ôn tập theo chủ đề, thực hành và đánh giá cuối khóa.</p>',TRUE,FALSE,CURRENT_DATE + (-24)),
(78,'Tiếng Ả Rập C1',11,19,'C1',12,24,3800000,'/images/language-ar.svg','Phân tích nội dung phức tạp, diễn đạt linh hoạt theo ngữ cảnh. Khóa tiếng ả rập hướng tới C1; cần trao đổi thêm với giáo viên khi xếp lớp.','<p>Nghe nói, từ vựng, ngữ pháp và đọc viết theo lộ trình C1.</p><p>Ôn tập theo chủ đề, thực hành và đánh giá cuối khóa.</p>',TRUE,FALSE,CURRENT_DATE + (-23)),
(79,'Tiếng Ả Rập C2',11,19,'C2',12,24,4000000,'/images/language-ar.svg','Phân biệt sắc thái, tổng hợp và phản biện nội dung trừu tượng. Khóa tiếng ả rập hướng tới C2; cần trao đổi thêm với giáo viên khi xếp lớp.','<p>Nghe nói, từ vựng, ngữ pháp và đọc viết theo lộ trình C2.</p><p>Ôn tập theo chủ đề, thực hành và đánh giá cuối khóa.</p>',TRUE,FALSE,CURRENT_DATE + (-22)),
(80,'Tiếng Hindi B1',12,20,'B1',12,24,3400000,'/images/language-hi.svg','Xử lý tình huống quen thuộc, trình bày trải nghiệm và ý kiến. Khóa tiếng hindi hướng tới B1; cần trao đổi thêm với giáo viên khi xếp lớp.','<p>Nghe nói, từ vựng, ngữ pháp và đọc viết theo lộ trình B1.</p><p>Ôn tập theo chủ đề, thực hành và đánh giá cuối khóa.</p>',TRUE,FALSE,CURRENT_DATE + (-21)),
(81,'Tiếng Hindi B2',12,20,'B2',12,24,3600000,'/images/language-hi.svg','Đọc nội dung dài hơn và giải thích quan điểm với lập luận. Khóa tiếng hindi hướng tới B2; cần trao đổi thêm với giáo viên khi xếp lớp.','<p>Nghe nói, từ vựng, ngữ pháp và đọc viết theo lộ trình B2.</p><p>Ôn tập theo chủ đề, thực hành và đánh giá cuối khóa.</p>',TRUE,FALSE,CURRENT_DATE + (-20)),
(82,'Tiếng Hindi C1',12,20,'C1',12,24,3800000,'/images/language-hi.svg','Phân tích nội dung phức tạp, diễn đạt linh hoạt theo ngữ cảnh. Khóa tiếng hindi hướng tới C1; cần trao đổi thêm với giáo viên khi xếp lớp.','<p>Nghe nói, từ vựng, ngữ pháp và đọc viết theo lộ trình C1.</p><p>Ôn tập theo chủ đề, thực hành và đánh giá cuối khóa.</p>',TRUE,FALSE,CURRENT_DATE + (-19)),
(83,'Tiếng Hindi C2',12,20,'C2',12,24,4000000,'/images/language-hi.svg','Phân biệt sắc thái, tổng hợp và phản biện nội dung trừu tượng. Khóa tiếng hindi hướng tới C2; cần trao đổi thêm với giáo viên khi xếp lớp.','<p>Nghe nói, từ vựng, ngữ pháp và đọc viết theo lộ trình C2.</p><p>Ôn tập theo chủ đề, thực hành và đánh giá cuối khóa.</p>',TRUE,FALSE,CURRENT_DATE + (-18)),
(84,'Tiếng Thái B1',13,21,'B1',12,24,3400000,'/images/language-th.svg','Xử lý tình huống quen thuộc, trình bày trải nghiệm và ý kiến. Khóa tiếng thái hướng tới B1; cần trao đổi thêm với giáo viên khi xếp lớp.','<p>Nghe nói, từ vựng, ngữ pháp và đọc viết theo lộ trình B1.</p><p>Ôn tập theo chủ đề, thực hành và đánh giá cuối khóa.</p>',TRUE,FALSE,CURRENT_DATE + (-17)),
(85,'Tiếng Thái B2',13,21,'B2',12,24,3600000,'/images/language-th.svg','Đọc nội dung dài hơn và giải thích quan điểm với lập luận. Khóa tiếng thái hướng tới B2; cần trao đổi thêm với giáo viên khi xếp lớp.','<p>Nghe nói, từ vựng, ngữ pháp và đọc viết theo lộ trình B2.</p><p>Ôn tập theo chủ đề, thực hành và đánh giá cuối khóa.</p>',TRUE,FALSE,CURRENT_DATE + (-16)),
(86,'Tiếng Thái C1',13,21,'C1',12,24,3800000,'/images/language-th.svg','Phân tích nội dung phức tạp, diễn đạt linh hoạt theo ngữ cảnh. Khóa tiếng thái hướng tới C1; cần trao đổi thêm với giáo viên khi xếp lớp.','<p>Nghe nói, từ vựng, ngữ pháp và đọc viết theo lộ trình C1.</p><p>Ôn tập theo chủ đề, thực hành và đánh giá cuối khóa.</p>',TRUE,FALSE,CURRENT_DATE + (-15)),
(87,'Tiếng Thái C2',13,21,'C2',12,24,4000000,'/images/language-th.svg','Phân biệt sắc thái, tổng hợp và phản biện nội dung trừu tượng. Khóa tiếng thái hướng tới C2; cần trao đổi thêm với giáo viên khi xếp lớp.','<p>Nghe nói, từ vựng, ngữ pháp và đọc viết theo lộ trình C2.</p><p>Ôn tập theo chủ đề, thực hành và đánh giá cuối khóa.</p>',TRUE,FALSE,CURRENT_DATE + (-14)),
(88,'Tiếng Indonesia B1',14,22,'B1',12,24,3400000,'/images/language-id.svg','Xử lý tình huống quen thuộc, trình bày trải nghiệm và ý kiến. Khóa tiếng indonesia hướng tới B1; cần trao đổi thêm với giáo viên khi xếp lớp.','<p>Nghe nói, từ vựng, ngữ pháp và đọc viết theo lộ trình B1.</p><p>Ôn tập theo chủ đề, thực hành và đánh giá cuối khóa.</p>',TRUE,FALSE,CURRENT_DATE + (-13)),
(89,'Tiếng Indonesia B2',14,22,'B2',12,24,3600000,'/images/language-id.svg','Đọc nội dung dài hơn và giải thích quan điểm với lập luận. Khóa tiếng indonesia hướng tới B2; cần trao đổi thêm với giáo viên khi xếp lớp.','<p>Nghe nói, từ vựng, ngữ pháp và đọc viết theo lộ trình B2.</p><p>Ôn tập theo chủ đề, thực hành và đánh giá cuối khóa.</p>',TRUE,FALSE,CURRENT_DATE + (-12)),
(90,'Tiếng Indonesia C1',14,22,'C1',12,24,3800000,'/images/language-id.svg','Phân tích nội dung phức tạp, diễn đạt linh hoạt theo ngữ cảnh. Khóa tiếng indonesia hướng tới C1; cần trao đổi thêm với giáo viên khi xếp lớp.','<p>Nghe nói, từ vựng, ngữ pháp và đọc viết theo lộ trình C1.</p><p>Ôn tập theo chủ đề, thực hành và đánh giá cuối khóa.</p>',TRUE,FALSE,CURRENT_DATE + (-11)),
(91,'Tiếng Indonesia C2',14,22,'C2',12,24,4000000,'/images/language-id.svg','Phân biệt sắc thái, tổng hợp và phản biện nội dung trừu tượng. Khóa tiếng indonesia hướng tới C2; cần trao đổi thêm với giáo viên khi xếp lớp.','<p>Nghe nói, từ vựng, ngữ pháp và đọc viết theo lộ trình C2.</p><p>Ôn tập theo chủ đề, thực hành và đánh giá cuối khóa.</p>',TRUE,FALSE,CURRENT_DATE + (-10)),
(92,'Tiếng Việt B1',15,23,'B1',12,24,3400000,'/images/language-vi.svg','Xử lý tình huống quen thuộc, trình bày trải nghiệm và ý kiến. Khóa tiếng việt hướng tới B1; cần trao đổi thêm với giáo viên khi xếp lớp.','<p>Nghe nói, từ vựng, ngữ pháp và đọc viết theo lộ trình B1.</p><p>Ôn tập theo chủ đề, thực hành và đánh giá cuối khóa.</p>',TRUE,FALSE,CURRENT_DATE + (-9)),
(93,'Tiếng Việt B2',15,23,'B2',12,24,3600000,'/images/language-vi.svg','Đọc nội dung dài hơn và giải thích quan điểm với lập luận. Khóa tiếng việt hướng tới B2; cần trao đổi thêm với giáo viên khi xếp lớp.','<p>Nghe nói, từ vựng, ngữ pháp và đọc viết theo lộ trình B2.</p><p>Ôn tập theo chủ đề, thực hành và đánh giá cuối khóa.</p>',TRUE,FALSE,CURRENT_DATE + (-8)),
(94,'Tiếng Việt C1',15,23,'C1',12,24,3800000,'/images/language-vi.svg','Phân tích nội dung phức tạp, diễn đạt linh hoạt theo ngữ cảnh. Khóa tiếng việt hướng tới C1; cần trao đổi thêm với giáo viên khi xếp lớp.','<p>Nghe nói, từ vựng, ngữ pháp và đọc viết theo lộ trình C1.</p><p>Ôn tập theo chủ đề, thực hành và đánh giá cuối khóa.</p>',TRUE,FALSE,CURRENT_DATE + (-7)),
(95,'Tiếng Việt C2',15,23,'C2',12,24,4000000,'/images/language-vi.svg','Phân biệt sắc thái, tổng hợp và phản biện nội dung trừu tượng. Khóa tiếng việt hướng tới C2; cần trao đổi thêm với giáo viên khi xếp lớp.','<p>Nghe nói, từ vựng, ngữ pháp và đọc viết theo lộ trình C2.</p><p>Ôn tập theo chủ đề, thực hành và đánh giá cuối khóa.</p>',TRUE,FALSE,CURRENT_DATE + (-6)),
(96,'Tiếng Thổ Nhĩ Kỳ B1',16,24,'B1',12,24,3400000,'/images/language-tr.svg','Xử lý tình huống quen thuộc, trình bày trải nghiệm và ý kiến. Khóa tiếng thổ nhĩ kỳ hướng tới B1; cần trao đổi thêm với giáo viên khi xếp lớp.','<p>Nghe nói, từ vựng, ngữ pháp và đọc viết theo lộ trình B1.</p><p>Ôn tập theo chủ đề, thực hành và đánh giá cuối khóa.</p>',TRUE,FALSE,CURRENT_DATE + (-5)),
(97,'Tiếng Thổ Nhĩ Kỳ B2',16,24,'B2',12,24,3600000,'/images/language-tr.svg','Đọc nội dung dài hơn và giải thích quan điểm với lập luận. Khóa tiếng thổ nhĩ kỳ hướng tới B2; cần trao đổi thêm với giáo viên khi xếp lớp.','<p>Nghe nói, từ vựng, ngữ pháp và đọc viết theo lộ trình B2.</p><p>Ôn tập theo chủ đề, thực hành và đánh giá cuối khóa.</p>',TRUE,FALSE,CURRENT_DATE + (-4)),
(98,'Tiếng Thổ Nhĩ Kỳ C1',16,24,'C1',12,24,3800000,'/images/language-tr.svg','Phân tích nội dung phức tạp, diễn đạt linh hoạt theo ngữ cảnh. Khóa tiếng thổ nhĩ kỳ hướng tới C1; cần trao đổi thêm với giáo viên khi xếp lớp.','<p>Nghe nói, từ vựng, ngữ pháp và đọc viết theo lộ trình C1.</p><p>Ôn tập theo chủ đề, thực hành và đánh giá cuối khóa.</p>',TRUE,FALSE,CURRENT_DATE + (-3)),
(99,'Tiếng Thổ Nhĩ Kỳ C2',16,24,'C2',12,24,4000000,'/images/language-tr.svg','Phân biệt sắc thái, tổng hợp và phản biện nội dung trừu tượng. Khóa tiếng thổ nhĩ kỳ hướng tới C2; cần trao đổi thêm với giáo viên khi xếp lớp.','<p>Nghe nói, từ vựng, ngữ pháp và đọc viết theo lộ trình C2.</p><p>Ôn tập theo chủ đề, thực hành và đánh giá cuối khóa.</p>',TRUE,FALSE,CURRENT_DATE + (-2)),
(100,'Gói học thử 1K – Tiếng Anh giao tiếp',1,5,'Mọi trình độ',1,1,1000,'/images/adults.jpg','Một buổi luyện chào hỏi, giới thiệu bản thân và đặt câu hỏi bằng tiếng Anh. Học phí minh họa cho bản thực hành.','<p>Luyện nói theo cặp và nhận nhận xét từ giáo viên.</p>',TRUE,FALSE,CURRENT_DATE + (-1));

SELECT setval(pg_get_serial_sequence('vinh_mvc."tb_Course"', 'Id'), MAX("Id")) FROM vinh_mvc."tb_Course";

INSERT INTO vinh_mvc."tb_CourseImage" ("CourseId", "Url") VALUES
(1,'/images/hero.jpg'),
(1,'/images/basics.jpg'),
(2,'/images/hero.jpg'),
(2,'/images/basics.jpg'),
(3,'/images/hero.jpg'),
(3,'/images/basics.jpg'),
(4,'/images/hero.jpg'),
(4,'/images/basics.jpg'),
(5,'/images/hero.jpg'),
(5,'/images/adults.jpg'),
(6,'/images/hero.jpg'),
(6,'/images/basics.jpg'),
(7,'/images/hero.jpg'),
(7,'/images/basics.jpg'),
(8,'/images/hero.jpg'),
(8,'/images/basics.jpg'),
(9,'/images/hero.jpg'),
(9,'/images/basics.jpg'),
(10,'/images/hero.jpg'),
(10,'/images/basics.jpg'),
(11,'/images/hero.jpg'),
(11,'/images/basics.jpg'),
(12,'/images/hero.jpg'),
(12,'/images/basics.jpg'),
(13,'/images/hero.jpg'),
(13,'/images/basics.jpg'),
(14,'/images/hero.jpg'),
(14,'/images/basics.jpg'),
(15,'/images/hero.jpg'),
(15,'/images/basics.jpg'),
(16,'/images/hero.jpg'),
(16,'/images/basics.jpg'),
(17,'/images/hero.jpg'),
(17,'/images/basics.jpg'),
(18,'/images/hero.jpg'),
(18,'/images/basics.jpg'),
(19,'/images/hero.jpg'),
(19,'/images/basics.jpg'),
(20,'/images/hero.jpg'),
(20,'/images/basics.jpg'),
(21,'/images/hero.jpg'),
(21,'/images/basics.jpg'),
(22,'/images/hero.jpg'),
(22,'/images/basics.jpg'),
(23,'/images/hero.jpg'),
(23,'/images/basics.jpg'),
(24,'/images/hero.jpg'),
(24,'/images/basics.jpg'),
(25,'/images/hero.jpg'),
(25,'/images/basics.jpg'),
(26,'/images/hero.jpg'),
(26,'/images/basics.jpg'),
(27,'/images/hero.jpg'),
(27,'/images/basics.jpg'),
(28,'/images/hero.jpg'),
(28,'/images/basics.jpg'),
(29,'/images/hero.jpg'),
(29,'/images/basics.jpg'),
(30,'/images/hero.jpg'),
(30,'/images/basics.jpg'),
(31,'/images/hero.jpg'),
(31,'/images/basics.jpg'),
(32,'/images/hero.jpg'),
(32,'/images/basics.jpg'),
(33,'/images/hero.jpg'),
(33,'/images/basics.jpg'),
(34,'/images/hero.jpg'),
(34,'/images/basics.jpg'),
(35,'/images/hero.jpg'),
(35,'/images/basics.jpg'),
(36,'/images/hero.jpg'),
(36,'/images/basics.jpg'),
(37,'/images/hero.jpg'),
(37,'/images/basics.jpg'),
(38,'/images/hero.jpg'),
(38,'/images/basics.jpg'),
(39,'/images/hero.jpg'),
(39,'/images/basics.jpg'),
(40,'/images/hero.jpg'),
(40,'/images/basics.jpg'),
(41,'/images/hero.jpg'),
(41,'/images/basics.jpg'),
(42,'/images/hero.jpg'),
(42,'/images/basics.jpg'),
(43,'/images/hero.jpg'),
(43,'/images/basics.jpg'),
(44,'/images/hero.jpg'),
(44,'/images/basics.jpg'),
(45,'/images/hero.jpg'),
(45,'/images/basics.jpg'),
(46,'/images/hero.jpg'),
(46,'/images/basics.jpg'),
(47,'/images/hero.jpg'),
(47,'/images/basics.jpg'),
(48,'/images/hero.jpg'),
(48,'/images/basics.jpg'),
(49,'/images/hero.jpg'),
(49,'/images/basics.jpg'),
(50,'/images/hero.jpg'),
(50,'/images/basics.jpg'),
(51,'/images/hero.jpg'),
(51,'/images/basics.jpg'),
(52,'/images/hero.jpg'),
(52,'/images/basics.jpg'),
(53,'/images/hero.jpg'),
(53,'/images/basics.jpg'),
(54,'/images/hero.jpg'),
(54,'/images/basics.jpg'),
(55,'/images/hero.jpg'),
(55,'/images/basics.jpg'),
(56,'/images/hero.jpg'),
(56,'/images/basics.jpg'),
(57,'/images/hero.jpg'),
(57,'/images/basics.jpg'),
(58,'/images/hero.jpg'),
(58,'/images/basics.jpg'),
(59,'/images/hero.jpg'),
(59,'/images/basics.jpg'),
(60,'/images/hero.jpg'),
(60,'/images/basics.jpg'),
(61,'/images/hero.jpg'),
(61,'/images/basics.jpg'),
(62,'/images/hero.jpg'),
(62,'/images/basics.jpg'),
(63,'/images/hero.jpg'),
(63,'/images/basics.jpg'),
(64,'/images/hero.jpg'),
(64,'/images/basics.jpg'),
(65,'/images/hero.jpg'),
(65,'/images/basics.jpg'),
(66,'/images/hero.jpg'),
(66,'/images/basics.jpg'),
(67,'/images/hero.jpg'),
(67,'/images/basics.jpg'),
(68,'/images/hero.jpg'),
(68,'/images/basics.jpg'),
(69,'/images/hero.jpg'),
(69,'/images/basics.jpg'),
(70,'/images/hero.jpg'),
(70,'/images/basics.jpg'),
(71,'/images/hero.jpg'),
(71,'/images/basics.jpg'),
(72,'/images/hero.jpg'),
(72,'/images/basics.jpg'),
(73,'/images/hero.jpg'),
(73,'/images/basics.jpg'),
(74,'/images/hero.jpg'),
(74,'/images/basics.jpg'),
(75,'/images/hero.jpg'),
(75,'/images/basics.jpg'),
(76,'/images/hero.jpg'),
(76,'/images/basics.jpg'),
(77,'/images/hero.jpg'),
(77,'/images/basics.jpg'),
(78,'/images/hero.jpg'),
(78,'/images/basics.jpg'),
(79,'/images/hero.jpg'),
(79,'/images/basics.jpg'),
(80,'/images/hero.jpg'),
(80,'/images/basics.jpg'),
(81,'/images/hero.jpg'),
(81,'/images/basics.jpg'),
(82,'/images/hero.jpg'),
(82,'/images/basics.jpg'),
(83,'/images/hero.jpg'),
(83,'/images/basics.jpg'),
(84,'/images/hero.jpg'),
(84,'/images/basics.jpg'),
(85,'/images/hero.jpg'),
(85,'/images/basics.jpg'),
(86,'/images/hero.jpg'),
(86,'/images/basics.jpg'),
(87,'/images/hero.jpg'),
(87,'/images/basics.jpg'),
(88,'/images/hero.jpg'),
(88,'/images/basics.jpg'),
(89,'/images/hero.jpg'),
(89,'/images/basics.jpg'),
(90,'/images/hero.jpg'),
(90,'/images/basics.jpg'),
(91,'/images/hero.jpg'),
(91,'/images/basics.jpg'),
(92,'/images/hero.jpg'),
(92,'/images/basics.jpg'),
(93,'/images/hero.jpg'),
(93,'/images/basics.jpg'),
(94,'/images/hero.jpg'),
(94,'/images/basics.jpg'),
(95,'/images/hero.jpg'),
(95,'/images/basics.jpg'),
(96,'/images/hero.jpg'),
(96,'/images/basics.jpg'),
(97,'/images/hero.jpg'),
(97,'/images/basics.jpg'),
(98,'/images/hero.jpg'),
(98,'/images/basics.jpg'),
(99,'/images/hero.jpg'),
(99,'/images/basics.jpg'),
(100,'/images/hero.jpg'),
(100,'/images/basics.jpg');

INSERT INTO vinh_mvc."tb_Class" ("Name", "CourseId", "TeacherId", "StartDate", "EndDate", "Schedule", "Campus", "Room", "Capacity", "IsActive") VALUES
('IELTS-F01',1,1,(CURRENT_DATE + 18) + (8 - EXTRACT(ISODOW FROM (CURRENT_DATE + 18))::int) % 7,(CURRENT_DATE + 18) + (8 - EXTRACT(ISODOW FROM (CURRENT_DATE + 18))::int) % 7 + 83,'Thứ 2, Thứ 4 · 18:30 – 20:30','Cơ sở Lê Lợi','P.101',18,TRUE),
('GT-02',2,2,(CURRENT_DATE + 19) + (9 - EXTRACT(ISODOW FROM (CURRENT_DATE + 19))::int) % 7,(CURRENT_DATE + 19) + (9 - EXTRACT(ISODOW FROM (CURRENT_DATE + 19))::int) % 7 + 69,'Thứ 3, Thứ 5 · 19:00 – 21:00','Cơ sở Nguyễn Văn Cừ','P.102',18,TRUE),
('KIDS-03',3,3,(CURRENT_DATE + 20) + (10 - EXTRACT(ISODOW FROM (CURRENT_DATE + 20))::int) % 7,(CURRENT_DATE + 20) + (10 - EXTRACT(ISODOW FROM (CURRENT_DATE + 20))::int) % 7 + 83,'Thứ 2, Thứ 4 · 18:30 – 20:30','Cơ sở Lê Lợi','P.103',18,TRUE),
('TEEN-04',4,3,(CURRENT_DATE + 26) + (9 - EXTRACT(ISODOW FROM (CURRENT_DATE + 26))::int) % 7,(CURRENT_DATE + 26) + (9 - EXTRACT(ISODOW FROM (CURRENT_DATE + 26))::int) % 7 + 83,'Thứ 3, Thứ 5 · 19:00 – 21:00','Cơ sở Nguyễn Văn Cừ','P.104',18,TRUE),
('CB-05',5,1,(CURRENT_DATE + 27) + (10 - EXTRACT(ISODOW FROM (CURRENT_DATE + 27))::int) % 7,(CURRENT_DATE + 27) + (10 - EXTRACT(ISODOW FROM (CURRENT_DATE + 27))::int) % 7 + 55,'Thứ 2, Thứ 4 · 16:00 – 18:00','Cơ sở Lê Lợi','P.105',18,TRUE),
('WORK-06',6,2,(CURRENT_DATE + 30) + (13 - EXTRACT(ISODOW FROM (CURRENT_DATE + 30))::int) % 7,(CURRENT_DATE + 30) + (13 - EXTRACT(ISODOW FROM (CURRENT_DATE + 30))::int) % 7 + 69,'Thứ 7, Chủ nhật · 08:00 – 10:00','Cơ sở Nguyễn Văn Cừ','P.106',18,TRUE),
('TOEIC-TOI-01',7,9,(CURRENT_DATE + 14) + (11 - EXTRACT(ISODOW FROM (CURRENT_DATE + 14))::int) % 7,(CURRENT_DATE + 14) + (11 - EXTRACT(ISODOW FROM (CURRENT_DATE + 14))::int) % 7 + 83,'Thứ 3, Thứ 5 · 18:30 – 20:30','Cơ sở Lê Lợi','TOEIC-01',18,TRUE),
('TOEIC-SANG-02',7,9,(CURRENT_DATE + 16) + (13 - EXTRACT(ISODOW FROM (CURRENT_DATE + 16))::int) % 7,(CURRENT_DATE + 16) + (13 - EXTRACT(ISODOW FROM (CURRENT_DATE + 16))::int) % 7 + 83,'Thứ 7, Chủ nhật · 08:00 – 10:00','Cơ sở Nguyễn Văn Cừ','TOEIC-01',18,TRUE),
('ZH-CB-SANG',8,10,(CURRENT_DATE + 18) + (8 - EXTRACT(ISODOW FROM (CURRENT_DATE + 18))::int) % 7,(CURRENT_DATE + 18) + (8 - EXTRACT(ISODOW FROM (CURRENT_DATE + 18))::int) % 7 + 83,'Thứ 2, Thứ 4 · 08:00 – 09:30','Cơ sở Lê Lợi','NN1',18,TRUE),
('ZH-CB-TOI',8,10,(CURRENT_DATE + 14) + (11 - EXTRACT(ISODOW FROM (CURRENT_DATE + 14))::int) % 7,(CURRENT_DATE + 14) + (11 - EXTRACT(ISODOW FROM (CURRENT_DATE + 14))::int) % 7 + 83,'Thứ 3, Thứ 5 · 18:30 – 20:00','Cơ sở Lê Lợi','NN1',18,TRUE),
('ZH-CB-CUOITUAN',8,10,(CURRENT_DATE + 16) + (13 - EXTRACT(ISODOW FROM (CURRENT_DATE + 16))::int) % 7,(CURRENT_DATE + 16) + (13 - EXTRACT(ISODOW FROM (CURRENT_DATE + 16))::int) % 7 + 83,'Thứ 7, Chủ nhật · 08:00 – 10:00','Cơ sở Lê Lợi','NN1',18,TRUE),
('ZH-GT-SANG',9,10,(CURRENT_DATE + 18) + (8 - EXTRACT(ISODOW FROM (CURRENT_DATE + 18))::int) % 7,(CURRENT_DATE + 18) + (8 - EXTRACT(ISODOW FROM (CURRENT_DATE + 18))::int) % 7 + 83,'Thứ 2, Thứ 4 · 10:00 – 11:30','Cơ sở Lê Lợi','NN1',18,TRUE),
('ZH-GT-TOI',9,10,(CURRENT_DATE + 14) + (11 - EXTRACT(ISODOW FROM (CURRENT_DATE + 14))::int) % 7,(CURRENT_DATE + 14) + (11 - EXTRACT(ISODOW FROM (CURRENT_DATE + 14))::int) % 7 + 83,'Thứ 3, Thứ 5 · 20:00 – 21:30','Cơ sở Lê Lợi','NN1',18,TRUE),
('ZH-GT-CUOITUAN',9,10,(CURRENT_DATE + 16) + (13 - EXTRACT(ISODOW FROM (CURRENT_DATE + 16))::int) % 7,(CURRENT_DATE + 16) + (13 - EXTRACT(ISODOW FROM (CURRENT_DATE + 16))::int) % 7 + 83,'Thứ 7, Chủ nhật · 10:15 – 12:15','Cơ sở Lê Lợi','NN1',18,TRUE),
('KO-CB-SANG',10,11,(CURRENT_DATE + 18) + (8 - EXTRACT(ISODOW FROM (CURRENT_DATE + 18))::int) % 7,(CURRENT_DATE + 18) + (8 - EXTRACT(ISODOW FROM (CURRENT_DATE + 18))::int) % 7 + 83,'Thứ 2, Thứ 4 · 08:00 – 09:30','Cơ sở Quang Trung','NN2',18,TRUE),
('KO-CB-TOI',10,11,(CURRENT_DATE + 14) + (11 - EXTRACT(ISODOW FROM (CURRENT_DATE + 14))::int) % 7,(CURRENT_DATE + 14) + (11 - EXTRACT(ISODOW FROM (CURRENT_DATE + 14))::int) % 7 + 83,'Thứ 3, Thứ 5 · 18:30 – 20:00','Cơ sở Quang Trung','NN2',18,TRUE),
('KO-CB-CUOITUAN',10,11,(CURRENT_DATE + 16) + (13 - EXTRACT(ISODOW FROM (CURRENT_DATE + 16))::int) % 7,(CURRENT_DATE + 16) + (13 - EXTRACT(ISODOW FROM (CURRENT_DATE + 16))::int) % 7 + 83,'Thứ 7, Chủ nhật · 08:00 – 10:00','Cơ sở Quang Trung','NN2',18,TRUE),
('KO-GT-SANG',11,11,(CURRENT_DATE + 18) + (8 - EXTRACT(ISODOW FROM (CURRENT_DATE + 18))::int) % 7,(CURRENT_DATE + 18) + (8 - EXTRACT(ISODOW FROM (CURRENT_DATE + 18))::int) % 7 + 83,'Thứ 2, Thứ 4 · 10:00 – 11:30','Cơ sở Quang Trung','NN2',18,TRUE),
('KO-GT-TOI',11,11,(CURRENT_DATE + 14) + (11 - EXTRACT(ISODOW FROM (CURRENT_DATE + 14))::int) % 7,(CURRENT_DATE + 14) + (11 - EXTRACT(ISODOW FROM (CURRENT_DATE + 14))::int) % 7 + 83,'Thứ 3, Thứ 5 · 20:00 – 21:30','Cơ sở Quang Trung','NN2',18,TRUE),
('KO-GT-CUOITUAN',11,11,(CURRENT_DATE + 16) + (13 - EXTRACT(ISODOW FROM (CURRENT_DATE + 16))::int) % 7,(CURRENT_DATE + 16) + (13 - EXTRACT(ISODOW FROM (CURRENT_DATE + 16))::int) % 7 + 83,'Thứ 7, Chủ nhật · 10:15 – 12:15','Cơ sở Quang Trung','NN2',18,TRUE),
('JA-CB-SANG',12,12,(CURRENT_DATE + 18) + (8 - EXTRACT(ISODOW FROM (CURRENT_DATE + 18))::int) % 7,(CURRENT_DATE + 18) + (8 - EXTRACT(ISODOW FROM (CURRENT_DATE + 18))::int) % 7 + 83,'Thứ 2, Thứ 4 · 08:00 – 09:30','Cơ sở Lê Lợi','NN3',18,TRUE),
('JA-CB-TOI',12,12,(CURRENT_DATE + 14) + (11 - EXTRACT(ISODOW FROM (CURRENT_DATE + 14))::int) % 7,(CURRENT_DATE + 14) + (11 - EXTRACT(ISODOW FROM (CURRENT_DATE + 14))::int) % 7 + 83,'Thứ 3, Thứ 5 · 18:30 – 20:00','Cơ sở Lê Lợi','NN3',18,TRUE),
('JA-CB-CUOITUAN',12,12,(CURRENT_DATE + 16) + (13 - EXTRACT(ISODOW FROM (CURRENT_DATE + 16))::int) % 7,(CURRENT_DATE + 16) + (13 - EXTRACT(ISODOW FROM (CURRENT_DATE + 16))::int) % 7 + 83,'Thứ 7, Chủ nhật · 08:00 – 10:00','Cơ sở Lê Lợi','NN3',18,TRUE),
('JA-GT-SANG',13,12,(CURRENT_DATE + 18) + (8 - EXTRACT(ISODOW FROM (CURRENT_DATE + 18))::int) % 7,(CURRENT_DATE + 18) + (8 - EXTRACT(ISODOW FROM (CURRENT_DATE + 18))::int) % 7 + 83,'Thứ 2, Thứ 4 · 10:00 – 11:30','Cơ sở Lê Lợi','NN3',18,TRUE),
('JA-GT-TOI',13,12,(CURRENT_DATE + 14) + (11 - EXTRACT(ISODOW FROM (CURRENT_DATE + 14))::int) % 7,(CURRENT_DATE + 14) + (11 - EXTRACT(ISODOW FROM (CURRENT_DATE + 14))::int) % 7 + 83,'Thứ 3, Thứ 5 · 20:00 – 21:30','Cơ sở Lê Lợi','NN3',18,TRUE),
('JA-GT-CUOITUAN',13,12,(CURRENT_DATE + 16) + (13 - EXTRACT(ISODOW FROM (CURRENT_DATE + 16))::int) % 7,(CURRENT_DATE + 16) + (13 - EXTRACT(ISODOW FROM (CURRENT_DATE + 16))::int) % 7 + 83,'Thứ 7, Chủ nhật · 10:15 – 12:15','Cơ sở Lê Lợi','NN3',18,TRUE),
('FR-CB-SANG',14,13,(CURRENT_DATE + 18) + (8 - EXTRACT(ISODOW FROM (CURRENT_DATE + 18))::int) % 7,(CURRENT_DATE + 18) + (8 - EXTRACT(ISODOW FROM (CURRENT_DATE + 18))::int) % 7 + 83,'Thứ 2, Thứ 4 · 08:00 – 09:30','Cơ sở Quang Trung','NN4',18,TRUE),
('FR-CB-TOI',14,13,(CURRENT_DATE + 14) + (11 - EXTRACT(ISODOW FROM (CURRENT_DATE + 14))::int) % 7,(CURRENT_DATE + 14) + (11 - EXTRACT(ISODOW FROM (CURRENT_DATE + 14))::int) % 7 + 83,'Thứ 3, Thứ 5 · 18:30 – 20:00','Cơ sở Quang Trung','NN4',18,TRUE),
('FR-CB-CUOITUAN',14,13,(CURRENT_DATE + 16) + (13 - EXTRACT(ISODOW FROM (CURRENT_DATE + 16))::int) % 7,(CURRENT_DATE + 16) + (13 - EXTRACT(ISODOW FROM (CURRENT_DATE + 16))::int) % 7 + 83,'Thứ 7, Chủ nhật · 08:00 – 10:00','Cơ sở Quang Trung','NN4',18,TRUE),
('FR-GT-SANG',15,13,(CURRENT_DATE + 18) + (8 - EXTRACT(ISODOW FROM (CURRENT_DATE + 18))::int) % 7,(CURRENT_DATE + 18) + (8 - EXTRACT(ISODOW FROM (CURRENT_DATE + 18))::int) % 7 + 83,'Thứ 2, Thứ 4 · 10:00 – 11:30','Cơ sở Quang Trung','NN4',18,TRUE),
('FR-GT-TOI',15,13,(CURRENT_DATE + 14) + (11 - EXTRACT(ISODOW FROM (CURRENT_DATE + 14))::int) % 7,(CURRENT_DATE + 14) + (11 - EXTRACT(ISODOW FROM (CURRENT_DATE + 14))::int) % 7 + 83,'Thứ 3, Thứ 5 · 20:00 – 21:30','Cơ sở Quang Trung','NN4',18,TRUE),
('FR-GT-CUOITUAN',15,13,(CURRENT_DATE + 16) + (13 - EXTRACT(ISODOW FROM (CURRENT_DATE + 16))::int) % 7,(CURRENT_DATE + 16) + (13 - EXTRACT(ISODOW FROM (CURRENT_DATE + 16))::int) % 7 + 83,'Thứ 7, Chủ nhật · 10:15 – 12:15','Cơ sở Quang Trung','NN4',18,TRUE),
('DE-CB-SANG',16,14,(CURRENT_DATE + 18) + (8 - EXTRACT(ISODOW FROM (CURRENT_DATE + 18))::int) % 7,(CURRENT_DATE + 18) + (8 - EXTRACT(ISODOW FROM (CURRENT_DATE + 18))::int) % 7 + 83,'Thứ 2, Thứ 4 · 08:00 – 09:30','Cơ sở Lê Lợi','NN5',18,TRUE),
('DE-CB-TOI',16,14,(CURRENT_DATE + 14) + (11 - EXTRACT(ISODOW FROM (CURRENT_DATE + 14))::int) % 7,(CURRENT_DATE + 14) + (11 - EXTRACT(ISODOW FROM (CURRENT_DATE + 14))::int) % 7 + 83,'Thứ 3, Thứ 5 · 18:30 – 20:00','Cơ sở Lê Lợi','NN5',18,TRUE),
('DE-CB-CUOITUAN',16,14,(CURRENT_DATE + 16) + (13 - EXTRACT(ISODOW FROM (CURRENT_DATE + 16))::int) % 7,(CURRENT_DATE + 16) + (13 - EXTRACT(ISODOW FROM (CURRENT_DATE + 16))::int) % 7 + 83,'Thứ 7, Chủ nhật · 08:00 – 10:00','Cơ sở Lê Lợi','NN5',18,TRUE),
('DE-GT-SANG',17,14,(CURRENT_DATE + 18) + (8 - EXTRACT(ISODOW FROM (CURRENT_DATE + 18))::int) % 7,(CURRENT_DATE + 18) + (8 - EXTRACT(ISODOW FROM (CURRENT_DATE + 18))::int) % 7 + 83,'Thứ 2, Thứ 4 · 10:00 – 11:30','Cơ sở Lê Lợi','NN5',18,TRUE),
('DE-GT-TOI',17,14,(CURRENT_DATE + 14) + (11 - EXTRACT(ISODOW FROM (CURRENT_DATE + 14))::int) % 7,(CURRENT_DATE + 14) + (11 - EXTRACT(ISODOW FROM (CURRENT_DATE + 14))::int) % 7 + 83,'Thứ 3, Thứ 5 · 20:00 – 21:30','Cơ sở Lê Lợi','NN5',18,TRUE),
('DE-GT-CUOITUAN',17,14,(CURRENT_DATE + 16) + (13 - EXTRACT(ISODOW FROM (CURRENT_DATE + 16))::int) % 7,(CURRENT_DATE + 16) + (13 - EXTRACT(ISODOW FROM (CURRENT_DATE + 16))::int) % 7 + 83,'Thứ 7, Chủ nhật · 10:15 – 12:15','Cơ sở Lê Lợi','NN5',18,TRUE),
('IT-CB-SANG',18,15,(CURRENT_DATE + 18) + (8 - EXTRACT(ISODOW FROM (CURRENT_DATE + 18))::int) % 7,(CURRENT_DATE + 18) + (8 - EXTRACT(ISODOW FROM (CURRENT_DATE + 18))::int) % 7 + 83,'Thứ 2, Thứ 4 · 08:00 – 09:30','Cơ sở Quang Trung','NN6',18,TRUE),
('IT-CB-TOI',18,15,(CURRENT_DATE + 14) + (11 - EXTRACT(ISODOW FROM (CURRENT_DATE + 14))::int) % 7,(CURRENT_DATE + 14) + (11 - EXTRACT(ISODOW FROM (CURRENT_DATE + 14))::int) % 7 + 83,'Thứ 3, Thứ 5 · 18:30 – 20:00','Cơ sở Quang Trung','NN6',18,TRUE),
('IT-CB-CUOITUAN',18,15,(CURRENT_DATE + 16) + (13 - EXTRACT(ISODOW FROM (CURRENT_DATE + 16))::int) % 7,(CURRENT_DATE + 16) + (13 - EXTRACT(ISODOW FROM (CURRENT_DATE + 16))::int) % 7 + 83,'Thứ 7, Chủ nhật · 08:00 – 10:00','Cơ sở Quang Trung','NN6',18,TRUE),
('IT-GT-SANG',19,15,(CURRENT_DATE + 18) + (8 - EXTRACT(ISODOW FROM (CURRENT_DATE + 18))::int) % 7,(CURRENT_DATE + 18) + (8 - EXTRACT(ISODOW FROM (CURRENT_DATE + 18))::int) % 7 + 83,'Thứ 2, Thứ 4 · 10:00 – 11:30','Cơ sở Quang Trung','NN6',18,TRUE),
('IT-GT-TOI',19,15,(CURRENT_DATE + 14) + (11 - EXTRACT(ISODOW FROM (CURRENT_DATE + 14))::int) % 7,(CURRENT_DATE + 14) + (11 - EXTRACT(ISODOW FROM (CURRENT_DATE + 14))::int) % 7 + 83,'Thứ 3, Thứ 5 · 20:00 – 21:30','Cơ sở Quang Trung','NN6',18,TRUE),
('IT-GT-CUOITUAN',19,15,(CURRENT_DATE + 16) + (13 - EXTRACT(ISODOW FROM (CURRENT_DATE + 16))::int) % 7,(CURRENT_DATE + 16) + (13 - EXTRACT(ISODOW FROM (CURRENT_DATE + 16))::int) % 7 + 83,'Thứ 7, Chủ nhật · 10:15 – 12:15','Cơ sở Quang Trung','NN6',18,TRUE),
('ES-CB-SANG',20,16,(CURRENT_DATE + 18) + (8 - EXTRACT(ISODOW FROM (CURRENT_DATE + 18))::int) % 7,(CURRENT_DATE + 18) + (8 - EXTRACT(ISODOW FROM (CURRENT_DATE + 18))::int) % 7 + 83,'Thứ 2, Thứ 4 · 08:00 – 09:30','Cơ sở Lê Lợi','NN7',18,TRUE),
('ES-CB-TOI',20,16,(CURRENT_DATE + 14) + (11 - EXTRACT(ISODOW FROM (CURRENT_DATE + 14))::int) % 7,(CURRENT_DATE + 14) + (11 - EXTRACT(ISODOW FROM (CURRENT_DATE + 14))::int) % 7 + 83,'Thứ 3, Thứ 5 · 18:30 – 20:00','Cơ sở Lê Lợi','NN7',18,TRUE),
('ES-CB-CUOITUAN',20,16,(CURRENT_DATE + 16) + (13 - EXTRACT(ISODOW FROM (CURRENT_DATE + 16))::int) % 7,(CURRENT_DATE + 16) + (13 - EXTRACT(ISODOW FROM (CURRENT_DATE + 16))::int) % 7 + 83,'Thứ 7, Chủ nhật · 08:00 – 10:00','Cơ sở Lê Lợi','NN7',18,TRUE),
('ES-GT-SANG',21,16,(CURRENT_DATE + 18) + (8 - EXTRACT(ISODOW FROM (CURRENT_DATE + 18))::int) % 7,(CURRENT_DATE + 18) + (8 - EXTRACT(ISODOW FROM (CURRENT_DATE + 18))::int) % 7 + 83,'Thứ 2, Thứ 4 · 10:00 – 11:30','Cơ sở Lê Lợi','NN7',18,TRUE),
('ES-GT-TOI',21,16,(CURRENT_DATE + 14) + (11 - EXTRACT(ISODOW FROM (CURRENT_DATE + 14))::int) % 7,(CURRENT_DATE + 14) + (11 - EXTRACT(ISODOW FROM (CURRENT_DATE + 14))::int) % 7 + 83,'Thứ 3, Thứ 5 · 20:00 – 21:30','Cơ sở Lê Lợi','NN7',18,TRUE),
('ES-GT-CUOITUAN',21,16,(CURRENT_DATE + 16) + (13 - EXTRACT(ISODOW FROM (CURRENT_DATE + 16))::int) % 7,(CURRENT_DATE + 16) + (13 - EXTRACT(ISODOW FROM (CURRENT_DATE + 16))::int) % 7 + 83,'Thứ 7, Chủ nhật · 10:15 – 12:15','Cơ sở Lê Lợi','NN7',18,TRUE),
('PT-CB-SANG',22,17,(CURRENT_DATE + 18) + (8 - EXTRACT(ISODOW FROM (CURRENT_DATE + 18))::int) % 7,(CURRENT_DATE + 18) + (8 - EXTRACT(ISODOW FROM (CURRENT_DATE + 18))::int) % 7 + 83,'Thứ 2, Thứ 4 · 08:00 – 09:30','Cơ sở Quang Trung','NN8',18,TRUE),
('PT-CB-TOI',22,17,(CURRENT_DATE + 14) + (11 - EXTRACT(ISODOW FROM (CURRENT_DATE + 14))::int) % 7,(CURRENT_DATE + 14) + (11 - EXTRACT(ISODOW FROM (CURRENT_DATE + 14))::int) % 7 + 83,'Thứ 3, Thứ 5 · 18:30 – 20:00','Cơ sở Quang Trung','NN8',18,TRUE),
('PT-CB-CUOITUAN',22,17,(CURRENT_DATE + 16) + (13 - EXTRACT(ISODOW FROM (CURRENT_DATE + 16))::int) % 7,(CURRENT_DATE + 16) + (13 - EXTRACT(ISODOW FROM (CURRENT_DATE + 16))::int) % 7 + 83,'Thứ 7, Chủ nhật · 08:00 – 10:00','Cơ sở Quang Trung','NN8',18,TRUE),
('PT-GT-SANG',23,17,(CURRENT_DATE + 18) + (8 - EXTRACT(ISODOW FROM (CURRENT_DATE + 18))::int) % 7,(CURRENT_DATE + 18) + (8 - EXTRACT(ISODOW FROM (CURRENT_DATE + 18))::int) % 7 + 83,'Thứ 2, Thứ 4 · 10:00 – 11:30','Cơ sở Quang Trung','NN8',18,TRUE),
('PT-GT-TOI',23,17,(CURRENT_DATE + 14) + (11 - EXTRACT(ISODOW FROM (CURRENT_DATE + 14))::int) % 7,(CURRENT_DATE + 14) + (11 - EXTRACT(ISODOW FROM (CURRENT_DATE + 14))::int) % 7 + 83,'Thứ 3, Thứ 5 · 20:00 – 21:30','Cơ sở Quang Trung','NN8',18,TRUE),
('PT-GT-CUOITUAN',23,17,(CURRENT_DATE + 16) + (13 - EXTRACT(ISODOW FROM (CURRENT_DATE + 16))::int) % 7,(CURRENT_DATE + 16) + (13 - EXTRACT(ISODOW FROM (CURRENT_DATE + 16))::int) % 7 + 83,'Thứ 7, Chủ nhật · 10:15 – 12:15','Cơ sở Quang Trung','NN8',18,TRUE),
('RU-CB-SANG',24,18,(CURRENT_DATE + 18) + (8 - EXTRACT(ISODOW FROM (CURRENT_DATE + 18))::int) % 7,(CURRENT_DATE + 18) + (8 - EXTRACT(ISODOW FROM (CURRENT_DATE + 18))::int) % 7 + 83,'Thứ 2, Thứ 4 · 08:00 – 09:30','Cơ sở Lê Lợi','NN9',18,TRUE),
('RU-CB-TOI',24,18,(CURRENT_DATE + 14) + (11 - EXTRACT(ISODOW FROM (CURRENT_DATE + 14))::int) % 7,(CURRENT_DATE + 14) + (11 - EXTRACT(ISODOW FROM (CURRENT_DATE + 14))::int) % 7 + 83,'Thứ 3, Thứ 5 · 18:30 – 20:00','Cơ sở Lê Lợi','NN9',18,TRUE),
('RU-CB-CUOITUAN',24,18,(CURRENT_DATE + 16) + (13 - EXTRACT(ISODOW FROM (CURRENT_DATE + 16))::int) % 7,(CURRENT_DATE + 16) + (13 - EXTRACT(ISODOW FROM (CURRENT_DATE + 16))::int) % 7 + 83,'Thứ 7, Chủ nhật · 08:00 – 10:00','Cơ sở Lê Lợi','NN9',18,TRUE),
('RU-GT-SANG',25,18,(CURRENT_DATE + 18) + (8 - EXTRACT(ISODOW FROM (CURRENT_DATE + 18))::int) % 7,(CURRENT_DATE + 18) + (8 - EXTRACT(ISODOW FROM (CURRENT_DATE + 18))::int) % 7 + 83,'Thứ 2, Thứ 4 · 10:00 – 11:30','Cơ sở Lê Lợi','NN9',18,TRUE),
('RU-GT-TOI',25,18,(CURRENT_DATE + 14) + (11 - EXTRACT(ISODOW FROM (CURRENT_DATE + 14))::int) % 7,(CURRENT_DATE + 14) + (11 - EXTRACT(ISODOW FROM (CURRENT_DATE + 14))::int) % 7 + 83,'Thứ 3, Thứ 5 · 20:00 – 21:30','Cơ sở Lê Lợi','NN9',18,TRUE),
('RU-GT-CUOITUAN',25,18,(CURRENT_DATE + 16) + (13 - EXTRACT(ISODOW FROM (CURRENT_DATE + 16))::int) % 7,(CURRENT_DATE + 16) + (13 - EXTRACT(ISODOW FROM (CURRENT_DATE + 16))::int) % 7 + 83,'Thứ 7, Chủ nhật · 10:15 – 12:15','Cơ sở Lê Lợi','NN9',18,TRUE),
('AR-CB-SANG',26,19,(CURRENT_DATE + 18) + (8 - EXTRACT(ISODOW FROM (CURRENT_DATE + 18))::int) % 7,(CURRENT_DATE + 18) + (8 - EXTRACT(ISODOW FROM (CURRENT_DATE + 18))::int) % 7 + 83,'Thứ 2, Thứ 4 · 08:00 – 09:30','Cơ sở Quang Trung','NN10',18,TRUE),
('AR-CB-TOI',26,19,(CURRENT_DATE + 14) + (11 - EXTRACT(ISODOW FROM (CURRENT_DATE + 14))::int) % 7,(CURRENT_DATE + 14) + (11 - EXTRACT(ISODOW FROM (CURRENT_DATE + 14))::int) % 7 + 83,'Thứ 3, Thứ 5 · 18:30 – 20:00','Cơ sở Quang Trung','NN10',18,TRUE),
('AR-CB-CUOITUAN',26,19,(CURRENT_DATE + 16) + (13 - EXTRACT(ISODOW FROM (CURRENT_DATE + 16))::int) % 7,(CURRENT_DATE + 16) + (13 - EXTRACT(ISODOW FROM (CURRENT_DATE + 16))::int) % 7 + 83,'Thứ 7, Chủ nhật · 08:00 – 10:00','Cơ sở Quang Trung','NN10',18,TRUE),
('AR-GT-SANG',27,19,(CURRENT_DATE + 18) + (8 - EXTRACT(ISODOW FROM (CURRENT_DATE + 18))::int) % 7,(CURRENT_DATE + 18) + (8 - EXTRACT(ISODOW FROM (CURRENT_DATE + 18))::int) % 7 + 83,'Thứ 2, Thứ 4 · 10:00 – 11:30','Cơ sở Quang Trung','NN10',18,TRUE),
('AR-GT-TOI',27,19,(CURRENT_DATE + 14) + (11 - EXTRACT(ISODOW FROM (CURRENT_DATE + 14))::int) % 7,(CURRENT_DATE + 14) + (11 - EXTRACT(ISODOW FROM (CURRENT_DATE + 14))::int) % 7 + 83,'Thứ 3, Thứ 5 · 20:00 – 21:30','Cơ sở Quang Trung','NN10',18,TRUE),
('AR-GT-CUOITUAN',27,19,(CURRENT_DATE + 16) + (13 - EXTRACT(ISODOW FROM (CURRENT_DATE + 16))::int) % 7,(CURRENT_DATE + 16) + (13 - EXTRACT(ISODOW FROM (CURRENT_DATE + 16))::int) % 7 + 83,'Thứ 7, Chủ nhật · 10:15 – 12:15','Cơ sở Quang Trung','NN10',18,TRUE),
('HI-CB-SANG',28,20,(CURRENT_DATE + 18) + (8 - EXTRACT(ISODOW FROM (CURRENT_DATE + 18))::int) % 7,(CURRENT_DATE + 18) + (8 - EXTRACT(ISODOW FROM (CURRENT_DATE + 18))::int) % 7 + 83,'Thứ 2, Thứ 4 · 08:00 – 09:30','Cơ sở Lê Lợi','NN11',18,TRUE),
('HI-CB-TOI',28,20,(CURRENT_DATE + 14) + (11 - EXTRACT(ISODOW FROM (CURRENT_DATE + 14))::int) % 7,(CURRENT_DATE + 14) + (11 - EXTRACT(ISODOW FROM (CURRENT_DATE + 14))::int) % 7 + 83,'Thứ 3, Thứ 5 · 18:30 – 20:00','Cơ sở Lê Lợi','NN11',18,TRUE),
('HI-CB-CUOITUAN',28,20,(CURRENT_DATE + 16) + (13 - EXTRACT(ISODOW FROM (CURRENT_DATE + 16))::int) % 7,(CURRENT_DATE + 16) + (13 - EXTRACT(ISODOW FROM (CURRENT_DATE + 16))::int) % 7 + 83,'Thứ 7, Chủ nhật · 08:00 – 10:00','Cơ sở Lê Lợi','NN11',18,TRUE),
('HI-GT-SANG',29,20,(CURRENT_DATE + 18) + (8 - EXTRACT(ISODOW FROM (CURRENT_DATE + 18))::int) % 7,(CURRENT_DATE + 18) + (8 - EXTRACT(ISODOW FROM (CURRENT_DATE + 18))::int) % 7 + 83,'Thứ 2, Thứ 4 · 10:00 – 11:30','Cơ sở Lê Lợi','NN11',18,TRUE),
('HI-GT-TOI',29,20,(CURRENT_DATE + 14) + (11 - EXTRACT(ISODOW FROM (CURRENT_DATE + 14))::int) % 7,(CURRENT_DATE + 14) + (11 - EXTRACT(ISODOW FROM (CURRENT_DATE + 14))::int) % 7 + 83,'Thứ 3, Thứ 5 · 20:00 – 21:30','Cơ sở Lê Lợi','NN11',18,TRUE),
('HI-GT-CUOITUAN',29,20,(CURRENT_DATE + 16) + (13 - EXTRACT(ISODOW FROM (CURRENT_DATE + 16))::int) % 7,(CURRENT_DATE + 16) + (13 - EXTRACT(ISODOW FROM (CURRENT_DATE + 16))::int) % 7 + 83,'Thứ 7, Chủ nhật · 10:15 – 12:15','Cơ sở Lê Lợi','NN11',18,TRUE),
('TH-CB-SANG',30,21,(CURRENT_DATE + 18) + (8 - EXTRACT(ISODOW FROM (CURRENT_DATE + 18))::int) % 7,(CURRENT_DATE + 18) + (8 - EXTRACT(ISODOW FROM (CURRENT_DATE + 18))::int) % 7 + 83,'Thứ 2, Thứ 4 · 08:00 – 09:30','Cơ sở Quang Trung','NN12',18,TRUE),
('TH-CB-TOI',30,21,(CURRENT_DATE + 14) + (11 - EXTRACT(ISODOW FROM (CURRENT_DATE + 14))::int) % 7,(CURRENT_DATE + 14) + (11 - EXTRACT(ISODOW FROM (CURRENT_DATE + 14))::int) % 7 + 83,'Thứ 3, Thứ 5 · 18:30 – 20:00','Cơ sở Quang Trung','NN12',18,TRUE),
('TH-CB-CUOITUAN',30,21,(CURRENT_DATE + 16) + (13 - EXTRACT(ISODOW FROM (CURRENT_DATE + 16))::int) % 7,(CURRENT_DATE + 16) + (13 - EXTRACT(ISODOW FROM (CURRENT_DATE + 16))::int) % 7 + 83,'Thứ 7, Chủ nhật · 08:00 – 10:00','Cơ sở Quang Trung','NN12',18,TRUE),
('TH-GT-SANG',31,21,(CURRENT_DATE + 18) + (8 - EXTRACT(ISODOW FROM (CURRENT_DATE + 18))::int) % 7,(CURRENT_DATE + 18) + (8 - EXTRACT(ISODOW FROM (CURRENT_DATE + 18))::int) % 7 + 83,'Thứ 2, Thứ 4 · 10:00 – 11:30','Cơ sở Quang Trung','NN12',18,TRUE),
('TH-GT-TOI',31,21,(CURRENT_DATE + 14) + (11 - EXTRACT(ISODOW FROM (CURRENT_DATE + 14))::int) % 7,(CURRENT_DATE + 14) + (11 - EXTRACT(ISODOW FROM (CURRENT_DATE + 14))::int) % 7 + 83,'Thứ 3, Thứ 5 · 20:00 – 21:30','Cơ sở Quang Trung','NN12',18,TRUE),
('TH-GT-CUOITUAN',31,21,(CURRENT_DATE + 16) + (13 - EXTRACT(ISODOW FROM (CURRENT_DATE + 16))::int) % 7,(CURRENT_DATE + 16) + (13 - EXTRACT(ISODOW FROM (CURRENT_DATE + 16))::int) % 7 + 83,'Thứ 7, Chủ nhật · 10:15 – 12:15','Cơ sở Quang Trung','NN12',18,TRUE),
('ID-CB-SANG',32,22,(CURRENT_DATE + 18) + (8 - EXTRACT(ISODOW FROM (CURRENT_DATE + 18))::int) % 7,(CURRENT_DATE + 18) + (8 - EXTRACT(ISODOW FROM (CURRENT_DATE + 18))::int) % 7 + 83,'Thứ 2, Thứ 4 · 08:00 – 09:30','Cơ sở Lê Lợi','NN13',18,TRUE),
('ID-CB-TOI',32,22,(CURRENT_DATE + 14) + (11 - EXTRACT(ISODOW FROM (CURRENT_DATE + 14))::int) % 7,(CURRENT_DATE + 14) + (11 - EXTRACT(ISODOW FROM (CURRENT_DATE + 14))::int) % 7 + 83,'Thứ 3, Thứ 5 · 18:30 – 20:00','Cơ sở Lê Lợi','NN13',18,TRUE),
('ID-CB-CUOITUAN',32,22,(CURRENT_DATE + 16) + (13 - EXTRACT(ISODOW FROM (CURRENT_DATE + 16))::int) % 7,(CURRENT_DATE + 16) + (13 - EXTRACT(ISODOW FROM (CURRENT_DATE + 16))::int) % 7 + 83,'Thứ 7, Chủ nhật · 08:00 – 10:00','Cơ sở Lê Lợi','NN13',18,TRUE),
('ID-GT-SANG',33,22,(CURRENT_DATE + 18) + (8 - EXTRACT(ISODOW FROM (CURRENT_DATE + 18))::int) % 7,(CURRENT_DATE + 18) + (8 - EXTRACT(ISODOW FROM (CURRENT_DATE + 18))::int) % 7 + 83,'Thứ 2, Thứ 4 · 10:00 – 11:30','Cơ sở Lê Lợi','NN13',18,TRUE),
('ID-GT-TOI',33,22,(CURRENT_DATE + 14) + (11 - EXTRACT(ISODOW FROM (CURRENT_DATE + 14))::int) % 7,(CURRENT_DATE + 14) + (11 - EXTRACT(ISODOW FROM (CURRENT_DATE + 14))::int) % 7 + 83,'Thứ 3, Thứ 5 · 20:00 – 21:30','Cơ sở Lê Lợi','NN13',18,TRUE),
('ID-GT-CUOITUAN',33,22,(CURRENT_DATE + 16) + (13 - EXTRACT(ISODOW FROM (CURRENT_DATE + 16))::int) % 7,(CURRENT_DATE + 16) + (13 - EXTRACT(ISODOW FROM (CURRENT_DATE + 16))::int) % 7 + 83,'Thứ 7, Chủ nhật · 10:15 – 12:15','Cơ sở Lê Lợi','NN13',18,TRUE),
('VI-CB-SANG',34,23,(CURRENT_DATE + 18) + (8 - EXTRACT(ISODOW FROM (CURRENT_DATE + 18))::int) % 7,(CURRENT_DATE + 18) + (8 - EXTRACT(ISODOW FROM (CURRENT_DATE + 18))::int) % 7 + 83,'Thứ 2, Thứ 4 · 08:00 – 09:30','Cơ sở Quang Trung','NN14',18,TRUE),
('VI-CB-TOI',34,23,(CURRENT_DATE + 14) + (11 - EXTRACT(ISODOW FROM (CURRENT_DATE + 14))::int) % 7,(CURRENT_DATE + 14) + (11 - EXTRACT(ISODOW FROM (CURRENT_DATE + 14))::int) % 7 + 83,'Thứ 3, Thứ 5 · 18:30 – 20:00','Cơ sở Quang Trung','NN14',18,TRUE),
('VI-CB-CUOITUAN',34,23,(CURRENT_DATE + 16) + (13 - EXTRACT(ISODOW FROM (CURRENT_DATE + 16))::int) % 7,(CURRENT_DATE + 16) + (13 - EXTRACT(ISODOW FROM (CURRENT_DATE + 16))::int) % 7 + 83,'Thứ 7, Chủ nhật · 08:00 – 10:00','Cơ sở Quang Trung','NN14',18,TRUE),
('VI-GT-SANG',35,23,(CURRENT_DATE + 18) + (8 - EXTRACT(ISODOW FROM (CURRENT_DATE + 18))::int) % 7,(CURRENT_DATE + 18) + (8 - EXTRACT(ISODOW FROM (CURRENT_DATE + 18))::int) % 7 + 83,'Thứ 2, Thứ 4 · 10:00 – 11:30','Cơ sở Quang Trung','NN14',18,TRUE),
('VI-GT-TOI',35,23,(CURRENT_DATE + 14) + (11 - EXTRACT(ISODOW FROM (CURRENT_DATE + 14))::int) % 7,(CURRENT_DATE + 14) + (11 - EXTRACT(ISODOW FROM (CURRENT_DATE + 14))::int) % 7 + 83,'Thứ 3, Thứ 5 · 20:00 – 21:30','Cơ sở Quang Trung','NN14',18,TRUE),
('VI-GT-CUOITUAN',35,23,(CURRENT_DATE + 16) + (13 - EXTRACT(ISODOW FROM (CURRENT_DATE + 16))::int) % 7,(CURRENT_DATE + 16) + (13 - EXTRACT(ISODOW FROM (CURRENT_DATE + 16))::int) % 7 + 83,'Thứ 7, Chủ nhật · 10:15 – 12:15','Cơ sở Quang Trung','NN14',18,TRUE),
('TR-CB-SANG',36,24,(CURRENT_DATE + 18) + (8 - EXTRACT(ISODOW FROM (CURRENT_DATE + 18))::int) % 7,(CURRENT_DATE + 18) + (8 - EXTRACT(ISODOW FROM (CURRENT_DATE + 18))::int) % 7 + 83,'Thứ 2, Thứ 4 · 08:00 – 09:30','Cơ sở Lê Lợi','NN15',18,TRUE),
('TR-CB-TOI',36,24,(CURRENT_DATE + 14) + (11 - EXTRACT(ISODOW FROM (CURRENT_DATE + 14))::int) % 7,(CURRENT_DATE + 14) + (11 - EXTRACT(ISODOW FROM (CURRENT_DATE + 14))::int) % 7 + 83,'Thứ 3, Thứ 5 · 18:30 – 20:00','Cơ sở Lê Lợi','NN15',18,TRUE),
('TR-CB-CUOITUAN',36,24,(CURRENT_DATE + 16) + (13 - EXTRACT(ISODOW FROM (CURRENT_DATE + 16))::int) % 7,(CURRENT_DATE + 16) + (13 - EXTRACT(ISODOW FROM (CURRENT_DATE + 16))::int) % 7 + 83,'Thứ 7, Chủ nhật · 08:00 – 10:00','Cơ sở Lê Lợi','NN15',18,TRUE),
('TR-GT-SANG',37,24,(CURRENT_DATE + 18) + (8 - EXTRACT(ISODOW FROM (CURRENT_DATE + 18))::int) % 7,(CURRENT_DATE + 18) + (8 - EXTRACT(ISODOW FROM (CURRENT_DATE + 18))::int) % 7 + 83,'Thứ 2, Thứ 4 · 10:00 – 11:30','Cơ sở Lê Lợi','NN15',18,TRUE),
('TR-GT-TOI',37,24,(CURRENT_DATE + 14) + (11 - EXTRACT(ISODOW FROM (CURRENT_DATE + 14))::int) % 7,(CURRENT_DATE + 14) + (11 - EXTRACT(ISODOW FROM (CURRENT_DATE + 14))::int) % 7 + 83,'Thứ 3, Thứ 5 · 20:00 – 21:30','Cơ sở Lê Lợi','NN15',18,TRUE),
('TR-GT-CUOITUAN',37,24,(CURRENT_DATE + 16) + (13 - EXTRACT(ISODOW FROM (CURRENT_DATE + 16))::int) % 7,(CURRENT_DATE + 16) + (13 - EXTRACT(ISODOW FROM (CURRENT_DATE + 16))::int) % 7 + 83,'Thứ 7, Chủ nhật · 10:15 – 12:15','Cơ sở Lê Lợi','NN15',18,TRUE),
('EN-C1-1',38,1,(CURRENT_DATE + 25) + (8 - EXTRACT(ISODOW FROM (CURRENT_DATE + 25))::int) % 7,(CURRENT_DATE + 25) + (8 - EXTRACT(ISODOW FROM (CURRENT_DATE + 25))::int) % 7 + 83,'Thứ 2, Thứ 4 · 08:00 – 09:30','Cơ sở Lê Lợi','LV-en-C1',18,TRUE),
('EN-C1-2',38,1,(CURRENT_DATE + 21) + (11 - EXTRACT(ISODOW FROM (CURRENT_DATE + 21))::int) % 7,(CURRENT_DATE + 21) + (11 - EXTRACT(ISODOW FROM (CURRENT_DATE + 21))::int) % 7 + 83,'Thứ 3, Thứ 5 · 18:00 – 19:30','Cơ sở Lê Lợi','LV-en-C1',18,TRUE),
('EN-C1-3',38,1,(CURRENT_DATE + 23) + (13 - EXTRACT(ISODOW FROM (CURRENT_DATE + 23))::int) % 7,(CURRENT_DATE + 23) + (13 - EXTRACT(ISODOW FROM (CURRENT_DATE + 23))::int) % 7 + 83,'Thứ 7 · 08:00 – 09:30','Cơ sở Lê Lợi','LV-en-C1',18,TRUE),
('EN-C2-1',39,1,(CURRENT_DATE + 25) + (8 - EXTRACT(ISODOW FROM (CURRENT_DATE + 25))::int) % 7,(CURRENT_DATE + 25) + (8 - EXTRACT(ISODOW FROM (CURRENT_DATE + 25))::int) % 7 + 83,'Thứ 2, Thứ 4 · 10:00 – 11:30','Cơ sở Lê Lợi','LV-en-C2',18,TRUE),
('EN-C2-2',39,1,(CURRENT_DATE + 21) + (11 - EXTRACT(ISODOW FROM (CURRENT_DATE + 21))::int) % 7,(CURRENT_DATE + 21) + (11 - EXTRACT(ISODOW FROM (CURRENT_DATE + 21))::int) % 7 + 83,'Thứ 3, Thứ 5 · 19:30 – 21:00','Cơ sở Lê Lợi','LV-en-C2',18,TRUE),
('EN-C2-3',39,1,(CURRENT_DATE + 23) + (13 - EXTRACT(ISODOW FROM (CURRENT_DATE + 23))::int) % 7,(CURRENT_DATE + 23) + (13 - EXTRACT(ISODOW FROM (CURRENT_DATE + 23))::int) % 7 + 83,'Thứ 7 · 10:00 – 11:30','Cơ sở Lê Lợi','LV-en-C2',18,TRUE),
('ZH-HSK3-1',40,10,(CURRENT_DATE + 21) + (11 - EXTRACT(ISODOW FROM (CURRENT_DATE + 21))::int) % 7,(CURRENT_DATE + 21) + (11 - EXTRACT(ISODOW FROM (CURRENT_DATE + 21))::int) % 7 + 83,'Thứ 3, Thứ 5 · 08:00 – 09:30','Cơ sở Lê Lợi','LV-zh-HSK3',18,TRUE),
('ZH-HSK3-2',40,10,(CURRENT_DATE + 25) + (8 - EXTRACT(ISODOW FROM (CURRENT_DATE + 25))::int) % 7,(CURRENT_DATE + 25) + (8 - EXTRACT(ISODOW FROM (CURRENT_DATE + 25))::int) % 7 + 83,'Thứ 2, Thứ 4 · 18:00 – 19:30','Cơ sở Lê Lợi','LV-zh-HSK3',18,TRUE),
('ZH-HSK3-3',40,10,(CURRENT_DATE + 23) + (13 - EXTRACT(ISODOW FROM (CURRENT_DATE + 23))::int) % 7,(CURRENT_DATE + 23) + (13 - EXTRACT(ISODOW FROM (CURRENT_DATE + 23))::int) % 7 + 83,'Thứ 7 · 13:30 – 15:00','Cơ sở Lê Lợi','LV-zh-HSK3',18,TRUE),
('ZH-HSK4-1',41,10,(CURRENT_DATE + 21) + (11 - EXTRACT(ISODOW FROM (CURRENT_DATE + 21))::int) % 7,(CURRENT_DATE + 21) + (11 - EXTRACT(ISODOW FROM (CURRENT_DATE + 21))::int) % 7 + 83,'Thứ 3, Thứ 5 · 10:00 – 11:30','Cơ sở Lê Lợi','LV-zh-HSK4',18,TRUE),
('ZH-HSK4-2',41,10,(CURRENT_DATE + 25) + (8 - EXTRACT(ISODOW FROM (CURRENT_DATE + 25))::int) % 7,(CURRENT_DATE + 25) + (8 - EXTRACT(ISODOW FROM (CURRENT_DATE + 25))::int) % 7 + 83,'Thứ 2, Thứ 4 · 19:30 – 21:00','Cơ sở Lê Lợi','LV-zh-HSK4',18,TRUE),
('ZH-HSK4-3',41,10,(CURRENT_DATE + 23) + (13 - EXTRACT(ISODOW FROM (CURRENT_DATE + 23))::int) % 7,(CURRENT_DATE + 23) + (13 - EXTRACT(ISODOW FROM (CURRENT_DATE + 23))::int) % 7 + 83,'Thứ 7 · 15:30 – 17:00','Cơ sở Lê Lợi','LV-zh-HSK4',18,TRUE),
('ZH-HSK5-1',42,10,(CURRENT_DATE + 22) + (12 - EXTRACT(ISODOW FROM (CURRENT_DATE + 22))::int) % 7,(CURRENT_DATE + 22) + (12 - EXTRACT(ISODOW FROM (CURRENT_DATE + 22))::int) % 7 + 83,'Thứ 6 · 08:00 – 09:30','Cơ sở Lê Lợi','LV-zh-HSK5',18,TRUE),
('ZH-HSK5-2',42,10,(CURRENT_DATE + 22) + (12 - EXTRACT(ISODOW FROM (CURRENT_DATE + 22))::int) % 7,(CURRENT_DATE + 22) + (12 - EXTRACT(ISODOW FROM (CURRENT_DATE + 22))::int) % 7 + 83,'Thứ 6 · 18:00 – 19:30','Cơ sở Lê Lợi','LV-zh-HSK5',18,TRUE),
('ZH-HSK5-3',42,10,(CURRENT_DATE + 23) + (13 - EXTRACT(ISODOW FROM (CURRENT_DATE + 23))::int) % 7,(CURRENT_DATE + 23) + (13 - EXTRACT(ISODOW FROM (CURRENT_DATE + 23))::int) % 7 + 83,'Thứ 7 · 18:00 – 19:30','Cơ sở Lê Lợi','LV-zh-HSK5',18,TRUE),
('ZH-HSK6-1',43,10,(CURRENT_DATE + 22) + (12 - EXTRACT(ISODOW FROM (CURRENT_DATE + 22))::int) % 7,(CURRENT_DATE + 22) + (12 - EXTRACT(ISODOW FROM (CURRENT_DATE + 22))::int) % 7 + 83,'Thứ 6 · 10:00 – 11:30','Cơ sở Lê Lợi','LV-zh-HSK6',18,TRUE),
('ZH-HSK6-2',43,10,(CURRENT_DATE + 22) + (12 - EXTRACT(ISODOW FROM (CURRENT_DATE + 22))::int) % 7,(CURRENT_DATE + 22) + (12 - EXTRACT(ISODOW FROM (CURRENT_DATE + 22))::int) % 7 + 83,'Thứ 6 · 19:30 – 21:00','Cơ sở Lê Lợi','LV-zh-HSK6',18,TRUE),
('ZH-HSK6-3',43,10,(CURRENT_DATE + 23) + (13 - EXTRACT(ISODOW FROM (CURRENT_DATE + 23))::int) % 7,(CURRENT_DATE + 23) + (13 - EXTRACT(ISODOW FROM (CURRENT_DATE + 23))::int) % 7 + 83,'Thứ 7 · 19:30 – 21:00','Cơ sở Lê Lợi','LV-zh-HSK6',18,TRUE),
('ZH-HSK7-9-1',44,10,(CURRENT_DATE + 25) + (8 - EXTRACT(ISODOW FROM (CURRENT_DATE + 25))::int) % 7,(CURRENT_DATE + 25) + (8 - EXTRACT(ISODOW FROM (CURRENT_DATE + 25))::int) % 7 + 83,'Thứ 2, Thứ 4 · 13:30 – 15:00','Cơ sở Lê Lợi','LV-zh-HSK7-9',18,TRUE),
('ZH-HSK7-9-2',44,10,(CURRENT_DATE + 24) + (14 - EXTRACT(ISODOW FROM (CURRENT_DATE + 24))::int) % 7,(CURRENT_DATE + 24) + (14 - EXTRACT(ISODOW FROM (CURRENT_DATE + 24))::int) % 7 + 83,'Chủ nhật · 18:00 – 19:30','Cơ sở Lê Lợi','LV-zh-HSK7-9',18,TRUE),
('ZH-HSK7-9-3',44,10,(CURRENT_DATE + 24) + (14 - EXTRACT(ISODOW FROM (CURRENT_DATE + 24))::int) % 7,(CURRENT_DATE + 24) + (14 - EXTRACT(ISODOW FROM (CURRENT_DATE + 24))::int) % 7 + 83,'Chủ nhật · 13:30 – 15:00','Cơ sở Lê Lợi','LV-zh-HSK7-9',18,TRUE),
('KO-TOPIK3-1',45,11,(CURRENT_DATE + 21) + (11 - EXTRACT(ISODOW FROM (CURRENT_DATE + 21))::int) % 7,(CURRENT_DATE + 21) + (11 - EXTRACT(ISODOW FROM (CURRENT_DATE + 21))::int) % 7 + 83,'Thứ 3, Thứ 5 · 08:00 – 09:30','Cơ sở Lê Lợi','LV-ko-TOPIK3',18,TRUE),
('KO-TOPIK3-2',45,11,(CURRENT_DATE + 25) + (8 - EXTRACT(ISODOW FROM (CURRENT_DATE + 25))::int) % 7,(CURRENT_DATE + 25) + (8 - EXTRACT(ISODOW FROM (CURRENT_DATE + 25))::int) % 7 + 83,'Thứ 2, Thứ 4 · 18:00 – 19:30','Cơ sở Lê Lợi','LV-ko-TOPIK3',18,TRUE),
('KO-TOPIK3-3',45,11,(CURRENT_DATE + 23) + (13 - EXTRACT(ISODOW FROM (CURRENT_DATE + 23))::int) % 7,(CURRENT_DATE + 23) + (13 - EXTRACT(ISODOW FROM (CURRENT_DATE + 23))::int) % 7 + 83,'Thứ 7 · 13:30 – 15:00','Cơ sở Lê Lợi','LV-ko-TOPIK3',18,TRUE),
('KO-TOPIK4-1',46,11,(CURRENT_DATE + 21) + (11 - EXTRACT(ISODOW FROM (CURRENT_DATE + 21))::int) % 7,(CURRENT_DATE + 21) + (11 - EXTRACT(ISODOW FROM (CURRENT_DATE + 21))::int) % 7 + 83,'Thứ 3, Thứ 5 · 10:00 – 11:30','Cơ sở Lê Lợi','LV-ko-TOPIK4',18,TRUE),
('KO-TOPIK4-2',46,11,(CURRENT_DATE + 25) + (8 - EXTRACT(ISODOW FROM (CURRENT_DATE + 25))::int) % 7,(CURRENT_DATE + 25) + (8 - EXTRACT(ISODOW FROM (CURRENT_DATE + 25))::int) % 7 + 83,'Thứ 2, Thứ 4 · 19:30 – 21:00','Cơ sở Lê Lợi','LV-ko-TOPIK4',18,TRUE),
('KO-TOPIK4-3',46,11,(CURRENT_DATE + 23) + (13 - EXTRACT(ISODOW FROM (CURRENT_DATE + 23))::int) % 7,(CURRENT_DATE + 23) + (13 - EXTRACT(ISODOW FROM (CURRENT_DATE + 23))::int) % 7 + 83,'Thứ 7 · 15:30 – 17:00','Cơ sở Lê Lợi','LV-ko-TOPIK4',18,TRUE),
('KO-TOPIK5-1',47,11,(CURRENT_DATE + 22) + (12 - EXTRACT(ISODOW FROM (CURRENT_DATE + 22))::int) % 7,(CURRENT_DATE + 22) + (12 - EXTRACT(ISODOW FROM (CURRENT_DATE + 22))::int) % 7 + 83,'Thứ 6 · 08:00 – 09:30','Cơ sở Lê Lợi','LV-ko-TOPIK5',18,TRUE),
('KO-TOPIK5-2',47,11,(CURRENT_DATE + 22) + (12 - EXTRACT(ISODOW FROM (CURRENT_DATE + 22))::int) % 7,(CURRENT_DATE + 22) + (12 - EXTRACT(ISODOW FROM (CURRENT_DATE + 22))::int) % 7 + 83,'Thứ 6 · 18:00 – 19:30','Cơ sở Lê Lợi','LV-ko-TOPIK5',18,TRUE),
('KO-TOPIK5-3',47,11,(CURRENT_DATE + 23) + (13 - EXTRACT(ISODOW FROM (CURRENT_DATE + 23))::int) % 7,(CURRENT_DATE + 23) + (13 - EXTRACT(ISODOW FROM (CURRENT_DATE + 23))::int) % 7 + 83,'Thứ 7 · 18:00 – 19:30','Cơ sở Lê Lợi','LV-ko-TOPIK5',18,TRUE),
('KO-TOPIK6-1',48,11,(CURRENT_DATE + 22) + (12 - EXTRACT(ISODOW FROM (CURRENT_DATE + 22))::int) % 7,(CURRENT_DATE + 22) + (12 - EXTRACT(ISODOW FROM (CURRENT_DATE + 22))::int) % 7 + 83,'Thứ 6 · 10:00 – 11:30','Cơ sở Lê Lợi','LV-ko-TOPIK6',18,TRUE),
('KO-TOPIK6-2',48,11,(CURRENT_DATE + 22) + (12 - EXTRACT(ISODOW FROM (CURRENT_DATE + 22))::int) % 7,(CURRENT_DATE + 22) + (12 - EXTRACT(ISODOW FROM (CURRENT_DATE + 22))::int) % 7 + 83,'Thứ 6 · 19:30 – 21:00','Cơ sở Lê Lợi','LV-ko-TOPIK6',18,TRUE),
('KO-TOPIK6-3',48,11,(CURRENT_DATE + 23) + (13 - EXTRACT(ISODOW FROM (CURRENT_DATE + 23))::int) % 7,(CURRENT_DATE + 23) + (13 - EXTRACT(ISODOW FROM (CURRENT_DATE + 23))::int) % 7 + 83,'Thứ 7 · 19:30 – 21:00','Cơ sở Lê Lợi','LV-ko-TOPIK6',18,TRUE),
('JA-N3-1',49,12,(CURRENT_DATE + 21) + (11 - EXTRACT(ISODOW FROM (CURRENT_DATE + 21))::int) % 7,(CURRENT_DATE + 21) + (11 - EXTRACT(ISODOW FROM (CURRENT_DATE + 21))::int) % 7 + 83,'Thứ 3, Thứ 5 · 08:00 – 09:30','Cơ sở Lê Lợi','LV-ja-N3',18,TRUE),
('JA-N3-2',49,12,(CURRENT_DATE + 25) + (8 - EXTRACT(ISODOW FROM (CURRENT_DATE + 25))::int) % 7,(CURRENT_DATE + 25) + (8 - EXTRACT(ISODOW FROM (CURRENT_DATE + 25))::int) % 7 + 83,'Thứ 2, Thứ 4 · 18:00 – 19:30','Cơ sở Lê Lợi','LV-ja-N3',18,TRUE),
('JA-N3-3',49,12,(CURRENT_DATE + 23) + (13 - EXTRACT(ISODOW FROM (CURRENT_DATE + 23))::int) % 7,(CURRENT_DATE + 23) + (13 - EXTRACT(ISODOW FROM (CURRENT_DATE + 23))::int) % 7 + 83,'Thứ 7 · 13:30 – 15:00','Cơ sở Lê Lợi','LV-ja-N3',18,TRUE),
('JA-N2-1',50,12,(CURRENT_DATE + 21) + (11 - EXTRACT(ISODOW FROM (CURRENT_DATE + 21))::int) % 7,(CURRENT_DATE + 21) + (11 - EXTRACT(ISODOW FROM (CURRENT_DATE + 21))::int) % 7 + 83,'Thứ 3, Thứ 5 · 10:00 – 11:30','Cơ sở Lê Lợi','LV-ja-N2',18,TRUE),
('JA-N2-2',50,12,(CURRENT_DATE + 25) + (8 - EXTRACT(ISODOW FROM (CURRENT_DATE + 25))::int) % 7,(CURRENT_DATE + 25) + (8 - EXTRACT(ISODOW FROM (CURRENT_DATE + 25))::int) % 7 + 83,'Thứ 2, Thứ 4 · 19:30 – 21:00','Cơ sở Lê Lợi','LV-ja-N2',18,TRUE),
('JA-N2-3',50,12,(CURRENT_DATE + 23) + (13 - EXTRACT(ISODOW FROM (CURRENT_DATE + 23))::int) % 7,(CURRENT_DATE + 23) + (13 - EXTRACT(ISODOW FROM (CURRENT_DATE + 23))::int) % 7 + 83,'Thứ 7 · 15:30 – 17:00','Cơ sở Lê Lợi','LV-ja-N2',18,TRUE),
('JA-N1-1',51,12,(CURRENT_DATE + 22) + (12 - EXTRACT(ISODOW FROM (CURRENT_DATE + 22))::int) % 7,(CURRENT_DATE + 22) + (12 - EXTRACT(ISODOW FROM (CURRENT_DATE + 22))::int) % 7 + 83,'Thứ 6 · 08:00 – 09:30','Cơ sở Lê Lợi','LV-ja-N1',18,TRUE),
('JA-N1-2',51,12,(CURRENT_DATE + 22) + (12 - EXTRACT(ISODOW FROM (CURRENT_DATE + 22))::int) % 7,(CURRENT_DATE + 22) + (12 - EXTRACT(ISODOW FROM (CURRENT_DATE + 22))::int) % 7 + 83,'Thứ 6 · 18:00 – 19:30','Cơ sở Lê Lợi','LV-ja-N1',18,TRUE),
('JA-N1-3',51,12,(CURRENT_DATE + 23) + (13 - EXTRACT(ISODOW FROM (CURRENT_DATE + 23))::int) % 7,(CURRENT_DATE + 23) + (13 - EXTRACT(ISODOW FROM (CURRENT_DATE + 23))::int) % 7 + 83,'Thứ 7 · 18:00 – 19:30','Cơ sở Lê Lợi','LV-ja-N1',18,TRUE),
('FR-B1-1',52,13,(CURRENT_DATE + 21) + (11 - EXTRACT(ISODOW FROM (CURRENT_DATE + 21))::int) % 7,(CURRENT_DATE + 21) + (11 - EXTRACT(ISODOW FROM (CURRENT_DATE + 21))::int) % 7 + 83,'Thứ 3, Thứ 5 · 08:00 – 09:30','Cơ sở Lê Lợi','LV-fr-B1',18,TRUE),
('FR-B1-2',52,13,(CURRENT_DATE + 25) + (8 - EXTRACT(ISODOW FROM (CURRENT_DATE + 25))::int) % 7,(CURRENT_DATE + 25) + (8 - EXTRACT(ISODOW FROM (CURRENT_DATE + 25))::int) % 7 + 83,'Thứ 2, Thứ 4 · 18:00 – 19:30','Cơ sở Lê Lợi','LV-fr-B1',18,TRUE),
('FR-B1-3',52,13,(CURRENT_DATE + 23) + (13 - EXTRACT(ISODOW FROM (CURRENT_DATE + 23))::int) % 7,(CURRENT_DATE + 23) + (13 - EXTRACT(ISODOW FROM (CURRENT_DATE + 23))::int) % 7 + 83,'Thứ 7 · 13:30 – 15:00','Cơ sở Lê Lợi','LV-fr-B1',18,TRUE),
('FR-B2-1',53,13,(CURRENT_DATE + 21) + (11 - EXTRACT(ISODOW FROM (CURRENT_DATE + 21))::int) % 7,(CURRENT_DATE + 21) + (11 - EXTRACT(ISODOW FROM (CURRENT_DATE + 21))::int) % 7 + 83,'Thứ 3, Thứ 5 · 10:00 – 11:30','Cơ sở Lê Lợi','LV-fr-B2',18,TRUE),
('FR-B2-2',53,13,(CURRENT_DATE + 25) + (8 - EXTRACT(ISODOW FROM (CURRENT_DATE + 25))::int) % 7,(CURRENT_DATE + 25) + (8 - EXTRACT(ISODOW FROM (CURRENT_DATE + 25))::int) % 7 + 83,'Thứ 2, Thứ 4 · 19:30 – 21:00','Cơ sở Lê Lợi','LV-fr-B2',18,TRUE),
('FR-B2-3',53,13,(CURRENT_DATE + 23) + (13 - EXTRACT(ISODOW FROM (CURRENT_DATE + 23))::int) % 7,(CURRENT_DATE + 23) + (13 - EXTRACT(ISODOW FROM (CURRENT_DATE + 23))::int) % 7 + 83,'Thứ 7 · 15:30 – 17:00','Cơ sở Lê Lợi','LV-fr-B2',18,TRUE),
('FR-C1-1',54,13,(CURRENT_DATE + 22) + (12 - EXTRACT(ISODOW FROM (CURRENT_DATE + 22))::int) % 7,(CURRENT_DATE + 22) + (12 - EXTRACT(ISODOW FROM (CURRENT_DATE + 22))::int) % 7 + 83,'Thứ 6 · 08:00 – 09:30','Cơ sở Lê Lợi','LV-fr-C1',18,TRUE),
('FR-C1-2',54,13,(CURRENT_DATE + 22) + (12 - EXTRACT(ISODOW FROM (CURRENT_DATE + 22))::int) % 7,(CURRENT_DATE + 22) + (12 - EXTRACT(ISODOW FROM (CURRENT_DATE + 22))::int) % 7 + 83,'Thứ 6 · 18:00 – 19:30','Cơ sở Lê Lợi','LV-fr-C1',18,TRUE),
('FR-C1-3',54,13,(CURRENT_DATE + 23) + (13 - EXTRACT(ISODOW FROM (CURRENT_DATE + 23))::int) % 7,(CURRENT_DATE + 23) + (13 - EXTRACT(ISODOW FROM (CURRENT_DATE + 23))::int) % 7 + 83,'Thứ 7 · 18:00 – 19:30','Cơ sở Lê Lợi','LV-fr-C1',18,TRUE),
('FR-C2-1',55,13,(CURRENT_DATE + 22) + (12 - EXTRACT(ISODOW FROM (CURRENT_DATE + 22))::int) % 7,(CURRENT_DATE + 22) + (12 - EXTRACT(ISODOW FROM (CURRENT_DATE + 22))::int) % 7 + 83,'Thứ 6 · 10:00 – 11:30','Cơ sở Lê Lợi','LV-fr-C2',18,TRUE),
('FR-C2-2',55,13,(CURRENT_DATE + 22) + (12 - EXTRACT(ISODOW FROM (CURRENT_DATE + 22))::int) % 7,(CURRENT_DATE + 22) + (12 - EXTRACT(ISODOW FROM (CURRENT_DATE + 22))::int) % 7 + 83,'Thứ 6 · 19:30 – 21:00','Cơ sở Lê Lợi','LV-fr-C2',18,TRUE),
('FR-C2-3',55,13,(CURRENT_DATE + 23) + (13 - EXTRACT(ISODOW FROM (CURRENT_DATE + 23))::int) % 7,(CURRENT_DATE + 23) + (13 - EXTRACT(ISODOW FROM (CURRENT_DATE + 23))::int) % 7 + 83,'Thứ 7 · 19:30 – 21:00','Cơ sở Lê Lợi','LV-fr-C2',18,TRUE),
('DE-B1-1',56,14,(CURRENT_DATE + 21) + (11 - EXTRACT(ISODOW FROM (CURRENT_DATE + 21))::int) % 7,(CURRENT_DATE + 21) + (11 - EXTRACT(ISODOW FROM (CURRENT_DATE + 21))::int) % 7 + 83,'Thứ 3, Thứ 5 · 08:00 – 09:30','Cơ sở Lê Lợi','LV-de-B1',18,TRUE),
('DE-B1-2',56,14,(CURRENT_DATE + 25) + (8 - EXTRACT(ISODOW FROM (CURRENT_DATE + 25))::int) % 7,(CURRENT_DATE + 25) + (8 - EXTRACT(ISODOW FROM (CURRENT_DATE + 25))::int) % 7 + 83,'Thứ 2, Thứ 4 · 18:00 – 19:30','Cơ sở Lê Lợi','LV-de-B1',18,TRUE),
('DE-B1-3',56,14,(CURRENT_DATE + 23) + (13 - EXTRACT(ISODOW FROM (CURRENT_DATE + 23))::int) % 7,(CURRENT_DATE + 23) + (13 - EXTRACT(ISODOW FROM (CURRENT_DATE + 23))::int) % 7 + 83,'Thứ 7 · 13:30 – 15:00','Cơ sở Lê Lợi','LV-de-B1',18,TRUE),
('DE-B2-1',57,14,(CURRENT_DATE + 21) + (11 - EXTRACT(ISODOW FROM (CURRENT_DATE + 21))::int) % 7,(CURRENT_DATE + 21) + (11 - EXTRACT(ISODOW FROM (CURRENT_DATE + 21))::int) % 7 + 83,'Thứ 3, Thứ 5 · 10:00 – 11:30','Cơ sở Lê Lợi','LV-de-B2',18,TRUE),
('DE-B2-2',57,14,(CURRENT_DATE + 25) + (8 - EXTRACT(ISODOW FROM (CURRENT_DATE + 25))::int) % 7,(CURRENT_DATE + 25) + (8 - EXTRACT(ISODOW FROM (CURRENT_DATE + 25))::int) % 7 + 83,'Thứ 2, Thứ 4 · 19:30 – 21:00','Cơ sở Lê Lợi','LV-de-B2',18,TRUE),
('DE-B2-3',57,14,(CURRENT_DATE + 23) + (13 - EXTRACT(ISODOW FROM (CURRENT_DATE + 23))::int) % 7,(CURRENT_DATE + 23) + (13 - EXTRACT(ISODOW FROM (CURRENT_DATE + 23))::int) % 7 + 83,'Thứ 7 · 15:30 – 17:00','Cơ sở Lê Lợi','LV-de-B2',18,TRUE),
('DE-C1-1',58,14,(CURRENT_DATE + 22) + (12 - EXTRACT(ISODOW FROM (CURRENT_DATE + 22))::int) % 7,(CURRENT_DATE + 22) + (12 - EXTRACT(ISODOW FROM (CURRENT_DATE + 22))::int) % 7 + 83,'Thứ 6 · 08:00 – 09:30','Cơ sở Lê Lợi','LV-de-C1',18,TRUE),
('DE-C1-2',58,14,(CURRENT_DATE + 22) + (12 - EXTRACT(ISODOW FROM (CURRENT_DATE + 22))::int) % 7,(CURRENT_DATE + 22) + (12 - EXTRACT(ISODOW FROM (CURRENT_DATE + 22))::int) % 7 + 83,'Thứ 6 · 18:00 – 19:30','Cơ sở Lê Lợi','LV-de-C1',18,TRUE),
('DE-C1-3',58,14,(CURRENT_DATE + 23) + (13 - EXTRACT(ISODOW FROM (CURRENT_DATE + 23))::int) % 7,(CURRENT_DATE + 23) + (13 - EXTRACT(ISODOW FROM (CURRENT_DATE + 23))::int) % 7 + 83,'Thứ 7 · 18:00 – 19:30','Cơ sở Lê Lợi','LV-de-C1',18,TRUE),
('DE-C2-1',59,14,(CURRENT_DATE + 22) + (12 - EXTRACT(ISODOW FROM (CURRENT_DATE + 22))::int) % 7,(CURRENT_DATE + 22) + (12 - EXTRACT(ISODOW FROM (CURRENT_DATE + 22))::int) % 7 + 83,'Thứ 6 · 10:00 – 11:30','Cơ sở Lê Lợi','LV-de-C2',18,TRUE),
('DE-C2-2',59,14,(CURRENT_DATE + 22) + (12 - EXTRACT(ISODOW FROM (CURRENT_DATE + 22))::int) % 7,(CURRENT_DATE + 22) + (12 - EXTRACT(ISODOW FROM (CURRENT_DATE + 22))::int) % 7 + 83,'Thứ 6 · 19:30 – 21:00','Cơ sở Lê Lợi','LV-de-C2',18,TRUE),
('DE-C2-3',59,14,(CURRENT_DATE + 23) + (13 - EXTRACT(ISODOW FROM (CURRENT_DATE + 23))::int) % 7,(CURRENT_DATE + 23) + (13 - EXTRACT(ISODOW FROM (CURRENT_DATE + 23))::int) % 7 + 83,'Thứ 7 · 19:30 – 21:00','Cơ sở Lê Lợi','LV-de-C2',18,TRUE),
('IT-B1-1',60,15,(CURRENT_DATE + 21) + (11 - EXTRACT(ISODOW FROM (CURRENT_DATE + 21))::int) % 7,(CURRENT_DATE + 21) + (11 - EXTRACT(ISODOW FROM (CURRENT_DATE + 21))::int) % 7 + 83,'Thứ 3, Thứ 5 · 08:00 – 09:30','Cơ sở Lê Lợi','LV-it-B1',18,TRUE),
('IT-B1-2',60,15,(CURRENT_DATE + 25) + (8 - EXTRACT(ISODOW FROM (CURRENT_DATE + 25))::int) % 7,(CURRENT_DATE + 25) + (8 - EXTRACT(ISODOW FROM (CURRENT_DATE + 25))::int) % 7 + 83,'Thứ 2, Thứ 4 · 18:00 – 19:30','Cơ sở Lê Lợi','LV-it-B1',18,TRUE),
('IT-B1-3',60,15,(CURRENT_DATE + 23) + (13 - EXTRACT(ISODOW FROM (CURRENT_DATE + 23))::int) % 7,(CURRENT_DATE + 23) + (13 - EXTRACT(ISODOW FROM (CURRENT_DATE + 23))::int) % 7 + 83,'Thứ 7 · 13:30 – 15:00','Cơ sở Lê Lợi','LV-it-B1',18,TRUE),
('IT-B2-1',61,15,(CURRENT_DATE + 21) + (11 - EXTRACT(ISODOW FROM (CURRENT_DATE + 21))::int) % 7,(CURRENT_DATE + 21) + (11 - EXTRACT(ISODOW FROM (CURRENT_DATE + 21))::int) % 7 + 83,'Thứ 3, Thứ 5 · 10:00 – 11:30','Cơ sở Lê Lợi','LV-it-B2',18,TRUE),
('IT-B2-2',61,15,(CURRENT_DATE + 25) + (8 - EXTRACT(ISODOW FROM (CURRENT_DATE + 25))::int) % 7,(CURRENT_DATE + 25) + (8 - EXTRACT(ISODOW FROM (CURRENT_DATE + 25))::int) % 7 + 83,'Thứ 2, Thứ 4 · 19:30 – 21:00','Cơ sở Lê Lợi','LV-it-B2',18,TRUE),
('IT-B2-3',61,15,(CURRENT_DATE + 23) + (13 - EXTRACT(ISODOW FROM (CURRENT_DATE + 23))::int) % 7,(CURRENT_DATE + 23) + (13 - EXTRACT(ISODOW FROM (CURRENT_DATE + 23))::int) % 7 + 83,'Thứ 7 · 15:30 – 17:00','Cơ sở Lê Lợi','LV-it-B2',18,TRUE),
('IT-C1-1',62,15,(CURRENT_DATE + 22) + (12 - EXTRACT(ISODOW FROM (CURRENT_DATE + 22))::int) % 7,(CURRENT_DATE + 22) + (12 - EXTRACT(ISODOW FROM (CURRENT_DATE + 22))::int) % 7 + 83,'Thứ 6 · 08:00 – 09:30','Cơ sở Lê Lợi','LV-it-C1',18,TRUE),
('IT-C1-2',62,15,(CURRENT_DATE + 22) + (12 - EXTRACT(ISODOW FROM (CURRENT_DATE + 22))::int) % 7,(CURRENT_DATE + 22) + (12 - EXTRACT(ISODOW FROM (CURRENT_DATE + 22))::int) % 7 + 83,'Thứ 6 · 18:00 – 19:30','Cơ sở Lê Lợi','LV-it-C1',18,TRUE),
('IT-C1-3',62,15,(CURRENT_DATE + 23) + (13 - EXTRACT(ISODOW FROM (CURRENT_DATE + 23))::int) % 7,(CURRENT_DATE + 23) + (13 - EXTRACT(ISODOW FROM (CURRENT_DATE + 23))::int) % 7 + 83,'Thứ 7 · 18:00 – 19:30','Cơ sở Lê Lợi','LV-it-C1',18,TRUE),
('IT-C2-1',63,15,(CURRENT_DATE + 22) + (12 - EXTRACT(ISODOW FROM (CURRENT_DATE + 22))::int) % 7,(CURRENT_DATE + 22) + (12 - EXTRACT(ISODOW FROM (CURRENT_DATE + 22))::int) % 7 + 83,'Thứ 6 · 10:00 – 11:30','Cơ sở Lê Lợi','LV-it-C2',18,TRUE),
('IT-C2-2',63,15,(CURRENT_DATE + 22) + (12 - EXTRACT(ISODOW FROM (CURRENT_DATE + 22))::int) % 7,(CURRENT_DATE + 22) + (12 - EXTRACT(ISODOW FROM (CURRENT_DATE + 22))::int) % 7 + 83,'Thứ 6 · 19:30 – 21:00','Cơ sở Lê Lợi','LV-it-C2',18,TRUE),
('IT-C2-3',63,15,(CURRENT_DATE + 23) + (13 - EXTRACT(ISODOW FROM (CURRENT_DATE + 23))::int) % 7,(CURRENT_DATE + 23) + (13 - EXTRACT(ISODOW FROM (CURRENT_DATE + 23))::int) % 7 + 83,'Thứ 7 · 19:30 – 21:00','Cơ sở Lê Lợi','LV-it-C2',18,TRUE),
('ES-B1-1',64,16,(CURRENT_DATE + 21) + (11 - EXTRACT(ISODOW FROM (CURRENT_DATE + 21))::int) % 7,(CURRENT_DATE + 21) + (11 - EXTRACT(ISODOW FROM (CURRENT_DATE + 21))::int) % 7 + 83,'Thứ 3, Thứ 5 · 08:00 – 09:30','Cơ sở Lê Lợi','LV-es-B1',18,TRUE),
('ES-B1-2',64,16,(CURRENT_DATE + 25) + (8 - EXTRACT(ISODOW FROM (CURRENT_DATE + 25))::int) % 7,(CURRENT_DATE + 25) + (8 - EXTRACT(ISODOW FROM (CURRENT_DATE + 25))::int) % 7 + 83,'Thứ 2, Thứ 4 · 18:00 – 19:30','Cơ sở Lê Lợi','LV-es-B1',18,TRUE),
('ES-B1-3',64,16,(CURRENT_DATE + 23) + (13 - EXTRACT(ISODOW FROM (CURRENT_DATE + 23))::int) % 7,(CURRENT_DATE + 23) + (13 - EXTRACT(ISODOW FROM (CURRENT_DATE + 23))::int) % 7 + 83,'Thứ 7 · 13:30 – 15:00','Cơ sở Lê Lợi','LV-es-B1',18,TRUE),
('ES-B2-1',65,16,(CURRENT_DATE + 21) + (11 - EXTRACT(ISODOW FROM (CURRENT_DATE + 21))::int) % 7,(CURRENT_DATE + 21) + (11 - EXTRACT(ISODOW FROM (CURRENT_DATE + 21))::int) % 7 + 83,'Thứ 3, Thứ 5 · 10:00 – 11:30','Cơ sở Lê Lợi','LV-es-B2',18,TRUE),
('ES-B2-2',65,16,(CURRENT_DATE + 25) + (8 - EXTRACT(ISODOW FROM (CURRENT_DATE + 25))::int) % 7,(CURRENT_DATE + 25) + (8 - EXTRACT(ISODOW FROM (CURRENT_DATE + 25))::int) % 7 + 83,'Thứ 2, Thứ 4 · 19:30 – 21:00','Cơ sở Lê Lợi','LV-es-B2',18,TRUE),
('ES-B2-3',65,16,(CURRENT_DATE + 23) + (13 - EXTRACT(ISODOW FROM (CURRENT_DATE + 23))::int) % 7,(CURRENT_DATE + 23) + (13 - EXTRACT(ISODOW FROM (CURRENT_DATE + 23))::int) % 7 + 83,'Thứ 7 · 15:30 – 17:00','Cơ sở Lê Lợi','LV-es-B2',18,TRUE),
('ES-C1-1',66,16,(CURRENT_DATE + 22) + (12 - EXTRACT(ISODOW FROM (CURRENT_DATE + 22))::int) % 7,(CURRENT_DATE + 22) + (12 - EXTRACT(ISODOW FROM (CURRENT_DATE + 22))::int) % 7 + 83,'Thứ 6 · 08:00 – 09:30','Cơ sở Lê Lợi','LV-es-C1',18,TRUE),
('ES-C1-2',66,16,(CURRENT_DATE + 22) + (12 - EXTRACT(ISODOW FROM (CURRENT_DATE + 22))::int) % 7,(CURRENT_DATE + 22) + (12 - EXTRACT(ISODOW FROM (CURRENT_DATE + 22))::int) % 7 + 83,'Thứ 6 · 18:00 – 19:30','Cơ sở Lê Lợi','LV-es-C1',18,TRUE),
('ES-C1-3',66,16,(CURRENT_DATE + 23) + (13 - EXTRACT(ISODOW FROM (CURRENT_DATE + 23))::int) % 7,(CURRENT_DATE + 23) + (13 - EXTRACT(ISODOW FROM (CURRENT_DATE + 23))::int) % 7 + 83,'Thứ 7 · 18:00 – 19:30','Cơ sở Lê Lợi','LV-es-C1',18,TRUE),
('ES-C2-1',67,16,(CURRENT_DATE + 22) + (12 - EXTRACT(ISODOW FROM (CURRENT_DATE + 22))::int) % 7,(CURRENT_DATE + 22) + (12 - EXTRACT(ISODOW FROM (CURRENT_DATE + 22))::int) % 7 + 83,'Thứ 6 · 10:00 – 11:30','Cơ sở Lê Lợi','LV-es-C2',18,TRUE),
('ES-C2-2',67,16,(CURRENT_DATE + 22) + (12 - EXTRACT(ISODOW FROM (CURRENT_DATE + 22))::int) % 7,(CURRENT_DATE + 22) + (12 - EXTRACT(ISODOW FROM (CURRENT_DATE + 22))::int) % 7 + 83,'Thứ 6 · 19:30 – 21:00','Cơ sở Lê Lợi','LV-es-C2',18,TRUE),
('ES-C2-3',67,16,(CURRENT_DATE + 23) + (13 - EXTRACT(ISODOW FROM (CURRENT_DATE + 23))::int) % 7,(CURRENT_DATE + 23) + (13 - EXTRACT(ISODOW FROM (CURRENT_DATE + 23))::int) % 7 + 83,'Thứ 7 · 19:30 – 21:00','Cơ sở Lê Lợi','LV-es-C2',18,TRUE),
('PT-B1-1',68,17,(CURRENT_DATE + 21) + (11 - EXTRACT(ISODOW FROM (CURRENT_DATE + 21))::int) % 7,(CURRENT_DATE + 21) + (11 - EXTRACT(ISODOW FROM (CURRENT_DATE + 21))::int) % 7 + 83,'Thứ 3, Thứ 5 · 08:00 – 09:30','Cơ sở Lê Lợi','LV-pt-B1',18,TRUE),
('PT-B1-2',68,17,(CURRENT_DATE + 25) + (8 - EXTRACT(ISODOW FROM (CURRENT_DATE + 25))::int) % 7,(CURRENT_DATE + 25) + (8 - EXTRACT(ISODOW FROM (CURRENT_DATE + 25))::int) % 7 + 83,'Thứ 2, Thứ 4 · 18:00 – 19:30','Cơ sở Lê Lợi','LV-pt-B1',18,TRUE),
('PT-B1-3',68,17,(CURRENT_DATE + 23) + (13 - EXTRACT(ISODOW FROM (CURRENT_DATE + 23))::int) % 7,(CURRENT_DATE + 23) + (13 - EXTRACT(ISODOW FROM (CURRENT_DATE + 23))::int) % 7 + 83,'Thứ 7 · 13:30 – 15:00','Cơ sở Lê Lợi','LV-pt-B1',18,TRUE),
('PT-B2-1',69,17,(CURRENT_DATE + 21) + (11 - EXTRACT(ISODOW FROM (CURRENT_DATE + 21))::int) % 7,(CURRENT_DATE + 21) + (11 - EXTRACT(ISODOW FROM (CURRENT_DATE + 21))::int) % 7 + 83,'Thứ 3, Thứ 5 · 10:00 – 11:30','Cơ sở Lê Lợi','LV-pt-B2',18,TRUE),
('PT-B2-2',69,17,(CURRENT_DATE + 25) + (8 - EXTRACT(ISODOW FROM (CURRENT_DATE + 25))::int) % 7,(CURRENT_DATE + 25) + (8 - EXTRACT(ISODOW FROM (CURRENT_DATE + 25))::int) % 7 + 83,'Thứ 2, Thứ 4 · 19:30 – 21:00','Cơ sở Lê Lợi','LV-pt-B2',18,TRUE),
('PT-B2-3',69,17,(CURRENT_DATE + 23) + (13 - EXTRACT(ISODOW FROM (CURRENT_DATE + 23))::int) % 7,(CURRENT_DATE + 23) + (13 - EXTRACT(ISODOW FROM (CURRENT_DATE + 23))::int) % 7 + 83,'Thứ 7 · 15:30 – 17:00','Cơ sở Lê Lợi','LV-pt-B2',18,TRUE),
('PT-C1-1',70,17,(CURRENT_DATE + 22) + (12 - EXTRACT(ISODOW FROM (CURRENT_DATE + 22))::int) % 7,(CURRENT_DATE + 22) + (12 - EXTRACT(ISODOW FROM (CURRENT_DATE + 22))::int) % 7 + 83,'Thứ 6 · 08:00 – 09:30','Cơ sở Lê Lợi','LV-pt-C1',18,TRUE),
('PT-C1-2',70,17,(CURRENT_DATE + 22) + (12 - EXTRACT(ISODOW FROM (CURRENT_DATE + 22))::int) % 7,(CURRENT_DATE + 22) + (12 - EXTRACT(ISODOW FROM (CURRENT_DATE + 22))::int) % 7 + 83,'Thứ 6 · 18:00 – 19:30','Cơ sở Lê Lợi','LV-pt-C1',18,TRUE),
('PT-C1-3',70,17,(CURRENT_DATE + 23) + (13 - EXTRACT(ISODOW FROM (CURRENT_DATE + 23))::int) % 7,(CURRENT_DATE + 23) + (13 - EXTRACT(ISODOW FROM (CURRENT_DATE + 23))::int) % 7 + 83,'Thứ 7 · 18:00 – 19:30','Cơ sở Lê Lợi','LV-pt-C1',18,TRUE),
('PT-C2-1',71,17,(CURRENT_DATE + 22) + (12 - EXTRACT(ISODOW FROM (CURRENT_DATE + 22))::int) % 7,(CURRENT_DATE + 22) + (12 - EXTRACT(ISODOW FROM (CURRENT_DATE + 22))::int) % 7 + 83,'Thứ 6 · 10:00 – 11:30','Cơ sở Lê Lợi','LV-pt-C2',18,TRUE),
('PT-C2-2',71,17,(CURRENT_DATE + 22) + (12 - EXTRACT(ISODOW FROM (CURRENT_DATE + 22))::int) % 7,(CURRENT_DATE + 22) + (12 - EXTRACT(ISODOW FROM (CURRENT_DATE + 22))::int) % 7 + 83,'Thứ 6 · 19:30 – 21:00','Cơ sở Lê Lợi','LV-pt-C2',18,TRUE),
('PT-C2-3',71,17,(CURRENT_DATE + 23) + (13 - EXTRACT(ISODOW FROM (CURRENT_DATE + 23))::int) % 7,(CURRENT_DATE + 23) + (13 - EXTRACT(ISODOW FROM (CURRENT_DATE + 23))::int) % 7 + 83,'Thứ 7 · 19:30 – 21:00','Cơ sở Lê Lợi','LV-pt-C2',18,TRUE),
('RU-B1-1',72,18,(CURRENT_DATE + 21) + (11 - EXTRACT(ISODOW FROM (CURRENT_DATE + 21))::int) % 7,(CURRENT_DATE + 21) + (11 - EXTRACT(ISODOW FROM (CURRENT_DATE + 21))::int) % 7 + 83,'Thứ 3, Thứ 5 · 08:00 – 09:30','Cơ sở Lê Lợi','LV-ru-B1',18,TRUE),
('RU-B1-2',72,18,(CURRENT_DATE + 25) + (8 - EXTRACT(ISODOW FROM (CURRENT_DATE + 25))::int) % 7,(CURRENT_DATE + 25) + (8 - EXTRACT(ISODOW FROM (CURRENT_DATE + 25))::int) % 7 + 83,'Thứ 2, Thứ 4 · 18:00 – 19:30','Cơ sở Lê Lợi','LV-ru-B1',18,TRUE),
('RU-B1-3',72,18,(CURRENT_DATE + 23) + (13 - EXTRACT(ISODOW FROM (CURRENT_DATE + 23))::int) % 7,(CURRENT_DATE + 23) + (13 - EXTRACT(ISODOW FROM (CURRENT_DATE + 23))::int) % 7 + 83,'Thứ 7 · 13:30 – 15:00','Cơ sở Lê Lợi','LV-ru-B1',18,TRUE),
('RU-B2-1',73,18,(CURRENT_DATE + 21) + (11 - EXTRACT(ISODOW FROM (CURRENT_DATE + 21))::int) % 7,(CURRENT_DATE + 21) + (11 - EXTRACT(ISODOW FROM (CURRENT_DATE + 21))::int) % 7 + 83,'Thứ 3, Thứ 5 · 10:00 – 11:30','Cơ sở Lê Lợi','LV-ru-B2',18,TRUE),
('RU-B2-2',73,18,(CURRENT_DATE + 25) + (8 - EXTRACT(ISODOW FROM (CURRENT_DATE + 25))::int) % 7,(CURRENT_DATE + 25) + (8 - EXTRACT(ISODOW FROM (CURRENT_DATE + 25))::int) % 7 + 83,'Thứ 2, Thứ 4 · 19:30 – 21:00','Cơ sở Lê Lợi','LV-ru-B2',18,TRUE),
('RU-B2-3',73,18,(CURRENT_DATE + 23) + (13 - EXTRACT(ISODOW FROM (CURRENT_DATE + 23))::int) % 7,(CURRENT_DATE + 23) + (13 - EXTRACT(ISODOW FROM (CURRENT_DATE + 23))::int) % 7 + 83,'Thứ 7 · 15:30 – 17:00','Cơ sở Lê Lợi','LV-ru-B2',18,TRUE),
('RU-C1-1',74,18,(CURRENT_DATE + 22) + (12 - EXTRACT(ISODOW FROM (CURRENT_DATE + 22))::int) % 7,(CURRENT_DATE + 22) + (12 - EXTRACT(ISODOW FROM (CURRENT_DATE + 22))::int) % 7 + 83,'Thứ 6 · 08:00 – 09:30','Cơ sở Lê Lợi','LV-ru-C1',18,TRUE),
('RU-C1-2',74,18,(CURRENT_DATE + 22) + (12 - EXTRACT(ISODOW FROM (CURRENT_DATE + 22))::int) % 7,(CURRENT_DATE + 22) + (12 - EXTRACT(ISODOW FROM (CURRENT_DATE + 22))::int) % 7 + 83,'Thứ 6 · 18:00 – 19:30','Cơ sở Lê Lợi','LV-ru-C1',18,TRUE),
('RU-C1-3',74,18,(CURRENT_DATE + 23) + (13 - EXTRACT(ISODOW FROM (CURRENT_DATE + 23))::int) % 7,(CURRENT_DATE + 23) + (13 - EXTRACT(ISODOW FROM (CURRENT_DATE + 23))::int) % 7 + 83,'Thứ 7 · 18:00 – 19:30','Cơ sở Lê Lợi','LV-ru-C1',18,TRUE),
('RU-C2-1',75,18,(CURRENT_DATE + 22) + (12 - EXTRACT(ISODOW FROM (CURRENT_DATE + 22))::int) % 7,(CURRENT_DATE + 22) + (12 - EXTRACT(ISODOW FROM (CURRENT_DATE + 22))::int) % 7 + 83,'Thứ 6 · 10:00 – 11:30','Cơ sở Lê Lợi','LV-ru-C2',18,TRUE),
('RU-C2-2',75,18,(CURRENT_DATE + 22) + (12 - EXTRACT(ISODOW FROM (CURRENT_DATE + 22))::int) % 7,(CURRENT_DATE + 22) + (12 - EXTRACT(ISODOW FROM (CURRENT_DATE + 22))::int) % 7 + 83,'Thứ 6 · 19:30 – 21:00','Cơ sở Lê Lợi','LV-ru-C2',18,TRUE),
('RU-C2-3',75,18,(CURRENT_DATE + 23) + (13 - EXTRACT(ISODOW FROM (CURRENT_DATE + 23))::int) % 7,(CURRENT_DATE + 23) + (13 - EXTRACT(ISODOW FROM (CURRENT_DATE + 23))::int) % 7 + 83,'Thứ 7 · 19:30 – 21:00','Cơ sở Lê Lợi','LV-ru-C2',18,TRUE),
('AR-B1-1',76,19,(CURRENT_DATE + 21) + (11 - EXTRACT(ISODOW FROM (CURRENT_DATE + 21))::int) % 7,(CURRENT_DATE + 21) + (11 - EXTRACT(ISODOW FROM (CURRENT_DATE + 21))::int) % 7 + 83,'Thứ 3, Thứ 5 · 08:00 – 09:30','Cơ sở Lê Lợi','LV-ar-B1',18,TRUE),
('AR-B1-2',76,19,(CURRENT_DATE + 25) + (8 - EXTRACT(ISODOW FROM (CURRENT_DATE + 25))::int) % 7,(CURRENT_DATE + 25) + (8 - EXTRACT(ISODOW FROM (CURRENT_DATE + 25))::int) % 7 + 83,'Thứ 2, Thứ 4 · 18:00 – 19:30','Cơ sở Lê Lợi','LV-ar-B1',18,TRUE),
('AR-B1-3',76,19,(CURRENT_DATE + 23) + (13 - EXTRACT(ISODOW FROM (CURRENT_DATE + 23))::int) % 7,(CURRENT_DATE + 23) + (13 - EXTRACT(ISODOW FROM (CURRENT_DATE + 23))::int) % 7 + 83,'Thứ 7 · 13:30 – 15:00','Cơ sở Lê Lợi','LV-ar-B1',18,TRUE),
('AR-B2-1',77,19,(CURRENT_DATE + 21) + (11 - EXTRACT(ISODOW FROM (CURRENT_DATE + 21))::int) % 7,(CURRENT_DATE + 21) + (11 - EXTRACT(ISODOW FROM (CURRENT_DATE + 21))::int) % 7 + 83,'Thứ 3, Thứ 5 · 10:00 – 11:30','Cơ sở Lê Lợi','LV-ar-B2',18,TRUE),
('AR-B2-2',77,19,(CURRENT_DATE + 25) + (8 - EXTRACT(ISODOW FROM (CURRENT_DATE + 25))::int) % 7,(CURRENT_DATE + 25) + (8 - EXTRACT(ISODOW FROM (CURRENT_DATE + 25))::int) % 7 + 83,'Thứ 2, Thứ 4 · 19:30 – 21:00','Cơ sở Lê Lợi','LV-ar-B2',18,TRUE),
('AR-B2-3',77,19,(CURRENT_DATE + 23) + (13 - EXTRACT(ISODOW FROM (CURRENT_DATE + 23))::int) % 7,(CURRENT_DATE + 23) + (13 - EXTRACT(ISODOW FROM (CURRENT_DATE + 23))::int) % 7 + 83,'Thứ 7 · 15:30 – 17:00','Cơ sở Lê Lợi','LV-ar-B2',18,TRUE),
('AR-C1-1',78,19,(CURRENT_DATE + 22) + (12 - EXTRACT(ISODOW FROM (CURRENT_DATE + 22))::int) % 7,(CURRENT_DATE + 22) + (12 - EXTRACT(ISODOW FROM (CURRENT_DATE + 22))::int) % 7 + 83,'Thứ 6 · 08:00 – 09:30','Cơ sở Lê Lợi','LV-ar-C1',18,TRUE),
('AR-C1-2',78,19,(CURRENT_DATE + 22) + (12 - EXTRACT(ISODOW FROM (CURRENT_DATE + 22))::int) % 7,(CURRENT_DATE + 22) + (12 - EXTRACT(ISODOW FROM (CURRENT_DATE + 22))::int) % 7 + 83,'Thứ 6 · 18:00 – 19:30','Cơ sở Lê Lợi','LV-ar-C1',18,TRUE),
('AR-C1-3',78,19,(CURRENT_DATE + 23) + (13 - EXTRACT(ISODOW FROM (CURRENT_DATE + 23))::int) % 7,(CURRENT_DATE + 23) + (13 - EXTRACT(ISODOW FROM (CURRENT_DATE + 23))::int) % 7 + 83,'Thứ 7 · 18:00 – 19:30','Cơ sở Lê Lợi','LV-ar-C1',18,TRUE),
('AR-C2-1',79,19,(CURRENT_DATE + 22) + (12 - EXTRACT(ISODOW FROM (CURRENT_DATE + 22))::int) % 7,(CURRENT_DATE + 22) + (12 - EXTRACT(ISODOW FROM (CURRENT_DATE + 22))::int) % 7 + 83,'Thứ 6 · 10:00 – 11:30','Cơ sở Lê Lợi','LV-ar-C2',18,TRUE),
('AR-C2-2',79,19,(CURRENT_DATE + 22) + (12 - EXTRACT(ISODOW FROM (CURRENT_DATE + 22))::int) % 7,(CURRENT_DATE + 22) + (12 - EXTRACT(ISODOW FROM (CURRENT_DATE + 22))::int) % 7 + 83,'Thứ 6 · 19:30 – 21:00','Cơ sở Lê Lợi','LV-ar-C2',18,TRUE),
('AR-C2-3',79,19,(CURRENT_DATE + 23) + (13 - EXTRACT(ISODOW FROM (CURRENT_DATE + 23))::int) % 7,(CURRENT_DATE + 23) + (13 - EXTRACT(ISODOW FROM (CURRENT_DATE + 23))::int) % 7 + 83,'Thứ 7 · 19:30 – 21:00','Cơ sở Lê Lợi','LV-ar-C2',18,TRUE),
('HI-B1-1',80,20,(CURRENT_DATE + 21) + (11 - EXTRACT(ISODOW FROM (CURRENT_DATE + 21))::int) % 7,(CURRENT_DATE + 21) + (11 - EXTRACT(ISODOW FROM (CURRENT_DATE + 21))::int) % 7 + 83,'Thứ 3, Thứ 5 · 08:00 – 09:30','Cơ sở Lê Lợi','LV-hi-B1',18,TRUE),
('HI-B1-2',80,20,(CURRENT_DATE + 25) + (8 - EXTRACT(ISODOW FROM (CURRENT_DATE + 25))::int) % 7,(CURRENT_DATE + 25) + (8 - EXTRACT(ISODOW FROM (CURRENT_DATE + 25))::int) % 7 + 83,'Thứ 2, Thứ 4 · 18:00 – 19:30','Cơ sở Lê Lợi','LV-hi-B1',18,TRUE),
('HI-B1-3',80,20,(CURRENT_DATE + 23) + (13 - EXTRACT(ISODOW FROM (CURRENT_DATE + 23))::int) % 7,(CURRENT_DATE + 23) + (13 - EXTRACT(ISODOW FROM (CURRENT_DATE + 23))::int) % 7 + 83,'Thứ 7 · 13:30 – 15:00','Cơ sở Lê Lợi','LV-hi-B1',18,TRUE),
('HI-B2-1',81,20,(CURRENT_DATE + 21) + (11 - EXTRACT(ISODOW FROM (CURRENT_DATE + 21))::int) % 7,(CURRENT_DATE + 21) + (11 - EXTRACT(ISODOW FROM (CURRENT_DATE + 21))::int) % 7 + 83,'Thứ 3, Thứ 5 · 10:00 – 11:30','Cơ sở Lê Lợi','LV-hi-B2',18,TRUE),
('HI-B2-2',81,20,(CURRENT_DATE + 25) + (8 - EXTRACT(ISODOW FROM (CURRENT_DATE + 25))::int) % 7,(CURRENT_DATE + 25) + (8 - EXTRACT(ISODOW FROM (CURRENT_DATE + 25))::int) % 7 + 83,'Thứ 2, Thứ 4 · 19:30 – 21:00','Cơ sở Lê Lợi','LV-hi-B2',18,TRUE),
('HI-B2-3',81,20,(CURRENT_DATE + 23) + (13 - EXTRACT(ISODOW FROM (CURRENT_DATE + 23))::int) % 7,(CURRENT_DATE + 23) + (13 - EXTRACT(ISODOW FROM (CURRENT_DATE + 23))::int) % 7 + 83,'Thứ 7 · 15:30 – 17:00','Cơ sở Lê Lợi','LV-hi-B2',18,TRUE),
('HI-C1-1',82,20,(CURRENT_DATE + 22) + (12 - EXTRACT(ISODOW FROM (CURRENT_DATE + 22))::int) % 7,(CURRENT_DATE + 22) + (12 - EXTRACT(ISODOW FROM (CURRENT_DATE + 22))::int) % 7 + 83,'Thứ 6 · 08:00 – 09:30','Cơ sở Lê Lợi','LV-hi-C1',18,TRUE),
('HI-C1-2',82,20,(CURRENT_DATE + 22) + (12 - EXTRACT(ISODOW FROM (CURRENT_DATE + 22))::int) % 7,(CURRENT_DATE + 22) + (12 - EXTRACT(ISODOW FROM (CURRENT_DATE + 22))::int) % 7 + 83,'Thứ 6 · 18:00 – 19:30','Cơ sở Lê Lợi','LV-hi-C1',18,TRUE),
('HI-C1-3',82,20,(CURRENT_DATE + 23) + (13 - EXTRACT(ISODOW FROM (CURRENT_DATE + 23))::int) % 7,(CURRENT_DATE + 23) + (13 - EXTRACT(ISODOW FROM (CURRENT_DATE + 23))::int) % 7 + 83,'Thứ 7 · 18:00 – 19:30','Cơ sở Lê Lợi','LV-hi-C1',18,TRUE),
('HI-C2-1',83,20,(CURRENT_DATE + 22) + (12 - EXTRACT(ISODOW FROM (CURRENT_DATE + 22))::int) % 7,(CURRENT_DATE + 22) + (12 - EXTRACT(ISODOW FROM (CURRENT_DATE + 22))::int) % 7 + 83,'Thứ 6 · 10:00 – 11:30','Cơ sở Lê Lợi','LV-hi-C2',18,TRUE),
('HI-C2-2',83,20,(CURRENT_DATE + 22) + (12 - EXTRACT(ISODOW FROM (CURRENT_DATE + 22))::int) % 7,(CURRENT_DATE + 22) + (12 - EXTRACT(ISODOW FROM (CURRENT_DATE + 22))::int) % 7 + 83,'Thứ 6 · 19:30 – 21:00','Cơ sở Lê Lợi','LV-hi-C2',18,TRUE),
('HI-C2-3',83,20,(CURRENT_DATE + 23) + (13 - EXTRACT(ISODOW FROM (CURRENT_DATE + 23))::int) % 7,(CURRENT_DATE + 23) + (13 - EXTRACT(ISODOW FROM (CURRENT_DATE + 23))::int) % 7 + 83,'Thứ 7 · 19:30 – 21:00','Cơ sở Lê Lợi','LV-hi-C2',18,TRUE),
('TH-B1-1',84,21,(CURRENT_DATE + 21) + (11 - EXTRACT(ISODOW FROM (CURRENT_DATE + 21))::int) % 7,(CURRENT_DATE + 21) + (11 - EXTRACT(ISODOW FROM (CURRENT_DATE + 21))::int) % 7 + 83,'Thứ 3, Thứ 5 · 08:00 – 09:30','Cơ sở Lê Lợi','LV-th-B1',18,TRUE),
('TH-B1-2',84,21,(CURRENT_DATE + 25) + (8 - EXTRACT(ISODOW FROM (CURRENT_DATE + 25))::int) % 7,(CURRENT_DATE + 25) + (8 - EXTRACT(ISODOW FROM (CURRENT_DATE + 25))::int) % 7 + 83,'Thứ 2, Thứ 4 · 18:00 – 19:30','Cơ sở Lê Lợi','LV-th-B1',18,TRUE),
('TH-B1-3',84,21,(CURRENT_DATE + 23) + (13 - EXTRACT(ISODOW FROM (CURRENT_DATE + 23))::int) % 7,(CURRENT_DATE + 23) + (13 - EXTRACT(ISODOW FROM (CURRENT_DATE + 23))::int) % 7 + 83,'Thứ 7 · 13:30 – 15:00','Cơ sở Lê Lợi','LV-th-B1',18,TRUE),
('TH-B2-1',85,21,(CURRENT_DATE + 21) + (11 - EXTRACT(ISODOW FROM (CURRENT_DATE + 21))::int) % 7,(CURRENT_DATE + 21) + (11 - EXTRACT(ISODOW FROM (CURRENT_DATE + 21))::int) % 7 + 83,'Thứ 3, Thứ 5 · 10:00 – 11:30','Cơ sở Lê Lợi','LV-th-B2',18,TRUE),
('TH-B2-2',85,21,(CURRENT_DATE + 25) + (8 - EXTRACT(ISODOW FROM (CURRENT_DATE + 25))::int) % 7,(CURRENT_DATE + 25) + (8 - EXTRACT(ISODOW FROM (CURRENT_DATE + 25))::int) % 7 + 83,'Thứ 2, Thứ 4 · 19:30 – 21:00','Cơ sở Lê Lợi','LV-th-B2',18,TRUE),
('TH-B2-3',85,21,(CURRENT_DATE + 23) + (13 - EXTRACT(ISODOW FROM (CURRENT_DATE + 23))::int) % 7,(CURRENT_DATE + 23) + (13 - EXTRACT(ISODOW FROM (CURRENT_DATE + 23))::int) % 7 + 83,'Thứ 7 · 15:30 – 17:00','Cơ sở Lê Lợi','LV-th-B2',18,TRUE),
('TH-C1-1',86,21,(CURRENT_DATE + 22) + (12 - EXTRACT(ISODOW FROM (CURRENT_DATE + 22))::int) % 7,(CURRENT_DATE + 22) + (12 - EXTRACT(ISODOW FROM (CURRENT_DATE + 22))::int) % 7 + 83,'Thứ 6 · 08:00 – 09:30','Cơ sở Lê Lợi','LV-th-C1',18,TRUE),
('TH-C1-2',86,21,(CURRENT_DATE + 22) + (12 - EXTRACT(ISODOW FROM (CURRENT_DATE + 22))::int) % 7,(CURRENT_DATE + 22) + (12 - EXTRACT(ISODOW FROM (CURRENT_DATE + 22))::int) % 7 + 83,'Thứ 6 · 18:00 – 19:30','Cơ sở Lê Lợi','LV-th-C1',18,TRUE),
('TH-C1-3',86,21,(CURRENT_DATE + 23) + (13 - EXTRACT(ISODOW FROM (CURRENT_DATE + 23))::int) % 7,(CURRENT_DATE + 23) + (13 - EXTRACT(ISODOW FROM (CURRENT_DATE + 23))::int) % 7 + 83,'Thứ 7 · 18:00 – 19:30','Cơ sở Lê Lợi','LV-th-C1',18,TRUE),
('TH-C2-1',87,21,(CURRENT_DATE + 22) + (12 - EXTRACT(ISODOW FROM (CURRENT_DATE + 22))::int) % 7,(CURRENT_DATE + 22) + (12 - EXTRACT(ISODOW FROM (CURRENT_DATE + 22))::int) % 7 + 83,'Thứ 6 · 10:00 – 11:30','Cơ sở Lê Lợi','LV-th-C2',18,TRUE),
('TH-C2-2',87,21,(CURRENT_DATE + 22) + (12 - EXTRACT(ISODOW FROM (CURRENT_DATE + 22))::int) % 7,(CURRENT_DATE + 22) + (12 - EXTRACT(ISODOW FROM (CURRENT_DATE + 22))::int) % 7 + 83,'Thứ 6 · 19:30 – 21:00','Cơ sở Lê Lợi','LV-th-C2',18,TRUE),
('TH-C2-3',87,21,(CURRENT_DATE + 23) + (13 - EXTRACT(ISODOW FROM (CURRENT_DATE + 23))::int) % 7,(CURRENT_DATE + 23) + (13 - EXTRACT(ISODOW FROM (CURRENT_DATE + 23))::int) % 7 + 83,'Thứ 7 · 19:30 – 21:00','Cơ sở Lê Lợi','LV-th-C2',18,TRUE),
('ID-B1-1',88,22,(CURRENT_DATE + 21) + (11 - EXTRACT(ISODOW FROM (CURRENT_DATE + 21))::int) % 7,(CURRENT_DATE + 21) + (11 - EXTRACT(ISODOW FROM (CURRENT_DATE + 21))::int) % 7 + 83,'Thứ 3, Thứ 5 · 08:00 – 09:30','Cơ sở Lê Lợi','LV-id-B1',18,TRUE),
('ID-B1-2',88,22,(CURRENT_DATE + 25) + (8 - EXTRACT(ISODOW FROM (CURRENT_DATE + 25))::int) % 7,(CURRENT_DATE + 25) + (8 - EXTRACT(ISODOW FROM (CURRENT_DATE + 25))::int) % 7 + 83,'Thứ 2, Thứ 4 · 18:00 – 19:30','Cơ sở Lê Lợi','LV-id-B1',18,TRUE),
('ID-B1-3',88,22,(CURRENT_DATE + 23) + (13 - EXTRACT(ISODOW FROM (CURRENT_DATE + 23))::int) % 7,(CURRENT_DATE + 23) + (13 - EXTRACT(ISODOW FROM (CURRENT_DATE + 23))::int) % 7 + 83,'Thứ 7 · 13:30 – 15:00','Cơ sở Lê Lợi','LV-id-B1',18,TRUE),
('ID-B2-1',89,22,(CURRENT_DATE + 21) + (11 - EXTRACT(ISODOW FROM (CURRENT_DATE + 21))::int) % 7,(CURRENT_DATE + 21) + (11 - EXTRACT(ISODOW FROM (CURRENT_DATE + 21))::int) % 7 + 83,'Thứ 3, Thứ 5 · 10:00 – 11:30','Cơ sở Lê Lợi','LV-id-B2',18,TRUE),
('ID-B2-2',89,22,(CURRENT_DATE + 25) + (8 - EXTRACT(ISODOW FROM (CURRENT_DATE + 25))::int) % 7,(CURRENT_DATE + 25) + (8 - EXTRACT(ISODOW FROM (CURRENT_DATE + 25))::int) % 7 + 83,'Thứ 2, Thứ 4 · 19:30 – 21:00','Cơ sở Lê Lợi','LV-id-B2',18,TRUE),
('ID-B2-3',89,22,(CURRENT_DATE + 23) + (13 - EXTRACT(ISODOW FROM (CURRENT_DATE + 23))::int) % 7,(CURRENT_DATE + 23) + (13 - EXTRACT(ISODOW FROM (CURRENT_DATE + 23))::int) % 7 + 83,'Thứ 7 · 15:30 – 17:00','Cơ sở Lê Lợi','LV-id-B2',18,TRUE),
('ID-C1-1',90,22,(CURRENT_DATE + 22) + (12 - EXTRACT(ISODOW FROM (CURRENT_DATE + 22))::int) % 7,(CURRENT_DATE + 22) + (12 - EXTRACT(ISODOW FROM (CURRENT_DATE + 22))::int) % 7 + 83,'Thứ 6 · 08:00 – 09:30','Cơ sở Lê Lợi','LV-id-C1',18,TRUE),
('ID-C1-2',90,22,(CURRENT_DATE + 22) + (12 - EXTRACT(ISODOW FROM (CURRENT_DATE + 22))::int) % 7,(CURRENT_DATE + 22) + (12 - EXTRACT(ISODOW FROM (CURRENT_DATE + 22))::int) % 7 + 83,'Thứ 6 · 18:00 – 19:30','Cơ sở Lê Lợi','LV-id-C1',18,TRUE),
('ID-C1-3',90,22,(CURRENT_DATE + 23) + (13 - EXTRACT(ISODOW FROM (CURRENT_DATE + 23))::int) % 7,(CURRENT_DATE + 23) + (13 - EXTRACT(ISODOW FROM (CURRENT_DATE + 23))::int) % 7 + 83,'Thứ 7 · 18:00 – 19:30','Cơ sở Lê Lợi','LV-id-C1',18,TRUE),
('ID-C2-1',91,22,(CURRENT_DATE + 22) + (12 - EXTRACT(ISODOW FROM (CURRENT_DATE + 22))::int) % 7,(CURRENT_DATE + 22) + (12 - EXTRACT(ISODOW FROM (CURRENT_DATE + 22))::int) % 7 + 83,'Thứ 6 · 10:00 – 11:30','Cơ sở Lê Lợi','LV-id-C2',18,TRUE),
('ID-C2-2',91,22,(CURRENT_DATE + 22) + (12 - EXTRACT(ISODOW FROM (CURRENT_DATE + 22))::int) % 7,(CURRENT_DATE + 22) + (12 - EXTRACT(ISODOW FROM (CURRENT_DATE + 22))::int) % 7 + 83,'Thứ 6 · 19:30 – 21:00','Cơ sở Lê Lợi','LV-id-C2',18,TRUE),
('ID-C2-3',91,22,(CURRENT_DATE + 23) + (13 - EXTRACT(ISODOW FROM (CURRENT_DATE + 23))::int) % 7,(CURRENT_DATE + 23) + (13 - EXTRACT(ISODOW FROM (CURRENT_DATE + 23))::int) % 7 + 83,'Thứ 7 · 19:30 – 21:00','Cơ sở Lê Lợi','LV-id-C2',18,TRUE),
('VI-B1-1',92,23,(CURRENT_DATE + 21) + (11 - EXTRACT(ISODOW FROM (CURRENT_DATE + 21))::int) % 7,(CURRENT_DATE + 21) + (11 - EXTRACT(ISODOW FROM (CURRENT_DATE + 21))::int) % 7 + 83,'Thứ 3, Thứ 5 · 08:00 – 09:30','Cơ sở Lê Lợi','LV-vi-B1',18,TRUE),
('VI-B1-2',92,23,(CURRENT_DATE + 25) + (8 - EXTRACT(ISODOW FROM (CURRENT_DATE + 25))::int) % 7,(CURRENT_DATE + 25) + (8 - EXTRACT(ISODOW FROM (CURRENT_DATE + 25))::int) % 7 + 83,'Thứ 2, Thứ 4 · 18:00 – 19:30','Cơ sở Lê Lợi','LV-vi-B1',18,TRUE),
('VI-B1-3',92,23,(CURRENT_DATE + 23) + (13 - EXTRACT(ISODOW FROM (CURRENT_DATE + 23))::int) % 7,(CURRENT_DATE + 23) + (13 - EXTRACT(ISODOW FROM (CURRENT_DATE + 23))::int) % 7 + 83,'Thứ 7 · 13:30 – 15:00','Cơ sở Lê Lợi','LV-vi-B1',18,TRUE),
('VI-B2-1',93,23,(CURRENT_DATE + 21) + (11 - EXTRACT(ISODOW FROM (CURRENT_DATE + 21))::int) % 7,(CURRENT_DATE + 21) + (11 - EXTRACT(ISODOW FROM (CURRENT_DATE + 21))::int) % 7 + 83,'Thứ 3, Thứ 5 · 10:00 – 11:30','Cơ sở Lê Lợi','LV-vi-B2',18,TRUE),
('VI-B2-2',93,23,(CURRENT_DATE + 25) + (8 - EXTRACT(ISODOW FROM (CURRENT_DATE + 25))::int) % 7,(CURRENT_DATE + 25) + (8 - EXTRACT(ISODOW FROM (CURRENT_DATE + 25))::int) % 7 + 83,'Thứ 2, Thứ 4 · 19:30 – 21:00','Cơ sở Lê Lợi','LV-vi-B2',18,TRUE),
('VI-B2-3',93,23,(CURRENT_DATE + 23) + (13 - EXTRACT(ISODOW FROM (CURRENT_DATE + 23))::int) % 7,(CURRENT_DATE + 23) + (13 - EXTRACT(ISODOW FROM (CURRENT_DATE + 23))::int) % 7 + 83,'Thứ 7 · 15:30 – 17:00','Cơ sở Lê Lợi','LV-vi-B2',18,TRUE),
('VI-C1-1',94,23,(CURRENT_DATE + 22) + (12 - EXTRACT(ISODOW FROM (CURRENT_DATE + 22))::int) % 7,(CURRENT_DATE + 22) + (12 - EXTRACT(ISODOW FROM (CURRENT_DATE + 22))::int) % 7 + 83,'Thứ 6 · 08:00 – 09:30','Cơ sở Lê Lợi','LV-vi-C1',18,TRUE),
('VI-C1-2',94,23,(CURRENT_DATE + 22) + (12 - EXTRACT(ISODOW FROM (CURRENT_DATE + 22))::int) % 7,(CURRENT_DATE + 22) + (12 - EXTRACT(ISODOW FROM (CURRENT_DATE + 22))::int) % 7 + 83,'Thứ 6 · 18:00 – 19:30','Cơ sở Lê Lợi','LV-vi-C1',18,TRUE),
('VI-C1-3',94,23,(CURRENT_DATE + 23) + (13 - EXTRACT(ISODOW FROM (CURRENT_DATE + 23))::int) % 7,(CURRENT_DATE + 23) + (13 - EXTRACT(ISODOW FROM (CURRENT_DATE + 23))::int) % 7 + 83,'Thứ 7 · 18:00 – 19:30','Cơ sở Lê Lợi','LV-vi-C1',18,TRUE),
('VI-C2-1',95,23,(CURRENT_DATE + 22) + (12 - EXTRACT(ISODOW FROM (CURRENT_DATE + 22))::int) % 7,(CURRENT_DATE + 22) + (12 - EXTRACT(ISODOW FROM (CURRENT_DATE + 22))::int) % 7 + 83,'Thứ 6 · 10:00 – 11:30','Cơ sở Lê Lợi','LV-vi-C2',18,TRUE),
('VI-C2-2',95,23,(CURRENT_DATE + 22) + (12 - EXTRACT(ISODOW FROM (CURRENT_DATE + 22))::int) % 7,(CURRENT_DATE + 22) + (12 - EXTRACT(ISODOW FROM (CURRENT_DATE + 22))::int) % 7 + 83,'Thứ 6 · 19:30 – 21:00','Cơ sở Lê Lợi','LV-vi-C2',18,TRUE),
('VI-C2-3',95,23,(CURRENT_DATE + 23) + (13 - EXTRACT(ISODOW FROM (CURRENT_DATE + 23))::int) % 7,(CURRENT_DATE + 23) + (13 - EXTRACT(ISODOW FROM (CURRENT_DATE + 23))::int) % 7 + 83,'Thứ 7 · 19:30 – 21:00','Cơ sở Lê Lợi','LV-vi-C2',18,TRUE),
('TR-B1-1',96,24,(CURRENT_DATE + 21) + (11 - EXTRACT(ISODOW FROM (CURRENT_DATE + 21))::int) % 7,(CURRENT_DATE + 21) + (11 - EXTRACT(ISODOW FROM (CURRENT_DATE + 21))::int) % 7 + 83,'Thứ 3, Thứ 5 · 08:00 – 09:30','Cơ sở Lê Lợi','LV-tr-B1',18,TRUE),
('TR-B1-2',96,24,(CURRENT_DATE + 25) + (8 - EXTRACT(ISODOW FROM (CURRENT_DATE + 25))::int) % 7,(CURRENT_DATE + 25) + (8 - EXTRACT(ISODOW FROM (CURRENT_DATE + 25))::int) % 7 + 83,'Thứ 2, Thứ 4 · 18:00 – 19:30','Cơ sở Lê Lợi','LV-tr-B1',18,TRUE),
('TR-B1-3',96,24,(CURRENT_DATE + 23) + (13 - EXTRACT(ISODOW FROM (CURRENT_DATE + 23))::int) % 7,(CURRENT_DATE + 23) + (13 - EXTRACT(ISODOW FROM (CURRENT_DATE + 23))::int) % 7 + 83,'Thứ 7 · 13:30 – 15:00','Cơ sở Lê Lợi','LV-tr-B1',18,TRUE),
('TR-B2-1',97,24,(CURRENT_DATE + 21) + (11 - EXTRACT(ISODOW FROM (CURRENT_DATE + 21))::int) % 7,(CURRENT_DATE + 21) + (11 - EXTRACT(ISODOW FROM (CURRENT_DATE + 21))::int) % 7 + 83,'Thứ 3, Thứ 5 · 10:00 – 11:30','Cơ sở Lê Lợi','LV-tr-B2',18,TRUE),
('TR-B2-2',97,24,(CURRENT_DATE + 25) + (8 - EXTRACT(ISODOW FROM (CURRENT_DATE + 25))::int) % 7,(CURRENT_DATE + 25) + (8 - EXTRACT(ISODOW FROM (CURRENT_DATE + 25))::int) % 7 + 83,'Thứ 2, Thứ 4 · 19:30 – 21:00','Cơ sở Lê Lợi','LV-tr-B2',18,TRUE),
('TR-B2-3',97,24,(CURRENT_DATE + 23) + (13 - EXTRACT(ISODOW FROM (CURRENT_DATE + 23))::int) % 7,(CURRENT_DATE + 23) + (13 - EXTRACT(ISODOW FROM (CURRENT_DATE + 23))::int) % 7 + 83,'Thứ 7 · 15:30 – 17:00','Cơ sở Lê Lợi','LV-tr-B2',18,TRUE),
('TR-C1-1',98,24,(CURRENT_DATE + 22) + (12 - EXTRACT(ISODOW FROM (CURRENT_DATE + 22))::int) % 7,(CURRENT_DATE + 22) + (12 - EXTRACT(ISODOW FROM (CURRENT_DATE + 22))::int) % 7 + 83,'Thứ 6 · 08:00 – 09:30','Cơ sở Lê Lợi','LV-tr-C1',18,TRUE),
('TR-C1-2',98,24,(CURRENT_DATE + 22) + (12 - EXTRACT(ISODOW FROM (CURRENT_DATE + 22))::int) % 7,(CURRENT_DATE + 22) + (12 - EXTRACT(ISODOW FROM (CURRENT_DATE + 22))::int) % 7 + 83,'Thứ 6 · 18:00 – 19:30','Cơ sở Lê Lợi','LV-tr-C1',18,TRUE),
('TR-C1-3',98,24,(CURRENT_DATE + 23) + (13 - EXTRACT(ISODOW FROM (CURRENT_DATE + 23))::int) % 7,(CURRENT_DATE + 23) + (13 - EXTRACT(ISODOW FROM (CURRENT_DATE + 23))::int) % 7 + 83,'Thứ 7 · 18:00 – 19:30','Cơ sở Lê Lợi','LV-tr-C1',18,TRUE),
('TR-C2-1',99,24,(CURRENT_DATE + 22) + (12 - EXTRACT(ISODOW FROM (CURRENT_DATE + 22))::int) % 7,(CURRENT_DATE + 22) + (12 - EXTRACT(ISODOW FROM (CURRENT_DATE + 22))::int) % 7 + 83,'Thứ 6 · 10:00 – 11:30','Cơ sở Lê Lợi','LV-tr-C2',18,TRUE),
('TR-C2-2',99,24,(CURRENT_DATE + 22) + (12 - EXTRACT(ISODOW FROM (CURRENT_DATE + 22))::int) % 7,(CURRENT_DATE + 22) + (12 - EXTRACT(ISODOW FROM (CURRENT_DATE + 22))::int) % 7 + 83,'Thứ 6 · 19:30 – 21:00','Cơ sở Lê Lợi','LV-tr-C2',18,TRUE),
('TR-C2-3',99,24,(CURRENT_DATE + 23) + (13 - EXTRACT(ISODOW FROM (CURRENT_DATE + 23))::int) % 7,(CURRENT_DATE + 23) + (13 - EXTRACT(ISODOW FROM (CURRENT_DATE + 23))::int) % 7 + 83,'Thứ 7 · 19:30 – 21:00','Cơ sở Lê Lợi','LV-tr-C2',18,TRUE),
('THU-1K-SANG',100,5,(CURRENT_DATE + 4) + (8 - EXTRACT(ISODOW FROM (CURRENT_DATE + 4))::int) % 7,(CURRENT_DATE + 4) + (8 - EXTRACT(ISODOW FROM (CURRENT_DATE + 4))::int) % 7 + 0,'Thứ 2 · 09:00 – 10:00','Cơ sở Lê Lợi','P.201',12,TRUE),
('THU-1K-TOI',100,8,(CURRENT_DATE + 6) + (10 - EXTRACT(ISODOW FROM (CURRENT_DATE + 6))::int) % 7,(CURRENT_DATE + 6) + (10 - EXTRACT(ISODOW FROM (CURRENT_DATE + 6))::int) % 7 + 0,'Thứ 4 · 18:30 – 19:30','Cơ sở Lê Lợi','P.201',12,TRUE),
('THU-1K-CUOITUAN',100,9,(CURRENT_DATE + 9) + (13 - EXTRACT(ISODOW FROM (CURRENT_DATE + 9))::int) % 7,(CURRENT_DATE + 9) + (13 - EXTRACT(ISODOW FROM (CURRENT_DATE + 9))::int) % 7 + 0,'Thứ 7 · 15:00 – 16:00','Cơ sở Lê Lợi','P.201',12,TRUE);

INSERT INTO vinh_mvc."tb_Blog" ("Id", "Title", "Image", "Summary", "Content", "Category", "AuthorId", "CreatedAt", "IsActive") VALUES
(1,'Bắt đầu hành trình IELTS: từ đâu và như thế nào?','/images/ielts.jpg','Một lộ trình rõ ràng sẽ giúp việc học nhẹ nhàng hơn. Cùng tìm điểm khởi đầu phù hợp với bạn.','Bước đầu tiên không phải là làm thật nhiều đề, mà là hiểu trình độ hiện tại của mình. Hãy dành thời gian kiểm tra từ vựng, ngữ pháp và khả năng đọc hiểu.

Tiếp theo, đặt một mục tiêu nhỏ cho từng tuần: học 20 từ mới theo chủ đề, nghe một đoạn hội thoại ngắn hoặc viết một đoạn văn 100 từ. Việc học đều đặn quan trọng hơn những buổi học kéo dài nhưng thiếu tập trung.

Cuối cùng, hãy tìm người phản hồi cho bài viết và phần nói của bạn. Giáo viên có thể giúp bạn nhận ra lỗi lặp lại và xây dựng cách sửa phù hợp.','Góc học tập',1,CURRENT_DATE + (-4),TRUE),
(2,'5 cách để con yêu tiếng Anh mỗi ngày','/images/kids.jpg','Những hoạt động nhỏ tại nhà để ba mẹ đồng hành cùng con, bắt đầu bằng niềm vui.','Đọc một cuốn truyện tranh ngắn, hát một bài hát hoặc cùng chơi trò đoán đồ vật đều là những cách đưa tiếng Anh vào cuộc sống.

Hãy để con chọn chủ đề mình thích. Khi con nói sai, ba mẹ có thể nhắc lại câu đúng một cách tự nhiên thay vì ngắt lời.

Mỗi ngày 10–15 phút là một khởi đầu tốt. Điều quan trọng là giữ không khí vui vẻ, khuyến khích con thử và ghi nhận sự tiến bộ của con.','Cùng con khôn lớn',1,CURRENT_DATE + (-3),TRUE),
(3,'Nói tiếng Anh tự tin hơn, từng chút một','/images/adults.jpg','Bạn không cần hoàn hảo để bắt đầu một cuộc trò chuyện. Bạn chỉ cần sẵn sàng mở lời.','Sự tự tin được hình thành qua luyện tập. Hãy bắt đầu với một chủ đề quen thuộc: công việc, sở thích hoặc một bộ phim bạn vừa xem.

Ghi âm một phút mỗi ngày, nghe lại và chọn một điểm muốn cải thiện. Không cần sửa tất cả lỗi cùng một lúc.

Khi trò chuyện, hãy dùng câu ngắn và hỏi lại nếu chưa hiểu. Giao tiếp là kết nối ý nghĩa, vì vậy hãy tập trung vào thông điệp bạn muốn chia sẻ.','Kỹ năng giao tiếp',1,CURRENT_DATE + (-2),TRUE);

SELECT setval(pg_get_serial_sequence('vinh_mvc."tb_Blog"', 'Id'), MAX("Id")) FROM vinh_mvc."tb_Blog";

INSERT INTO vinh_mvc."tb_Review" ("CourseId", "BlogId", "FullName", "Content", "Stars", "IsActive", "CreatedAt") VALUES
(1,NULL,'Trần Ngọc Anh','Bài chữa phần viết giúp mình nhìn ra lỗi dùng từ. Phần nghe có thể luyện lại ở nhà.',5,TRUE,CURRENT_DATE + (-4)),
(2,NULL,'Lê Quang Huy','Mỗi buổi đều có thời gian luyện nói theo cặp.',5,TRUE,CURRENT_DATE + (-3)),
(NULL,1,'Phạm Minh','Mình đã thử chia lịch học thành từng buổi ngắn. Rất dễ theo dõi!',5,TRUE,CURRENT_DATE + (-1));

INSERT INTO vinh_mvc."tb_Question" ("CategoryId", "Level", "Prompt", "Options", "Answer") VALUES
(1,'A1','“hello” có nghĩa là gì?','["xin chào","lịch hẹn","trách nhiệm","bền vững"]',0),
(1,'A1','She ___ to school every day.','["go","goes","going","gone"]',1),
(1,'A1','Linh goes to the library to borrow a book.

Mục đích đến thư viện là gì?','["Tìm việc","Mua vé","Mượn sách","Tham dự cuộc họp"]',2),
(1,'A2','“appointment” có nghĩa là gì?','["bền vững","xin chào","trách nhiệm","lịch hẹn"]',3),
(1,'A2','We ___ the museum yesterday.','["visited","visit","visiting","visits"]',0),
(1,'A2','The picnic planned for Saturday has been moved to Sunday because of heavy rain.

Buổi dã ngoại được chuyển sang ngày nào?','["Thứ Bảy","Chủ nhật","Thứ Hai","Thứ Sáu"]',1),
(1,'B1','“responsibility” có nghĩa là gì?','["lịch hẹn","xin chào","trách nhiệm","bền vững"]',2),
(1,'B1','If I had more time, I ___ another language.','["have learned","will learn","learn","would learn"]',3),
(1,'B1','The course had ten sessions. Mai missed two and attended all the others.

Mai đã tham gia bao nhiêu buổi học?','["8 buổi","2 buổi","10 buổi","12 buổi"]',0),
(1,'B2','“sustainable” có nghĩa là gì?','["xin chào","bền vững","lịch hẹn","trách nhiệm"]',1),
(1,'B2','___ the rain, they continued the journey.','["Because","Although","Despite","Even"]',2),
(1,'B2','Although the study included many participants, all came from one city; its findings cannot automatically be applied everywhere.

Hạn chế chính của nghiên cứu là gì?','["Kết quả luôn áp dụng toàn cầu","Không có người tham gia","Đã khảo sát mọi nơi","Mẫu chỉ ở một thành phố, khó khái quát cho mọi nơi"]',3),
(1,'C1','“nuance” có nghĩa là gì?','["sắc thái / khác biệt tinh tế","xin chào","lịch hẹn","trách nhiệm"]',0),
(1,'C1','No sooner had she arrived ___ the meeting began.','["when","than","that","then"]',1),
(1,'C1','The writer welcomes remote work for its flexibility, provided that employers protect privacy and give staff equal access to information.

Quan điểm của tác giả về làm việc từ xa là gì?','["Phản đối hoàn toàn","Ủng hộ bất kể quyền riêng tư","Ủng hộ có điều kiện về riêng tư và tiếp cận thông tin","Chỉ đề cập lương thưởng"]',2),
(1,'C2','“paradox” có nghĩa là gì?','["trách nhiệm","xin chào","lịch hẹn","nghịch lý"]',3),
(1,'C2','Had I known about the delay, I ___ earlier.','["would have left","will leave","would leave","had left"]',0),
(1,'C2','The lack of evidence for a claim is not necessarily proof that the claim is false; it may instead reflect the limits of the available inquiry.

Có thể rút ra nhận định nào?','["Không có bằng chứng thì chắc chắn sai","Thiếu bằng chứng chưa đủ chứng minh nhận định sai","Mọi nhận định đều đúng","Không cần xem xét phương pháp nghiên cứu"]',1),
(2,'HSK1','“你好” có nghĩa là gì?','["xin chào","lịch hẹn","trách nhiệm","bền vững"]',0),
(2,'HSK1','我___学生。','["在","是","有","去"]',1),
(2,'HSK1','小林去图书馆借书。

Mục đích đến thư viện là gì?','["Tìm việc","Mua vé","Mượn sách","Tham dự cuộc họp"]',2),
(2,'HSK2','“预约” có nghĩa là gì?','["bền vững","xin chào","trách nhiệm","lịch hẹn"]',3),
(2,'HSK2','昨天我___了三本书。','["买","很","的","从"]',0),
(2,'HSK2','原定星期六的野餐因为大雨改到星期天。

Buổi dã ngoại được chuyển sang ngày nào?','["Thứ Bảy","Chủ nhật","Thứ Hai","Thứ Sáu"]',1),
(2,'HSK3','“责任” có nghĩa là gì?','["lịch hẹn","xin chào","trách nhiệm","bền vững"]',2),
(2,'HSK3','___下雨，我们还是出发了。','["只有","因为","如果","虽然"]',3),
(2,'HSK3','这门课一共有十次课，小梅缺席了两次，其余都参加了。

Mai đã tham gia bao nhiêu buổi học?','["8 buổi","2 buổi","10 buổi","12 buổi"]',0),
(2,'HSK4','“可持续” có nghĩa là gì?','["xin chào","bền vững","lịch hẹn","trách nhiệm"]',1),
(2,'HSK4','只有认真准备，___能取得进步。','["又","就","才","也"]',2),
(2,'HSK4','这项研究的参与者虽然很多，却都来自同一座城市，因此不能直接把结论推广到所有地区。

Hạn chế chính của nghiên cứu là gì?','["Kết quả luôn áp dụng toàn cầu","Không có người tham gia","Đã khảo sát mọi nơi","Mẫu chỉ ở một thành phố, khó khái quát cho mọi nơi"]',3),
(2,'HSK5','“细微差别” có nghĩa là gì?','["sắc thái / khác biệt tinh tế","xin chào","lịch hẹn","trách nhiệm"]',0),
(2,'HSK5','与其抱怨，___采取行动。','["由于","不如","以免","何况"]',1),
(2,'HSK5','作者赞成远程工作的灵活性，但强调雇主必须保护隐私，并确保员工平等获取信息。

Quan điểm của tác giả về làm việc từ xa là gì?','["Phản đối hoàn toàn","Ủng hộ bất kể quyền riêng tư","Ủng hộ có điều kiện về riêng tư và tiếp cận thông tin","Chỉ đề cập lương thưởng"]',2),
(2,'HSK6','“悖论” có nghĩa là gì?','["trách nhiệm","xin chào","lịch hẹn","nghịch lý"]',3),
(2,'HSK6','他___没有放弃，反而更加努力了。','["非但","除非","既然","以便"]',0),
(2,'HSK6','没有找到支持某一主张的证据，并不必然证明该主张错误，也可能反映调查方法的局限。

Có thể rút ra nhận định nào?','["Không có bằng chứng thì chắc chắn sai","Thiếu bằng chứng chưa đủ chứng minh nhận định sai","Mọi nhận định đều đúng","Không cần xem xét phương pháp nghiên cứu"]',1),
(2,'HSK7-9','“认识论” có nghĩa là gì?','["lịch hẹn","xin chào","nhận thức luận","trách nhiệm"]',2),
(2,'HSK7-9','计划固然周密，___执行仍需因地制宜。','["从而","因此","以致","但"]',3),
(2,'HSK7-9','当一个理论能够解释现有材料，却无法排除其他同样合理的解释时，其说服力不应与结论的确定性混为一谈。

Tác giả phân biệt điều gì?','["Khả năng giải thích và mức độ chắc chắn của kết luận","Số người và số buổi học","Địa điểm và lịch hẹn","Mọi lý thuyết đều sai"]',0),
(3,'TOPIK1','“안녕하세요” có nghĩa là gì?','["xin chào","lịch hẹn","trách nhiệm","bền vững"]',0),
(3,'TOPIK1','저는 학생___.','["갑니다","입니다","먹습니다","있습니다"]',1),
(3,'TOPIK1','린은 책을 빌리려고 도서관에 갑니다.

Mục đích đến thư viện là gì?','["Tìm việc","Mua vé","Mượn sách","Tham dự cuộc họp"]',2),
(3,'TOPIK2','“예약” có nghĩa là gì?','["bền vững","xin chào","trách nhiệm","lịch hẹn"]',3),
(3,'TOPIK2','어제 친구를 ___.','["만났어요","만나요","만날 거예요","만나세요"]',0),
(3,'TOPIK2','토요일에 하기로 했던 소풍은 폭우 때문에 일요일로 미뤄졌습니다.

Buổi dã ngoại được chuyển sang ngày nào?','["Thứ Bảy","Chủ nhật","Thứ Hai","Thứ Sáu"]',1),
(3,'TOPIK3','“책임” có nghĩa là gì?','["lịch hẹn","xin chào","trách nhiệm","bền vững"]',2),
(3,'TOPIK3','비가 ___ 우산을 가져가세요.','["오려고","오지만","오거나","오니까"]',3),
(3,'TOPIK3','수업은 모두 열 번이었습니다. 마이는 두 번 결석하고 나머지 수업에는 모두 참석했습니다.

Mai đã tham gia bao nhiêu buổi học?','["8 buổi","2 buổi","10 buổi","12 buổi"]',0),
(3,'TOPIK4','“지속 가능한” có nghĩa là gì?','["xin chào","bền vững","lịch hẹn","trách nhiệm"]',1),
(3,'TOPIK4','열심히 공부한 ___ 시험에 합격했다.','["중에","대신에","덕분에","뿐이다"]',2),
(3,'TOPIK4','연구 참여자는 많았지만 모두 한 도시에서 모집했으므로 결과를 모든 지역에 그대로 적용하기는 어렵다.

Hạn chế chính của nghiên cứu là gì?','["Kết quả luôn áp dụng toàn cầu","Không có người tham gia","Đã khảo sát mọi nơi","Mẫu chỉ ở một thành phố, khó khái quát cho mọi nơi"]',3),
(3,'TOPIK5','“미묘한 차이” có nghĩa là gì?','["sắc thái / khác biệt tinh tế","xin chào","lịch hẹn","trách nhiệm"]',0),
(3,'TOPIK5','직접 확인하지 않고서는 사실이라고 ___ 어렵다.','["단정해서","단정하기","단정한 뒤","단정했지만"]',1),
(3,'TOPIK5','필자는 재택근무의 유연성을 긍정적으로 평가하지만, 사생활 보호와 정보 접근의 공정성이 보장되어야 한다고 본다.

Quan điểm của tác giả về làm việc từ xa là gì?','["Phản đối hoàn toàn","Ủng hộ bất kể quyền riêng tư","Ủng hộ có điều kiện về riêng tư và tiếp cận thông tin","Chỉ đề cập lương thưởng"]',2),
(3,'TOPIK6','“역설” có nghĩa là gì?','["trách nhiệm","xin chào","lịch hẹn","nghịch lý"]',3),
(3,'TOPIK6','노력도 하지 않으면서 성공을 바라다니, 그야말로 ___.','["어불성설이다","금상첨화이다","일석이조이다","전화위복이다"]',0),
(3,'TOPIK6','어떤 주장을 뒷받침할 증거가 발견되지 않았다는 사실만으로 그 주장이 거짓이라고 단정할 수는 없다. 이는 조사 방법의 한계를 드러낼 수도 있다.

Có thể rút ra nhận định nào?','["Không có bằng chứng thì chắc chắn sai","Thiếu bằng chứng chưa đủ chứng minh nhận định sai","Mọi nhận định đều đúng","Không cần xem xét phương pháp nghiên cứu"]',1),
(4,'N5','“こんにちは” có nghĩa là gì?','["xin chào","lịch hẹn","trách nhiệm","bền vững"]',0),
(4,'N5','わたしは学生___。','["ます","です","ある","する"]',1),
(4,'N5','リンさんは本を借りに図書館へ行きます。

Mục đích đến thư viện là gì?','["Tìm việc","Mua vé","Mượn sách","Tham dự cuộc họp"]',2),
(4,'N4','“予約” có nghĩa là gì?','["bền vững","xin chào","trách nhiệm","lịch hẹn"]',3),
(4,'N4','昨日、図書館へ___。','["行きました","行きます","行きましょう","行きません"]',0),
(4,'N4','土曜日に予定していたピクニックは、大雨のため日曜日に変更されました。

Buổi dã ngoại được chuyển sang ngày nào?','["Thứ Bảy","Chủ nhật","Thứ Hai","Thứ Sáu"]',1),
(4,'N3','“責任” có nghĩa là gì?','["lịch hẹn","xin chào","trách nhiệm","bền vững"]',2),
(4,'N3','雨が降っている___、試合は行われた。','["ことに","ために","ように","のに"]',3),
(4,'N3','授業は全部で十回あった。マイさんは二回欠席し、それ以外はすべて出席した。

Mai đã tham gia bao nhiêu buổi học?','["8 buổi","2 buổi","10 buổi","12 buổi"]',0),
(4,'N2','“微妙な違い” có nghĩa là gì?','["xin chào","sắc thái / khác biệt tinh tế","lịch hẹn","trách nhiệm"]',1),
(4,'N2','この問題は、専門家___解決できないほど難しい。','["ばかりに","にだけ","でさえ","のうちに"]',2),
(4,'N2','筆者は在宅勤務の柔軟性を評価する一方、個人情報の保護と情報への公平なアクセスが不可欠だと指摘している。

Quan điểm của tác giả về làm việc từ xa là gì?','["Chỉ đề cập lương thưởng","Ủng hộ bất kể quyền riêng tư","Phản đối hoàn toàn","Ủng hộ có điều kiện về riêng tư và tiếp cận thông tin"]',3),
(4,'N1','“逆説” có nghĩa là gì?','["nghịch lý","xin chào","lịch hẹn","trách nhiệm"]',0),
(4,'N1','十分な根拠がない以上、その結論には同意___。','["しがちだ","しかねる","し終える","しつつある"]',1),
(4,'N1','ある主張を裏付ける証拠が見つからないからといって、その主張が誤りだと断定できるわけではない。調査の限界を示している可能性もある。

Có thể rút ra nhận định nào?','["Mọi nhận định đều đúng","Không có bằng chứng thì chắc chắn sai","Thiếu bằng chứng chưa đủ chứng minh nhận định sai","Không cần xem xét phương pháp nghiên cứu"]',2),
(5,'A1','“bonjour” có nghĩa là gì?','["xin chào","lịch hẹn","trách nhiệm","bền vững"]',0),
(5,'A1','Je ___ étudiant.','["es","suis","est","sommes"]',1),
(5,'A1','Linh va à la bibliothèque pour emprunter un livre.

Mục đích đến thư viện là gì?','["Tìm việc","Mua vé","Mượn sách","Tham dự cuộc họp"]',2),
(5,'A2','“rendez-vous” có nghĩa là gì?','["bền vững","xin chào","trách nhiệm","lịch hẹn"]',3),
(5,'A2','Hier, nous ___ au musée.','["sommes allés","allons","irons","allez"]',0),
(5,'A2','Le pique-nique prévu samedi est reporté à dimanche à cause de fortes pluies.

Buổi dã ngoại được chuyển sang ngày nào?','["Thứ Bảy","Chủ nhật","Thứ Hai","Thứ Sáu"]',1),
(5,'B1','“responsabilité” có nghĩa là gì?','["lịch hẹn","xin chào","trách nhiệm","bền vững"]',2),
(5,'B1','Si j''avais plus de temps, je ___ davantage.','["voyageais","voyagerai","voyage","voyagerais"]',3),
(5,'B1','Le cours comptait dix séances. Mai en a manqué deux et a assisté à toutes les autres.

Mai đã tham gia bao nhiêu buổi học?','["8 buổi","2 buổi","10 buổi","12 buổi"]',0),
(5,'B2','“durable” có nghĩa là gì?','["xin chào","bền vững","lịch hẹn","trách nhiệm"]',1),
(5,'B2','Il faut que tu ___ à l''heure.','["viendras","viens","viennes","venais"]',2),
(5,'B2','Malgré le nombre élevé de participants, l''étude porte sur une seule ville : ses résultats ne sont donc pas automatiquement généralisables.

Hạn chế chính của nghiên cứu là gì?','["Kết quả luôn áp dụng toàn cầu","Không có người tham gia","Đã khảo sát mọi nơi","Mẫu chỉ ở một thành phố, khó khái quát cho mọi nơi"]',3),
(5,'C1','“nuance” có nghĩa là gì?','["sắc thái / khác biệt tinh tế","xin chào","lịch hẹn","trách nhiệm"]',0),
(5,'C1','Bien qu''il ___ fatigué, il poursuit son travail.','["est","soit","sera","était"]',1),
(5,'C1','L''auteur apprécie la souplesse du télétravail, à condition que la vie privée soit protégée et que chacun ait un accès équitable à l''information.

Quan điểm của tác giả về làm việc từ xa là gì?','["Phản đối hoàn toàn","Ủng hộ bất kể quyền riêng tư","Ủng hộ có điều kiện về riêng tư và tiếp cận thông tin","Chỉ đề cập lương thưởng"]',2),
(5,'C2','“paradoxe” có nghĩa là gì?','["trách nhiệm","xin chào","lịch hẹn","nghịch lý"]',3),
(5,'C2','Si j''avais su, je ___ autrement.','["serais parti","partirai","pars","partais"]',0),
(5,'C2','L''absence de preuve en faveur d''une affirmation ne constitue pas nécessairement la preuve de sa fausseté ; elle peut révéler les limites de l''enquête.

Có thể rút ra nhận định nào?','["Không có bằng chứng thì chắc chắn sai","Thiếu bằng chứng chưa đủ chứng minh nhận định sai","Mọi nhận định đều đúng","Không cần xem xét phương pháp nghiên cứu"]',1),
(6,'A1','“hallo” có nghĩa là gì?','["xin chào","lịch hẹn","trách nhiệm","bền vững"]',0),
(6,'A1','Ich ___ Student.','["bist","bin","ist","sind"]',1),
(6,'A1','Linh geht in die Bibliothek, um ein Buch auszuleihen.

Mục đích đến thư viện là gì?','["Tìm việc","Mua vé","Mượn sách","Tham dự cuộc họp"]',2),
(6,'A2','“Termin” có nghĩa là gì?','["bền vững","xin chào","trách nhiệm","lịch hẹn"]',3),
(6,'A2','Gestern ___ ich im Museum.','["war","bin","werde","sei"]',0),
(6,'A2','Das für Samstag geplante Picknick wurde wegen starken Regens auf Sonntag verschoben.

Buổi dã ngoại được chuyển sang ngày nào?','["Thứ Bảy","Chủ nhật","Thứ Hai","Thứ Sáu"]',1),
(6,'B1','“Verantwortung” có nghĩa là gì?','["lịch hẹn","xin chào","trách nhiệm","bền vững"]',2),
(6,'B1','Wenn ich mehr Zeit hätte, ___ ich mehr lesen.','["bin","werde","habe","würde"]',3),
(6,'B1','Der Kurs hatte zehn Termine. Mai fehlte zweimal und nahm an allen übrigen Terminen teil.

Mai đã tham gia bao nhiêu buổi học?','["8 buổi","2 buổi","10 buổi","12 buổi"]',0),
(6,'B2','“nachhaltig” có nghĩa là gì?','["xin chào","bền vững","lịch hẹn","trách nhiệm"]',1),
(6,'B2','___ es regnete, gingen wir spazieren.','["Damit","Weil","Obwohl","Sobald"]',2),
(6,'B2','Obwohl viele Personen teilnahmen, stammen sie aus nur einer Stadt; die Ergebnisse lassen sich deshalb nicht ohne Weiteres verallgemeinern.

Hạn chế chính của nghiên cứu là gì?','["Kết quả luôn áp dụng toàn cầu","Không có người tham gia","Đã khảo sát mọi nơi","Mẫu chỉ ở một thành phố, khó khái quát cho mọi nơi"]',3),
(6,'C1','“Nuance” có nghĩa là gì?','["sắc thái / khác biệt tinh tế","xin chào","lịch hẹn","trách nhiệm"]',0),
(6,'C1','Er tat so, als ___ er von nichts.','["weiß","wüsste","wissen","gewusst"]',1),
(6,'C1','Der Autor begrüßt die Flexibilität der Heimarbeit, sofern Privatsphäre und ein gleichberechtigter Zugang zu Informationen gewährleistet sind.

Quan điểm của tác giả về làm việc từ xa là gì?','["Phản đối hoàn toàn","Ủng hộ bất kể quyền riêng tư","Ủng hộ có điều kiện về riêng tư và tiếp cận thông tin","Chỉ đề cập lương thưởng"]',2),
(6,'C2','“Paradox” có nghĩa là gì?','["trách nhiệm","xin chào","lịch hẹn","nghịch lý"]',3),
(6,'C2','Hätte ich davon gewusst, ___ ich früher gekommen.','["wäre","werde","bin","habe"]',0),
(6,'C2','Das Fehlen von Belegen für eine Behauptung ist nicht zwangsläufig ein Beleg für deren Unrichtigkeit, sondern kann auch die Grenzen der Untersuchung widerspiegeln.

Có thể rút ra nhận định nào?','["Không có bằng chứng thì chắc chắn sai","Thiếu bằng chứng chưa đủ chứng minh nhận định sai","Mọi nhận định đều đúng","Không cần xem xét phương pháp nghiên cứu"]',1),
(7,'A1','“ciao” có nghĩa là gì?','["xin chào","lịch hẹn","trách nhiệm","bền vững"]',0),
(7,'A1','Io ___ studente.','["sei","sono","è","siamo"]',1),
(7,'A1','Linh va in biblioteca per prendere in prestito un libro.

Mục đích đến thư viện là gì?','["Tìm việc","Mua vé","Mượn sách","Tham dự cuộc họp"]',2),
(7,'A2','“appuntamento” có nghĩa là gì?','["bền vững","xin chào","trách nhiệm","lịch hẹn"]',3),
(7,'A2','Ieri noi ___ al museo.','["siamo andati","andiamo","andremo","andate"]',0),
(7,'A2','Il picnic previsto per sabato è stato rinviato a domenica a causa della forte pioggia.

Buổi dã ngoại được chuyển sang ngày nào?','["Thứ Bảy","Chủ nhật","Thứ Hai","Thứ Sáu"]',1),
(7,'B1','“responsabilità” có nghĩa là gì?','["lịch hẹn","xin chào","trách nhiệm","bền vững"]',2),
(7,'B1','Se avessi tempo, ___ di più.','["leggevo","leggerò","leggo","leggerei"]',3),
(7,'B1','Il corso comprendeva dieci lezioni. Mai ne ha saltate due e ha frequentato tutte le altre.

Mai đã tham gia bao nhiêu buổi học?','["8 buổi","2 buổi","10 buổi","12 buổi"]',0),
(7,'B2','“sostenibile” có nghĩa là gì?','["xin chào","bền vững","lịch hẹn","trách nhiệm"]',1),
(7,'B2','Spero che tu ___ bene.','["starai","stai","stia","stavi"]',2),
(7,'B2','Nonostante i numerosi partecipanti, lo studio riguarda una sola città: i risultati non sono quindi automaticamente generalizzabili.

Hạn chế chính của nghiên cứu là gì?','["Kết quả luôn áp dụng toàn cầu","Không có người tham gia","Đã khảo sát mọi nơi","Mẫu chỉ ở một thành phố, khó khái quát cho mọi nơi"]',3),
(7,'C1','“sfumatura” có nghĩa là gì?','["sắc thái / khác biệt tinh tế","xin chào","lịch hẹn","trách nhiệm"]',0),
(7,'C1','Benché ___ tardi, continuarono a discutere.','["era","fosse","sarà","è"]',1),
(7,'C1','L''autore apprezza la flessibilità del lavoro a distanza, purché siano garantiti la riservatezza e un accesso equo alle informazioni.

Quan điểm của tác giả về làm việc từ xa là gì?','["Phản đối hoàn toàn","Ủng hộ bất kể quyền riêng tư","Ủng hộ có điều kiện về riêng tư và tiếp cận thông tin","Chỉ đề cập lương thưởng"]',2),
(7,'C2','“paradosso” có nghĩa là gì?','["trách nhiệm","xin chào","lịch hẹn","nghịch lý"]',3),
(7,'C2','Se lo avessi saputo, ___ prima.','["sarei partito","partirò","parto","partivo"]',0),
(7,'C2','L''assenza di prove a favore di un''affermazione non dimostra necessariamente che sia falsa; può invece rivelare i limiti dell''indagine.

Có thể rút ra nhận định nào?','["Không có bằng chứng thì chắc chắn sai","Thiếu bằng chứng chưa đủ chứng minh nhận định sai","Mọi nhận định đều đúng","Không cần xem xét phương pháp nghiên cứu"]',1),
(8,'A1','“hola” có nghĩa là gì?','["xin chào","lịch hẹn","trách nhiệm","bền vững"]',0),
(8,'A1','Yo ___ estudiante.','["eres","soy","es","somos"]',1),
(8,'A1','Linh va a la biblioteca para pedir prestado un libro.

Mục đích đến thư viện là gì?','["Tìm việc","Mua vé","Mượn sách","Tham dự cuộc họp"]',2),
(8,'A2','“cita” có nghĩa là gì?','["bền vững","xin chào","trách nhiệm","lịch hẹn"]',3),
(8,'A2','Ayer nosotros ___ al museo.','["fuimos","vamos","iremos","vais"]',0),
(8,'A2','El picnic previsto para el sábado se ha aplazado al domingo por las fuertes lluvias.

Buổi dã ngoại được chuyển sang ngày nào?','["Thứ Bảy","Chủ nhật","Thứ Hai","Thứ Sáu"]',1),
(8,'B1','“responsabilidad” có nghĩa là gì?','["lịch hẹn","xin chào","trách nhiệm","bền vững"]',2),
(8,'B1','Si tuviera tiempo, ___ más.','["viajaba","viajaré","viajo","viajaría"]',3),
(8,'B1','El curso tenía diez sesiones. Mai faltó a dos y asistió a todas las demás.

Mai đã tham gia bao nhiêu buổi học?','["8 buổi","2 buổi","10 buổi","12 buổi"]',0),
(8,'B2','“sostenible” có nghĩa là gì?','["xin chào","bền vững","lịch hẹn","trách nhiệm"]',1),
(8,'B2','Espero que tú ___ bien.','["estarás","estás","estés","estabas"]',2),
(8,'B2','Aunque participaron muchas personas, todas procedían de una sola ciudad; los resultados no se pueden generalizar automáticamente.

Hạn chế chính của nghiên cứu là gì?','["Kết quả luôn áp dụng toàn cầu","Không có người tham gia","Đã khảo sát mọi nơi","Mẫu chỉ ở một thành phố, khó khái quát cho mọi nơi"]',3),
(8,'C1','“matiz” có nghĩa là gì?','["sắc thái / khác biệt tinh tế","xin chào","lịch hẹn","trách nhiệm"]',0),
(8,'C1','Aunque ___ difícil, lo intentaremos. (Tình huống giả định)','["es","sea","será","fue"]',1),
(8,'C1','El autor valora la flexibilidad del teletrabajo siempre que se proteja la privacidad y se garantice un acceso equitativo a la información.

Quan điểm của tác giả về làm việc từ xa là gì?','["Phản đối hoàn toàn","Ủng hộ bất kể quyền riêng tư","Ủng hộ có điều kiện về riêng tư và tiếp cận thông tin","Chỉ đề cập lương thưởng"]',2),
(8,'C2','“paradoja” có nghĩa là gì?','["trách nhiệm","xin chào","lịch hẹn","nghịch lý"]',3),
(8,'C2','Si lo hubiera sabido, ___ antes.','["habría salido","saldré","salgo","salía"]',0),
(8,'C2','La ausencia de pruebas que respalden una afirmación no demuestra necesariamente su falsedad; puede revelar las limitaciones de la investigación.

Có thể rút ra nhận định nào?','["Không có bằng chứng thì chắc chắn sai","Thiếu bằng chứng chưa đủ chứng minh nhận định sai","Mọi nhận định đều đúng","Không cần xem xét phương pháp nghiên cứu"]',1),
(9,'A1','“olá” có nghĩa là gì?','["xin chào","lịch hẹn","trách nhiệm","bền vững"]',0),
(9,'A1','Eu ___ estudante.','["és","sou","é","somos"]',1),
(9,'A1','Linh vai à biblioteca para pegar um livro emprestado.

Mục đích đến thư viện là gì?','["Tìm việc","Mua vé","Mượn sách","Tham dự cuộc họp"]',2),
(9,'A2','“agendamento” có nghĩa là gì?','["bền vững","xin chào","trách nhiệm","lịch hẹn"]',3),
(9,'A2','Ontem nós ___ ao museu.','["fomos","vamos","iremos","vão"]',0),
(9,'A2','O piquenique previsto para sábado foi adiado para domingo por causa da chuva forte.

Buổi dã ngoại được chuyển sang ngày nào?','["Thứ Bảy","Chủ nhật","Thứ Hai","Thứ Sáu"]',1),
(9,'B1','“responsabilidade” có nghĩa là gì?','["lịch hẹn","xin chào","trách nhiệm","bền vững"]',2),
(9,'B1','Se eu tivesse tempo, ___ mais.','["viajava","viajarei","viajo","viajaria"]',3),
(9,'B1','O curso teve dez aulas. Mai faltou a duas e participou de todas as outras.

Mai đã tham gia bao nhiêu buổi học?','["8 buổi","2 buổi","10 buổi","12 buổi"]',0),
(9,'B2','“sustentável” có nghĩa là gì?','["xin chào","bền vững","lịch hẹn","trách nhiệm"]',1),
(9,'B2','Espero que você ___ bem.','["estará","está","esteja","estava"]',2),
(9,'B2','Apesar do grande número de participantes, todos vieram de uma única cidade; os resultados não podem ser generalizados automaticamente.

Hạn chế chính của nghiên cứu là gì?','["Kết quả luôn áp dụng toàn cầu","Không có người tham gia","Đã khảo sát mọi nơi","Mẫu chỉ ở một thành phố, khó khái quát cho mọi nơi"]',3),
(9,'C1','“nuance” có nghĩa là gì?','["sắc thái / khác biệt tinh tế","xin chào","lịch hẹn","trách nhiệm"]',0),
(9,'C1','Embora ___ tarde, continuaram a discussão.','["era","fosse","será","é"]',1),
(9,'C1','O autor valoriza a flexibilidade do trabalho remoto, desde que a privacidade e o acesso equitativo às informações sejam garantidos.

Quan điểm của tác giả về làm việc từ xa là gì?','["Phản đối hoàn toàn","Ủng hộ bất kể quyền riêng tư","Ủng hộ có điều kiện về riêng tư và tiếp cận thông tin","Chỉ đề cập lương thưởng"]',2),
(9,'C2','“paradoxo” có nghĩa là gì?','["trách nhiệm","xin chào","lịch hẹn","nghịch lý"]',3),
(9,'C2','Se eu soubesse, ___ antes.','["teria saído","sairei","saio","saía"]',0),
(9,'C2','A ausência de provas a favor de uma afirmação não demonstra necessariamente que ela seja falsa; pode refletir as limitações da investigação.

Có thể rút ra nhận định nào?','["Không có bằng chứng thì chắc chắn sai","Thiếu bằng chứng chưa đủ chứng minh nhận định sai","Mọi nhận định đều đúng","Không cần xem xét phương pháp nghiên cứu"]',1),
(10,'A1','“здравствуйте” có nghĩa là gì?','["xin chào","lịch hẹn","trách nhiệm","bền vững"]',0),
(10,'A1','Это ___ книга.','["мой","моя","моё","мои"]',1),
(10,'A1','Линь идёт в библиотеку, чтобы взять книгу.

Mục đích đến thư viện là gì?','["Tìm việc","Mua vé","Mượn sách","Tham dự cuộc họp"]',2),
(10,'A2','“запись на приём” có nghĩa là gì?','["bền vững","xin chào","trách nhiệm","lịch hẹn"]',3),
(10,'A2','Вчера я ___ в музее.','["был","буду","быть","будешь"]',0),
(10,'A2','Пикник, запланированный на субботу, перенесли на воскресенье из-за сильного дождя.

Buổi dã ngoại được chuyển sang ngày nào?','["Thứ Bảy","Chủ nhật","Thứ Hai","Thứ Sáu"]',1),
(10,'B1','“ответственность” có nghĩa là gì?','["lịch hẹn","xin chào","trách nhiệm","bền vững"]',2),
(10,'B1','Если бы у меня было время, я ___ больше.','["читай","читаю","буду читать","читал бы"]',3),
(10,'B1','В курсе было десять занятий. Май пропустила два, а все остальные посетила.

Mai đã tham gia bao nhiêu buổi học?','["8 buổi","2 buổi","10 buổi","12 buổi"]',0),
(10,'B2','“устойчивый” có nghĩa là gì?','["xin chào","bền vững","lịch hẹn","trách nhiệm"]',1),
(10,'B2','___ дождь, мы продолжили путь.','["Из-за","Благодаря","Несмотря на","Вследствие"]',2),
(10,'B2','Хотя участников было много, все они представляли один город, поэтому результаты нельзя автоматически распространять на другие регионы.

Hạn chế chính của nghiên cứu là gì?','["Kết quả luôn áp dụng toàn cầu","Không có người tham gia","Đã khảo sát mọi nơi","Mẫu chỉ ở một thành phố, khó khái quát cho mọi nơi"]',3),
(10,'C1','“нюанс” có nghĩa là gì?','["sắc thái / khác biệt tinh tế","xin chào","lịch hẹn","trách nhiệm"]',0),
(10,'C1','Он говорил так, ___ всё уже знал.','["потому что","как будто","для того чтобы","если бы не"]',1),
(10,'C1','Автор ценит гибкость удалённой работы при условии защиты частной жизни и равного доступа сотрудников к информации.

Quan điểm của tác giả về làm việc từ xa là gì?','["Phản đối hoàn toàn","Ủng hộ bất kể quyền riêng tư","Ủng hộ có điều kiện về riêng tư và tiếp cận thông tin","Chỉ đề cập lương thưởng"]',2),
(10,'C2','“парадокс” có nghĩa là gì?','["trách nhiệm","xin chào","lịch hẹn","nghịch lý"]',3),
(10,'C2','Будь у нас больше данных, выводы ___ точнее.','["были бы","будут","есть","быть"]',0),
(10,'C2','Отсутствие доказательств в пользу утверждения не обязательно доказывает его ложность: оно может отражать ограничения проведённого исследования.

Có thể rút ra nhận định nào?','["Không có bằng chứng thì chắc chắn sai","Thiếu bằng chứng chưa đủ chứng minh nhận định sai","Mọi nhận định đều đúng","Không cần xem xét phương pháp nghiên cứu"]',1),
(11,'A1','“مرحبا” có nghĩa là gì?','["xin chào","lịch hẹn","trách nhiệm","bền vững"]',0),
(11,'A1','أنا ___. (Tôi là học sinh)','["كتاب","طالب","بيت","قلم"]',1),
(11,'A1','تذهب لين إلى المكتبة لاستعارة كتاب.

Mục đích đến thư viện là gì?','["Tìm việc","Mua vé","Mượn sách","Tham dự cuộc họp"]',2),
(11,'A2','“موعد” có nghĩa là gì?','["bền vững","xin chào","trách nhiệm","lịch hẹn"]',3),
(11,'A2','أمس ___ إلى المتحف.','["ذهبتُ","أذهبُ","سأذهبُ","اذهبْ"]',0),
(11,'A2','تأجلت النزهة المقررة يوم السبت إلى يوم الأحد بسبب الأمطار الغزيرة.

Buổi dã ngoại được chuyển sang ngày nào?','["Thứ Bảy","Chủ nhật","Thứ Hai","Thứ Sáu"]',1),
(11,'B1','“مسؤولية” có nghĩa là gì?','["lịch hẹn","xin chào","trách nhiệm","bền vững"]',2),
(11,'B1','لو كان عندي وقت، ___ أكثر.','["لن أقرأَ","سأقرأُ","اقرأْ","لقرأتُ"]',3),
(11,'B1','تضمنت الدورة عشرة دروس. غابت ماي عن درسين وحضرت بقية الدروس كلها.

Mai đã tham gia bao nhiêu buổi học?','["8 buổi","2 buổi","10 buổi","12 buổi"]',0),
(11,'B2','“مستدام” có nghĩa là gì?','["xin chào","bền vững","lịch hẹn","trách nhiệm"]',1),
(11,'B2','لن ___ الطالبُ عن الدرس.','["يتأخرْ","يتأخرُ","يتأخرَ","تأخّرَ"]',2),
(11,'B2','على الرغم من كثرة المشاركين، فإنهم جميعاً من مدينة واحدة، ولذلك لا يمكن تعميم النتائج تلقائياً على جميع المناطق.

Hạn chế chính của nghiên cứu là gì?','["Kết quả luôn áp dụng toàn cầu","Không có người tham gia","Đã khảo sát mọi nơi","Mẫu chỉ ở một thành phố, khó khái quát cho mọi nơi"]',3),
(11,'C1','“فارق دقيق” có nghĩa là gì?','["sắc thái / khác biệt tinh tế","xin chào","lịch hẹn","trách nhiệm"]',0),
(11,'C1','لم ___ الباحثُ من عمله بعدُ.','["ينتهي","ينتهِ","انتهى","سينتهي"]',1),
(11,'C1','يرى الكاتب أن مرونة العمل عن بُعد مفيدة، شريطة حماية الخصوصية وضمان وصول العاملين إلى المعلومات على قدم المساواة.

Quan điểm của tác giả về làm việc từ xa là gì?','["Phản đối hoàn toàn","Ủng hộ bất kể quyền riêng tư","Ủng hộ có điều kiện về riêng tư và tiếp cận thông tin","Chỉ đề cập lương thưởng"]',2),
(11,'C2','“مفارقة” có nghĩa là gì?','["trách nhiệm","xin chào","lịch hẹn","nghịch lý"]',3),
(11,'C2','___ تنوّعت الآراء، فإن الحوار يظل ضرورياً. (Dù quan điểm đa dạng)','["مهما","لأن","كي","حتى"]',0),
(11,'C2','إن غياب الدليل المؤيد لادعاء ما لا يثبت بالضرورة بطلانه، فقد يعكس حدود البحث المتاح بدلاً من ذلك.

Có thể rút ra nhận định nào?','["Không có bằng chứng thì chắc chắn sai","Thiếu bằng chứng chưa đủ chứng minh nhận định sai","Mọi nhận định đều đúng","Không cần xem xét phương pháp nghiên cứu"]',1),
(12,'A1','“नमस्ते” có nghĩa là gì?','["xin chào","lịch hẹn","trách nhiệm","bền vững"]',0),
(12,'A1','मैं विद्यार्थी ___.','["है","हूँ","हो","हैं"]',1),
(12,'A1','लिन किताब उधार लेने के लिए पुस्तकालय जाती है।

Mục đích đến thư viện là gì?','["Tìm việc","Mua vé","Mượn sách","Tham dự cuộc họp"]',2),
(12,'A2','“मुलाकात का समय” có nghĩa là gì?','["bền vững","xin chào","trách nhiệm","lịch hẹn"]',3),
(12,'A2','कल राम संग्रहालय ___.','["गया था","जाएगा","जाता है","जाओ"]',0),
(12,'A2','भारी बारिश के कारण शनिवार की पिकनिक रविवार तक टाल दी गई है।

Buổi dã ngoại được chuyển sang ngày nào?','["Thứ Bảy","Chủ nhật","Thứ Hai","Thứ Sáu"]',1),
(12,'B1','“ज़िम्मेदारी” có nghĩa là gì?','["lịch hẹn","xin chào","trách nhiệm","bền vững"]',2),
(12,'B1','अगर मेरे पास समय होता, तो मैं और ___.','["पढ़ना","पढ़ूँगा","पढ़ो","पढ़ता"]',3),
(12,'B1','पाठ्यक्रम में दस कक्षाएँ थीं। माई दो कक्षाओं में अनुपस्थित रही और बाकी सभी में उपस्थित थी।

Mai đã tham gia bao nhiêu buổi học?','["8 buổi","2 buổi","10 buổi","12 buổi"]',0),
(12,'B2','“टिकाऊ” có nghĩa là gì?','["xin chào","bền vững","lịch hẹn","trách nhiệm"]',1),
(12,'B2','बारिश होने के ___ हम बाहर गए।','["लिए","कारण","बावजूद","पहले"]',2),
(12,'B2','अध्ययन में बहुत से लोग शामिल थे, लेकिन वे सभी एक ही शहर से थे; इसलिए परिणाम हर क्षेत्र पर अपने आप लागू नहीं होते।

Hạn chế chính của nghiên cứu là gì?','["Kết quả luôn áp dụng toàn cầu","Không có người tham gia","Đã khảo sát mọi nơi","Mẫu chỉ ở một thành phố, khó khái quát cho mọi nơi"]',3),
(12,'C1','“सूक्ष्म अंतर” có nghĩa là gì?','["sắc thái / khác biệt tinh tế","xin chào","lịch hẹn","trách nhiệm"]',0),
(12,'C1','उसने ऐसे कहा ___ उसे सब पता हो।','["क्योंकि","मानो","इसलिए","ताकि"]',1),
(12,'C1','लेखक घर से काम करने की सुविधा का समर्थन करता है, बशर्ते निजता की रक्षा हो और सभी कर्मचारियों को सूचना तक समान पहुँच मिले।

Quan điểm của tác giả về làm việc từ xa là gì?','["Phản đối hoàn toàn","Ủng hộ bất kể quyền riêng tư","Ủng hộ có điều kiện về riêng tư và tiếp cận thông tin","Chỉ đề cập lương thưởng"]',2),
(12,'C2','“विरोधाभास” có nghĩa là gì?','["trách nhiệm","xin chào","lịch hẹn","nghịch lý"]',3),
(12,'C2','यदि पर्याप्त प्रमाण उपलब्ध होते, तो निष्कर्ष अधिक स्पष्ट ___.','["होते","होगा","है","होना"]',0),
(12,'C2','किसी दावे के पक्ष में प्रमाण न मिलना आवश्यक रूप से उसके असत्य होने का प्रमाण नहीं है; यह उपलब्ध जाँच की सीमाओं को भी दर्शा सकता है।

Có thể rút ra nhận định nào?','["Không có bằng chứng thì chắc chắn sai","Thiếu bằng chứng chưa đủ chứng minh nhận định sai","Mọi nhận định đều đúng","Không cần xem xét phương pháp nghiên cứu"]',1),
(13,'A1','“สวัสดี” có nghĩa là gì?','["xin chào","lịch hẹn","trách nhiệm","bền vững"]',0),
(13,'A1','ฉัน___นักเรียน (Tôi là học sinh)','["กิน","เป็น","ไป","อ่าน"]',1),
(13,'A1','ลินไปห้องสมุดเพื่อยืมหนังสือ

Mục đích đến thư viện là gì?','["Tìm việc","Mua vé","Mượn sách","Tham dự cuộc họp"]',2),
(13,'A2','“การนัดหมาย” có nghĩa là gì?','["bền vững","xin chào","trách nhiệm","lịch hẹn"]',3),
(13,'A2','เมื่อวานฉัน___พิพิธภัณฑ์มา','["ไป","จะไป","กำลังไป","อย่าไป"]',0),
(13,'A2','การปิกนิกที่กำหนดไว้วันเสาร์เลื่อนไปเป็นวันอาทิตย์เพราะฝนตกหนัก

Buổi dã ngoại được chuyển sang ngày nào?','["Thứ Bảy","Chủ nhật","Thứ Hai","Thứ Sáu"]',1),
(13,'B1','“ความรับผิดชอบ” có nghĩa là gì?','["lịch hẹn","xin chào","trách nhiệm","bền vững"]',2),
(13,'B1','___มีเวลา ฉันจะอ่านหนังสือเพิ่ม (Nếu có thời gian)','["หรือ","เพราะ","แต่","ถ้า"]',3),
(13,'B1','หลักสูตรมีทั้งหมดสิบครั้ง มายขาดเรียนสองครั้งและเข้าเรียนครั้งอื่นทั้งหมด

Mai đã tham gia bao nhiêu buổi học?','["8 buổi","2 buổi","10 buổi","12 buổi"]',0),
(13,'B2','“ยั่งยืน” có nghĩa là gì?','["xin chào","bền vững","lịch hẹn","trách nhiệm"]',1),
(13,'B2','___ฝนจะตก เราก็ยังออกเดินทาง (Mặc dù)','["ดังนั้น","เพราะว่า","แม้ว่า","หรือว่า"]',2),
(13,'B2','แม้ว่าจะมีผู้เข้าร่วมวิจัยจำนวนมาก แต่ทุกคนมาจากเมืองเดียวกัน จึงไม่อาจสรุปว่าผลวิจัยใช้ได้กับทุกพื้นที่โดยอัตโนมัติ

Hạn chế chính của nghiên cứu là gì?','["Kết quả luôn áp dụng toàn cầu","Không có người tham gia","Đã khảo sát mọi nơi","Mẫu chỉ ở một thành phố, khó khái quát cho mọi nơi"]',3),
(13,'C1','“ความแตกต่างเล็กน้อย” có nghĩa là gì?','["sắc thái / khác biệt tinh tế","xin chào","lịch hẹn","trách nhiệm"]',0),
(13,'C1','เขาพูด___รู้เรื่องทั้งหมด (Như thể biết mọi chuyện)','["เพราะว่า","ราวกับว่า","เพื่อให้","ดังนั้น"]',1),
(13,'C1','ผู้เขียนเห็นข้อดีของความยืดหยุ่นในการทำงานทางไกล โดยมีเงื่อนไขว่าต้องคุ้มครองความเป็นส่วนตัวและให้ทุกคนเข้าถึงข้อมูลอย่างเท่าเทียม

Quan điểm của tác giả về làm việc từ xa là gì?','["Phản đối hoàn toàn","Ủng hộ bất kể quyền riêng tư","Ủng hộ có điều kiện về riêng tư và tiếp cận thông tin","Chỉ đề cập lương thưởng"]',2),
(13,'C2','“ปฏิทรรศน์” có nghĩa là gì?','["trách nhiệm","xin chào","lịch hẹn","nghịch lý"]',3),
(13,'C2','___ผลวิจัยนี้จะมีประโยชน์ ก็ไม่ควรนำไปใช้โดยไม่พิจารณาบริบท (Mặc dù)','["ถึงแม้ว่า","เนื่องจาก","เพื่อที่","เพราะฉะนั้น"]',0),
(13,'C2','การไม่พบหลักฐานสนับสนุนข้อกล่าวอ้างไม่ได้พิสูจน์เสมอไปว่าข้อกล่าวอ้างนั้นเป็นเท็จ แต่อาจสะท้อนข้อจำกัดของการศึกษาที่มีอยู่

Có thể rút ra nhận định nào?','["Không có bằng chứng thì chắc chắn sai","Thiếu bằng chứng chưa đủ chứng minh nhận định sai","Mọi nhận định đều đúng","Không cần xem xét phương pháp nghiên cứu"]',1),
(14,'A1','“halo” có nghĩa là gì?','["xin chào","lịch hẹn","trách nhiệm","bền vững"]',0),
(14,'A1','Saya ___ mahasiswa. (Tôi là sinh viên)','["makan","adalah","pergi","membaca"]',1),
(14,'A1','Linh pergi ke perpustakaan untuk meminjam buku.

Mục đích đến thư viện là gì?','["Tìm việc","Mua vé","Mượn sách","Tham dự cuộc họp"]',2),
(14,'A2','“janji temu” có nghĩa là gì?','["bền vững","xin chào","trách nhiệm","lịch hẹn"]',3),
(14,'A2','Kemarin saya ___ pergi ke museum.','["sudah","akan","sedang","jangan"]',0),
(14,'A2','Piknik yang dijadwalkan pada hari Sabtu ditunda hingga Minggu karena hujan lebat.

Buổi dã ngoại được chuyển sang ngày nào?','["Thứ Bảy","Chủ nhật","Thứ Hai","Thứ Sáu"]',1),
(14,'B1','“tanggung jawab” có nghĩa là gì?','["lịch hẹn","xin chào","trách nhiệm","bền vững"]',2),
(14,'B1','___ ada waktu, saya akan membaca lebih banyak.','["Atau","Karena","Tetapi","Jika"]',3),
(14,'B1','Kursus itu terdiri atas sepuluh pertemuan. Mai tidak hadir dua kali dan mengikuti semua pertemuan lainnya.

Mai đã tham gia bao nhiêu buổi học?','["8 buổi","2 buổi","10 buổi","12 buổi"]',0),
(14,'B2','“berkelanjutan” có nghĩa là gì?','["xin chào","bền vững","lịch hẹn","trách nhiệm"]',1),
(14,'B2','___ hujan turun, kami tetap berangkat.','["Sehingga","Karena","Meskipun","Agar"]',2),
(14,'B2','Walaupun pesertanya banyak, semuanya berasal dari satu kota sehingga hasil penelitian tidak dapat langsung digeneralisasi ke semua daerah.

Hạn chế chính của nghiên cứu là gì?','["Kết quả luôn áp dụng toàn cầu","Không có người tham gia","Đã khảo sát mọi nơi","Mẫu chỉ ở một thành phố, khó khái quát cho mọi nơi"]',3),
(14,'C1','“nuansa” có nghĩa là gì?','["sắc thái / khác biệt tinh tế","xin chào","lịch hẹn","trách nhiệm"]',0),
(14,'C1','Ia berbicara ___ mengetahui semuanya.','["supaya","seolah-olah","karena","akibatnya"]',1),
(14,'C1','Penulis mendukung fleksibilitas kerja jarak jauh asalkan privasi dilindungi dan akses terhadap informasi diberikan secara adil.

Quan điểm của tác giả về làm việc từ xa là gì?','["Phản đối hoàn toàn","Ủng hộ bất kể quyền riêng tư","Ủng hộ có điều kiện về riêng tư và tiếp cận thông tin","Chỉ đề cập lương thưởng"]',2),
(14,'C2','“paradoks” có nghĩa là gì?','["trách nhiệm","xin chào","lịch hẹn","nghịch lý"]',3),
(14,'C2','___ data diperiksa, semakin jelas keterbatasan kesimpulannya.','["Semakin teliti","Walaupun teliti","Karena teliti","Agar teliti"]',0),
(14,'C2','Tidak ditemukannya bukti yang mendukung suatu pernyataan belum tentu membuktikan bahwa pernyataan itu salah; hal tersebut dapat mencerminkan keterbatasan penelitian.

Có thể rút ra nhận định nào?','["Không có bằng chứng thì chắc chắn sai","Thiếu bằng chứng chưa đủ chứng minh nhận định sai","Mọi nhận định đều đúng","Không cần xem xét phương pháp nghiên cứu"]',1),
(15,'A1','“xin chào” có nghĩa là gì trong tiếng Anh?','["hello","appointment","responsibility","sustainable"]',0),
(15,'A1','Tôi ___ sinh viên.','["ở","là","đi","ăn"]',1),
(15,'A1','Linh đến thư viện để mượn một cuốn sách.

Mục đích đến thư viện là gì?','["Tìm việc","Mua vé","Mượn sách","Tham dự cuộc họp"]',2),
(15,'A2','“lịch hẹn” có nghĩa là gì trong tiếng Anh?','["sustainable","hello","responsibility","appointment"]',3),
(15,'A2','Hôm qua, tôi ___ đến bảo tàng.','["đã","sẽ","sắp","hãy"]',0),
(15,'A2','Buổi dã ngoại dự kiến vào thứ Bảy được chuyển sang Chủ nhật vì mưa lớn.

Buổi dã ngoại được chuyển sang ngày nào?','["Thứ Bảy","Chủ nhật","Thứ Hai","Thứ Sáu"]',1),
(15,'B1','“trách nhiệm” có nghĩa là gì trong tiếng Anh?','["appointment","hello","responsibility","sustainable"]',2),
(15,'B1','___ có thêm thời gian, tôi sẽ đọc nhiều hơn.','["Hoặc","Vì","Nhưng","Nếu"]',3),
(15,'B1','Khóa học có mười buổi. Mai nghỉ hai buổi và tham dự tất cả các buổi còn lại.

Mai đã tham gia bao nhiêu buổi học?','["8 buổi","2 buổi","10 buổi","12 buổi"]',0),
(15,'B2','“bền vững” có nghĩa là gì trong tiếng Anh?','["hello","sustainable","appointment","responsibility"]',1),
(15,'B2','___ trời mưa, chúng tôi vẫn khởi hành.','["Do đó","Bởi vì","Mặc dù","Để mà"]',2),
(15,'B2','Dù có nhiều người tham gia, nghiên cứu chỉ khảo sát một thành phố; kết quả vì vậy không thể tự động áp dụng cho mọi địa phương.

Hạn chế chính của nghiên cứu là gì?','["Kết quả luôn áp dụng toàn cầu","Không có người tham gia","Đã khảo sát mọi nơi","Mẫu chỉ ở một thành phố, khó khái quát cho mọi nơi"]',3),
(15,'C1','“sắc thái” có nghĩa là gì trong tiếng Anh?','["nuance","hello","appointment","responsibility"]',0),
(15,'C1','Anh ấy nói ___ đã biết hết mọi chuyện.','["bởi vì","như thể","cho nên","nhằm để"]',1),
(15,'C1','Tác giả ủng hộ sự linh hoạt của làm việc từ xa, với điều kiện quyền riêng tư và khả năng tiếp cận thông tin bình đẳng được bảo đảm.

Quan điểm của tác giả về làm việc từ xa là gì?','["Phản đối hoàn toàn","Ủng hộ bất kể quyền riêng tư","Ủng hộ có điều kiện về riêng tư và tiếp cận thông tin","Chỉ đề cập lương thưởng"]',2),
(15,'C2','“nghịch lý” có nghĩa là gì trong tiếng Anh?','["responsibility","hello","appointment","paradox"]',3),
(15,'C2','___ số liệu được thu thập kỹ lưỡng, kết luận vẫn cần được kiểm chứng độc lập.','["Dẫu","Bởi vì","Để","Do đó"]',0),
(15,'C2','Không tìm thấy bằng chứng ủng hộ một nhận định chưa đủ để chứng minh nhận định ấy sai; điều đó cũng có thể phản ánh giới hạn của quá trình khảo sát.

Có thể rút ra nhận định nào?','["Không có bằng chứng thì chắc chắn sai","Thiếu bằng chứng chưa đủ chứng minh nhận định sai","Mọi nhận định đều đúng","Không cần xem xét phương pháp nghiên cứu"]',1),
(16,'A1','“merhaba” có nghĩa là gì?','["xin chào","lịch hẹn","trách nhiệm","bền vững"]',0),
(16,'A1','Ben bir ___. (Tôi là sinh viên)','["öğrencisin","öğrenciyim","öğrenciye","öğrencinin"]',1),
(16,'A1','Linh kitap ödünç almak için kütüphaneye gidiyor.

Mục đích đến thư viện là gì?','["Tìm việc","Mua vé","Mượn sách","Tham dự cuộc họp"]',2),
(16,'A2','“randevu” có nghĩa là gì?','["bền vững","xin chào","trách nhiệm","lịch hẹn"]',3),
(16,'A2','Dün müzeye ___.','["gittim","gideceğim","gidiyorum","git"]',0),
(16,'A2','Cumartesi yapılması planlanan piknik, şiddetli yağmur nedeniyle pazar gününe ertelendi.

Buổi dã ngoại được chuyển sang ngày nào?','["Thứ Bảy","Chủ nhật","Thứ Hai","Thứ Sáu"]',1),
(16,'B1','“sorumluluk” có nghĩa là gì?','["lịch hẹn","xin chào","trách nhiệm","bền vững"]',2),
(16,'B1','Zamanım olsaydı daha çok ___.','["oku","okuyacağım","okuyorum","okurdum"]',3),
(16,'B1','Kursta on ders vardı. Mai iki derse katılmadı ve diğer derslerin hepsine katıldı.

Mai đã tham gia bao nhiêu buổi học?','["8 buổi","2 buổi","10 buổi","12 buổi"]',0),
(16,'B2','“sürdürülebilir” có nghĩa là gì?','["xin chào","bền vững","lịch hẹn","trách nhiệm"]',1),
(16,'B2','Yağmur yağmasına ___ yola çıktık.','["için","çünkü","rağmen","dolayı"]',2),
(16,'B2','Katılımcı sayısı yüksek olsa da hepsi aynı şehirden seçildiği için sonuçlar tüm bölgelere kendiliğinden genellenemez.

Hạn chế chính của nghiên cứu là gì?','["Kết quả luôn áp dụng toàn cầu","Không có người tham gia","Đã khảo sát mọi nơi","Mẫu chỉ ở một thành phố, khó khái quát cho mọi nơi"]',3),
(16,'C1','“nüans” có nghĩa là gì?','["sắc thái / khác biệt tinh tế","xin chào","lịch hẹn","trách nhiệm"]',0),
(16,'C1','Her şeyi biliyor___ konuştu.','["mak için","muş gibi","duğu için","dıktan sonra"]',1),
(16,'C1','Yazar, mahremiyetin korunması ve bilgiye eşit erişimin sağlanması koşuluyla uzaktan çalışmanın esnekliğini destekliyor.

Quan điểm của tác giả về làm việc từ xa là gì?','["Phản đối hoàn toàn","Ủng hộ bất kể quyền riêng tư","Ủng hộ có điều kiện về riêng tư và tiếp cận thông tin","Chỉ đề cập lương thưởng"]',2),
(16,'C2','“paradoks” có nghĩa là gì?','["trách nhiệm","xin chào","lịch hẹn","nghịch lý"]',3),
(16,'C2','Veriler ne kadar ayrıntılı ___ olsun, sonuçlar bağımsız olarak sınanmalıdır.','["olursa","olacak","oldu","olmak"]',0),
(16,'C2','Bir iddiayı destekleyen kanıtın bulunmaması, o iddianın yanlış olduğunu zorunlu olarak göstermez; mevcut araştırmanın sınırlarını da yansıtabilir.

Có thể rút ra nhận định nào?','["Không có bằng chứng thì chắc chắn sai","Thiếu bằng chứng chưa đủ chứng minh nhận định sai","Mọi nhận định đều đúng","Không cần xem xét phương pháp nghiên cứu"]',1);
