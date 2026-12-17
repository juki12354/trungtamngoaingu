-- Dữ liệu minh họa từ bộ dữ liệu mẫu Vinh Languages, không dùng tài khoản hay giao dịch trên Render.

DECLARE @today date = CAST(DATEADD(hour,7,SYSUTCDATETIME()) AS date);

SET IDENTITY_INSERT dbo.tb_Menu ON;

INSERT INTO dbo.tb_Menu ([Id],[Title],[Url],[ParentId],[SortOrder],[IsActive]) VALUES
(1,N'Trang chủ',N'/',NULL,1,1),
(2,N'Giới thiệu',N'/gioi-thieu',NULL,2,1),
(3,N'Khóa học',N'/khoa-hoc',NULL,3,1),
(4,N'Giáo viên',N'/giao-vien',NULL,4,1),
(5,N'Lịch khai giảng',N'/lich-khai-giang',NULL,5,1),
(6,N'Tin tức',N'/tin-tuc',NULL,6,1),
(7,N'Liên hệ',N'/lien-he',NULL,7,1),
(8,N'Kiểm tra trình độ',N'/kiem-tra',3,1,1),
(9,N'Đăng ký lớp',N'/dang-ky',3,2,1);

SET IDENTITY_INSERT dbo.tb_Menu OFF;

SET IDENTITY_INSERT dbo.tb_Account ON;

INSERT INTO dbo.tb_Account ([Id],[FullName],[Email],[Phone],[PasswordHash],[Role],[IsActive],[CreatedAt]) VALUES
(1,N'Ban đào tạo',N'admin@vinh.local',N'',N'',N'Admin',0,SYSUTCDATETIME());

SET IDENTITY_INSERT dbo.tb_Account OFF;

SET IDENTITY_INSERT dbo.tb_Category ON;

INSERT INTO dbo.tb_Category ([Id],[Name],[Code]) VALUES
(1,N'Tiếng Anh',N'en'),
(2,N'Tiếng Trung',N'zh'),
(3,N'Tiếng Hàn',N'ko'),
(4,N'Tiếng Nhật',N'ja'),
(5,N'Tiếng Pháp',N'fr'),
(6,N'Tiếng Đức',N'de'),
(7,N'Tiếng Ý',N'it'),
(8,N'Tiếng Tây Ban Nha',N'es'),
(9,N'Tiếng Bồ Đào Nha',N'pt'),
(10,N'Tiếng Nga',N'ru'),
(11,N'Tiếng Ả Rập',N'ar'),
(12,N'Tiếng Hindi',N'hi'),
(13,N'Tiếng Thái',N'th'),
(14,N'Tiếng Indonesia',N'id'),
(15,N'Tiếng Việt',N'vi'),
(16,N'Tiếng Thổ Nhĩ Kỳ',N'tr');

SET IDENTITY_INSERT dbo.tb_Category OFF;

SET IDENTITY_INSERT dbo.tb_Teacher ON;

INSERT INTO dbo.tb_Teacher ([Id],[Name],[Image],[Bio],[Degree],[Achievements],[Experience]) VALUES
(1,N'Nguyễn Minh Anh',N'/images/teacher1.jpg',N'Cô Minh Anh tin rằng mỗi học viên đều có một cách học riêng. Các buổi học của cô kết hợp tư duy phản biện với những hoạt động thực hành gần gũi.',N'Thạc sĩ TESOL · IELTS 8.5',N'IELTS Academic 8.5
Biên soạn lộ trình IELTS Foundation gồm 24 buổi
Phụ trách chuyên đề phản hồi bài viết và luyện Speaking tại trung tâm',8),
(2,N'David Wilson',N'/images/teacher2.jpg',N'Thầy David tạo ra một không gian học cởi mở, nơi mọi câu hỏi đều được chào đón. Thầy chú trọng phát âm và khả năng sử dụng tiếng Anh thực tế.',N'CELTA · University of Leeds',N'Chứng chỉ giảng dạy tiếng Anh CELTA
Thiết kế bộ tình huống giao tiếp dành cho người đi làm
Điều phối câu lạc bộ English Speaking Club',10),
(3,N'Trần Thảo Linh',N'/images/teacher3.jpg',N'Cô Linh mang những câu chuyện, trò chơi và dự án sáng tạo vào lớp học, giúp các bạn nhỏ học tiếng Anh với sự tò mò và niềm vui.',N'Cử nhân Sư phạm Anh · TESOL',N'Chứng chỉ TESOL
Xây dựng bộ hoạt động học qua truyện và trò chơi cho trẻ 6–11 tuổi
Hướng dẫn dự án thuyết trình My Green School cho học viên thiếu niên',6),
(4,N'Lê Hoàng Nam',N'/images/teacher4.svg',N'Thầy Nam giúp học viên xây nền tảng đọc hiểu, lập dàn ý và viết bài có dẫn chứng. Mỗi buổi học có bài luyện tập ngắn và phản hồi cụ thể để học viên tự theo dõi tiến bộ.',N'Cử nhân Ngôn ngữ Anh · IELTS 8.0',N'IELTS Academic 8.0
Biên soạn bộ chuyên đề IELTS Writing Task 1 và Task 2
Phụ trách workshop lập kế hoạch tự học IELTS cho sinh viên',7),
(5,N'Phạm Thu Hà',N'/images/teacher5.svg',N'Cô Hà chú trọng phát âm dễ hiểu và phản xạ trong tình huống đời sống. Học viên được luyện nói theo cặp, ghi âm và nhận góp ý trong không khí thân thiện.',N'Cử nhân Ngôn ngữ Anh · CELTA',N'Chứng chỉ giảng dạy CELTA
Xây dựng bộ học liệu phát âm và nối âm cho người Việt
Tổ chức chuỗi hoạt động giao tiếp English in Daily Life',6),
(6,N'Nguyễn Mai Chi',N'/images/teacher6.svg',N'Cô Chi kết hợp vận động, bài hát và kể chuyện để trẻ làm quen tiếng Anh tự nhiên. Cô ưu tiên sự tự tin và tạo cơ hội để mỗi bạn nhỏ đều được tham gia.',N'Cử nhân Sư phạm Anh · TESOL',N'Chứng chỉ TESOL
Thiết kế bộ trò chơi từ vựng cho chương trình Kids English
Hướng dẫn hoạt động kể chuyện tiếng Anh Storytelling Day',5),
(7,N'Trần Gia Bảo',N'/images/teacher7.svg',N'Thầy Bảo đồng hành cùng học sinh ở phần ngữ pháp học đường và kỹ năng trình bày ý tưởng. Các dự án nhóm giúp học viên ứng dụng tiếng Anh vào chủ đề gần gũi.',N'Cử nhân Sư phạm Anh · IELTS 8.0',N'IELTS Academic 8.0
Xây dựng chuyên đề thuyết trình bằng tiếng Anh cho học sinh 12–15 tuổi
Hướng dẫn câu lạc bộ tranh biện tiếng Anh tại trung tâm',5),
(8,N'Đặng Ngọc Lan',N'/images/teacher8.svg',N'Cô Lan chia nhỏ kiến thức và hướng dẫn từng bước cho người bắt đầu lại. Bài học kết hợp phát âm, mẫu câu ngắn và ôn tập có hệ thống để học viên dễ duy trì thói quen.',N'Cử nhân Ngôn ngữ Anh · TESOL',N'Chứng chỉ TESOL
Biên soạn chương trình tiếng Anh căn bản 16 buổi
Phát triển bộ bài tập ôn phát âm và ngữ pháp nền tảng',4),
(9,N'Võ Quốc Huy',N'/images/teacher9.svg',N'Thầy Huy hướng dẫn sử dụng tiếng Anh trong email, cuộc họp và phỏng vấn. Lớp học tập trung vào các tình huống công việc và cách diễn đạt rõ ràng, lịch sự.',N'Cử nhân Tiếng Anh thương mại · TOEIC 980',N'TOEIC Listening & Reading 980/990
Thiết kế bộ tình huống viết email và họp bằng tiếng Anh
Phụ trách chuyên đề phỏng vấn tiếng Anh cho sinh viên mới tốt nghiệp',9),
(10,N'Lưu Minh Châu',N'/images/teacher4.svg',N'Giáo viên tiếng trung đồng hành cùng người mới bắt đầu. Bài học kết hợp luyện phát âm, hoạt động theo cặp và phản hồi cá nhân. Hồ sơ minh họa cho đồ án.',N'Cử nhân Ngôn ngữ Trung',N'Biên soạn học liệu tiếng trung nhập môn
Thiết kế bộ hội thoại theo tình huống đời sống
Phụ trách câu lạc bộ giao tiếp và hoạt động tìm hiểu văn hóa',5),
(11,N'Nguyễn Hà Yến',N'/images/teacher5.svg',N'Giáo viên tiếng hàn đồng hành cùng người mới bắt đầu. Bài học kết hợp luyện phát âm, hoạt động theo cặp và phản hồi cá nhân. Hồ sơ minh họa cho đồ án.',N'Cử nhân Ngôn ngữ Hàn',N'Biên soạn học liệu tiếng hàn nhập môn
Thiết kế bộ hội thoại theo tình huống đời sống
Phụ trách câu lạc bộ giao tiếp và hoạt động tìm hiểu văn hóa',6),
(12,N'Phạm Nhật Minh',N'/images/teacher6.svg',N'Giáo viên tiếng nhật đồng hành cùng người mới bắt đầu. Bài học kết hợp luyện phát âm, hoạt động theo cặp và phản hồi cá nhân. Hồ sơ minh họa cho đồ án.',N'Cử nhân Ngôn ngữ Nhật',N'Biên soạn học liệu tiếng nhật nhập môn
Thiết kế bộ hội thoại theo tình huống đời sống
Phụ trách câu lạc bộ giao tiếp và hoạt động tìm hiểu văn hóa',7),
(13,N'Lê Thanh Trúc',N'/images/teacher7.svg',N'Giáo viên tiếng pháp đồng hành cùng người mới bắt đầu. Bài học kết hợp luyện phát âm, hoạt động theo cặp và phản hồi cá nhân. Hồ sơ minh họa cho đồ án.',N'Thạc sĩ Giảng dạy tiếng Pháp',N'Biên soạn học liệu tiếng pháp nhập môn
Thiết kế bộ hội thoại theo tình huống đời sống
Phụ trách câu lạc bộ giao tiếp và hoạt động tìm hiểu văn hóa',8),
(14,N'Trần Đức Khang',N'/images/teacher8.svg',N'Giáo viên tiếng đức đồng hành cùng người mới bắt đầu. Bài học kết hợp luyện phát âm, hoạt động theo cặp và phản hồi cá nhân. Hồ sơ minh họa cho đồ án.',N'Cử nhân Ngôn ngữ Đức',N'Biên soạn học liệu tiếng đức nhập môn
Thiết kế bộ hội thoại theo tình huống đời sống
Phụ trách câu lạc bộ giao tiếp và hoạt động tìm hiểu văn hóa',9),
(15,N'Nguyễn Ý Nhi',N'/images/teacher9.svg',N'Giáo viên tiếng ý đồng hành cùng người mới bắt đầu. Bài học kết hợp luyện phát âm, hoạt động theo cặp và phản hồi cá nhân. Hồ sơ minh họa cho đồ án.',N'Cử nhân Ngôn ngữ Ý',N'Biên soạn học liệu tiếng ý nhập môn
Thiết kế bộ hội thoại theo tình huống đời sống
Phụ trách câu lạc bộ giao tiếp và hoạt động tìm hiểu văn hóa',5),
(16,N'Vũ Hoàng Mai',N'/images/teacher4.svg',N'Giáo viên tiếng tây ban nha đồng hành cùng người mới bắt đầu. Bài học kết hợp luyện phát âm, hoạt động theo cặp và phản hồi cá nhân. Hồ sơ minh họa cho đồ án.',N'Cử nhân Ngôn ngữ Tây Ban Nha',N'Biên soạn học liệu tiếng tây ban nha nhập môn
Thiết kế bộ hội thoại theo tình huống đời sống
Phụ trách câu lạc bộ giao tiếp và hoạt động tìm hiểu văn hóa',6),
(17,N'Đỗ Minh Tâm',N'/images/teacher5.svg',N'Giáo viên tiếng bồ đào nha đồng hành cùng người mới bắt đầu. Bài học kết hợp luyện phát âm, hoạt động theo cặp và phản hồi cá nhân. Hồ sơ minh họa cho đồ án.',N'Cử nhân Ngôn ngữ Bồ Đào Nha',N'Biên soạn học liệu tiếng bồ đào nha nhập môn
Thiết kế bộ hội thoại theo tình huống đời sống
Phụ trách câu lạc bộ giao tiếp và hoạt động tìm hiểu văn hóa',7),
(18,N'Bùi Ngọc Ánh',N'/images/teacher6.svg',N'Giáo viên tiếng nga đồng hành cùng người mới bắt đầu. Bài học kết hợp luyện phát âm, hoạt động theo cặp và phản hồi cá nhân. Hồ sơ minh họa cho đồ án.',N'Cử nhân Ngôn ngữ Nga',N'Biên soạn học liệu tiếng nga nhập môn
Thiết kế bộ hội thoại theo tình huống đời sống
Phụ trách câu lạc bộ giao tiếp và hoạt động tìm hiểu văn hóa',8),
(19,N'Hoàng Minh Quân',N'/images/teacher7.svg',N'Giáo viên tiếng ả rập đồng hành cùng người mới bắt đầu. Bài học kết hợp luyện phát âm, hoạt động theo cặp và phản hồi cá nhân. Hồ sơ minh họa cho đồ án.',N'Cử nhân Ngôn ngữ Ả Rập',N'Biên soạn học liệu tiếng ả rập nhập môn
Thiết kế bộ hội thoại theo tình huống đời sống
Phụ trách câu lạc bộ giao tiếp và hoạt động tìm hiểu văn hóa',9),
(20,N'Nguyễn An Bình',N'/images/teacher8.svg',N'Giáo viên tiếng hindi đồng hành cùng người mới bắt đầu. Bài học kết hợp luyện phát âm, hoạt động theo cặp và phản hồi cá nhân. Hồ sơ minh họa cho đồ án.',N'Cử nhân Ngôn ngữ Hindi',N'Biên soạn học liệu tiếng hindi nhập môn
Thiết kế bộ hội thoại theo tình huống đời sống
Phụ trách câu lạc bộ giao tiếp và hoạt động tìm hiểu văn hóa',5),
(21,N'Trịnh Thảo Vy',N'/images/teacher9.svg',N'Giáo viên tiếng thái đồng hành cùng người mới bắt đầu. Bài học kết hợp luyện phát âm, hoạt động theo cặp và phản hồi cá nhân. Hồ sơ minh họa cho đồ án.',N'Cử nhân Ngôn ngữ Thái',N'Biên soạn học liệu tiếng thái nhập môn
Thiết kế bộ hội thoại theo tình huống đời sống
Phụ trách câu lạc bộ giao tiếp và hoạt động tìm hiểu văn hóa',6),
(22,N'Phan Gia Hân',N'/images/teacher4.svg',N'Giáo viên tiếng indonesia đồng hành cùng người mới bắt đầu. Bài học kết hợp luyện phát âm, hoạt động theo cặp và phản hồi cá nhân. Hồ sơ minh họa cho đồ án.',N'Cử nhân Ngôn ngữ Indonesia',N'Biên soạn học liệu tiếng indonesia nhập môn
Thiết kế bộ hội thoại theo tình huống đời sống
Phụ trách câu lạc bộ giao tiếp và hoạt động tìm hiểu văn hóa',7),
(23,N'Đặng Khánh Hòa',N'/images/teacher5.svg',N'Giáo viên tiếng việt đồng hành cùng người mới bắt đầu. Bài học kết hợp luyện phát âm, hoạt động theo cặp và phản hồi cá nhân. Hồ sơ minh họa cho đồ án.',N'Thạc sĩ Việt Nam học',N'Biên soạn học liệu tiếng việt nhập môn
Thiết kế bộ hội thoại theo tình huống đời sống
Phụ trách câu lạc bộ giao tiếp và hoạt động tìm hiểu văn hóa',8),
(24,N'Trần Tuấn Kiệt',N'/images/teacher6.svg',N'Giáo viên tiếng thổ nhĩ kỳ đồng hành cùng người mới bắt đầu. Bài học kết hợp luyện phát âm, hoạt động theo cặp và phản hồi cá nhân. Hồ sơ minh họa cho đồ án.',N'Cử nhân Ngôn ngữ Thổ Nhĩ Kỳ',N'Biên soạn học liệu tiếng thổ nhĩ kỳ nhập môn
Thiết kế bộ hội thoại theo tình huống đời sống
Phụ trách câu lạc bộ giao tiếp và hoạt động tìm hiểu văn hóa',9);

SET IDENTITY_INSERT dbo.tb_Teacher OFF;

SET IDENTITY_INSERT dbo.tb_Course ON;

INSERT INTO dbo.tb_Course ([Id],[Name],[CategoryId],[TeacherId],[Level],[Duration],[Lessons],[Tuition],[Image],[Description],[Details],[IsActive],[IsFeatured],[CreatedAt]) VALUES
(1,N'IELTS Foundation',1,1,N'A2 – B1',12,24,3500000,N'/images/ielts.jpg',N'Xây nền tảng vững chắc, chinh phục mục tiêu IELTS đầu tiên. Phát triển đồng đều bốn kỹ năng với lộ trình cá nhân và phản hồi sau mỗi buổi học.',N'<p>Tuần 1: Present simple &amp; present continuous. Viết một đoạn 100 từ giới thiệu bản thân.</p><p>Tuần 2: Đọc một bài báo ngắn, ghi lại 10 từ mới và đặt câu.</p><p>Tuần 3: Luyện mô tả biểu đồ đường và cách diễn đạt xu hướng.</p>',1,1,DATEADD(day,-100,@today)),
(2,N'Tiếng Anh giao tiếp',1,2,N'A2 – B1',10,20,2800000,N'/images/adults.jpg',N'Tự tin mở lời trong những tình huống đời thường. Học qua thảo luận, đóng vai và các dự án thực tế trong một lớp học luôn khuyến khích bạn lên tiếng.',N'<p>Chủ đề 1: Introduce yourself.</p><p>Chủ đề 2: Ordering food — thực hành hội thoại với bạn học.</p><p>Chủ đề 3: Giving directions — mô tả đường từ nhà đến trường.</p>',1,1,DATEADD(day,-99,@today)),
(3,N'Tiếng Anh trẻ em',1,3,N'Pre-A1 – A1',12,24,3200000,N'/images/kids.jpg',N'Nuôi dưỡng niềm yêu thích tiếng Anh qua câu chuyện, trò chơi và hoạt động sáng tạo. Giúp con tự tin khám phá thế giới theo cách của riêng mình.',N'<p>Ôn tập từ vựng: colors, animals, family.</p><p>Vẽ gia đình và giới thiệu từng thành viên bằng tiếng Anh.</p>',1,1,DATEADD(day,-98,@today)),
(4,N'Tiếng Anh thiếu niên',1,3,N'A1 – B1',12,24,3300000,N'/images/teens.jpg',N'Phát triển tư duy, kỹ năng thuyết trình và sự tự tin. Chương trình kết hợp kiến thức học đường với những dự án gần gũi với tuổi teen.',N'<p>Dự án: My green school. Chuẩn bị bài thuyết trình 3 phút về một ý tưởng bảo vệ môi trường.</p>',1,0,DATEADD(day,-97,@today)),
(5,N'Tiếng Anh căn bản',1,1,N'A1',8,16,2200000,N'/images/basics.jpg',N'Bắt đầu lại từ những điều đơn giản nhất. Nắm chắc phát âm, từ vựng và ngữ pháp thiết yếu với tốc độ học vừa sức và sự hỗ trợ sát sao.',N'<p>Học bảng phiên âm cơ bản.</p><p>Ôn động từ to be; viết 10 câu với I am, You are, She is.</p>',1,0,DATEADD(day,-96,@today)),
(6,N'English for Work',1,2,N'B1 – B2',10,20,3800000,N'/images/work.jpg',N'Để tiếng Anh trở thành lợi thế nghề nghiệp. Thực hành viết email, phỏng vấn, thuyết trình và làm việc cùng đồng nghiệp quốc tế.',N'<p>Viết email ứng tuyển 150 từ.</p><p>Chuẩn bị câu trả lời: Tell me about yourself.</p><p>Thực hành cách lên lịch họp qua email.</p>',1,0,DATEADD(day,-95,@today)),
(7,N'TOEIC 650+',1,9,N'A2 – B1',12,24,3600000,N'/images/work.jpg',N'Củng cố ngữ pháp, từ vựng công sở và kỹ năng nghe, đọc theo định dạng TOEIC Listening & Reading. Mục tiêu 650+ được điều chỉnh sau kiểm tra đầu vào, không phải cam kết điểm thi.',N'<p>Tuần 1–4: ngữ pháp nền tảng và từ vựng công sở.</p><p>Tuần 5–8: luyện nghe hội thoại, đọc email và thông báo.</p><p>Tuần 9–12: luyện đề theo thời gian và phân tích lỗi.</p>',1,0,DATEADD(day,-94,@today)),
(8,N'Tiếng Trung nhập môn',2,10,N'HSK 1',12,24,2600000,N'/images/language-zh.svg',N'Làm quen âm, chữ viết và từ vựng tiếng trung. Xây nền tảng nghe, nói, đọc, viết qua các chủ đề gần gũi, dành cho người bắt đầu từ đầu.',N'<p>Tuần 1–4: Phát âm, chữ viết và lời chào 你好.</p><p>Tuần 5–8: Gia đình, số đếm, thời gian và sinh hoạt.</p><p>Tuần 9–12: Hội thoại thực tế, ôn tập và dự án cuối khóa.</p>',1,1,DATEADD(day,-93,@today)),
(9,N'Tiếng Trung giao tiếp',2,10,N'HSK 2',12,24,3000000,N'/images/language-zh.svg',N'Thực hành tiếng trung trong giới thiệu bản thân, mua sắm, du lịch và công việc. Luyện nghe nói theo cặp, học mẫu câu và nhận phản hồi sau mỗi buổi.',N'<p>Tuần 1–4: Phát âm, chữ viết và lời chào 你好.</p><p>Tuần 5–8: Gia đình, số đếm, thời gian và sinh hoạt.</p><p>Tuần 9–12: Hội thoại thực tế, ôn tập và dự án cuối khóa.</p>',1,0,DATEADD(day,-92,@today)),
(10,N'Tiếng Hàn nhập môn',3,11,N'TOPIK 1',12,24,2800000,N'/images/language-ko.svg',N'Làm quen âm, chữ viết và từ vựng tiếng hàn. Xây nền tảng nghe, nói, đọc, viết qua các chủ đề gần gũi, dành cho người bắt đầu từ đầu.',N'<p>Tuần 1–4: Phát âm, chữ viết và lời chào 안녕하세요.</p><p>Tuần 5–8: Gia đình, số đếm, thời gian và sinh hoạt.</p><p>Tuần 9–12: Hội thoại thực tế, ôn tập và dự án cuối khóa.</p>',1,0,DATEADD(day,-91,@today)),
(11,N'Tiếng Hàn giao tiếp',3,11,N'TOPIK 2',12,24,3200000,N'/images/language-ko.svg',N'Thực hành tiếng hàn trong giới thiệu bản thân, mua sắm, du lịch và công việc. Luyện nghe nói theo cặp, học mẫu câu và nhận phản hồi sau mỗi buổi.',N'<p>Tuần 1–4: Phát âm, chữ viết và lời chào 안녕하세요.</p><p>Tuần 5–8: Gia đình, số đếm, thời gian và sinh hoạt.</p><p>Tuần 9–12: Hội thoại thực tế, ôn tập và dự án cuối khóa.</p>',1,0,DATEADD(day,-90,@today)),
(12,N'Tiếng Nhật nhập môn',4,12,N'N5',12,24,3000000,N'/images/language-ja.svg',N'Làm quen âm, chữ viết và từ vựng tiếng nhật. Xây nền tảng nghe, nói, đọc, viết qua các chủ đề gần gũi, dành cho người bắt đầu từ đầu.',N'<p>Tuần 1–4: Phát âm, chữ viết và lời chào こんにちは.</p><p>Tuần 5–8: Gia đình, số đếm, thời gian và sinh hoạt.</p><p>Tuần 9–12: Hội thoại thực tế, ôn tập và dự án cuối khóa.</p>',1,0,DATEADD(day,-89,@today)),
(13,N'Tiếng Nhật giao tiếp',4,12,N'N4',12,24,3400000,N'/images/language-ja.svg',N'Thực hành tiếng nhật trong giới thiệu bản thân, mua sắm, du lịch và công việc. Luyện nghe nói theo cặp, học mẫu câu và nhận phản hồi sau mỗi buổi.',N'<p>Tuần 1–4: Phát âm, chữ viết và lời chào こんにちは.</p><p>Tuần 5–8: Gia đình, số đếm, thời gian và sinh hoạt.</p><p>Tuần 9–12: Hội thoại thực tế, ôn tập và dự án cuối khóa.</p>',1,0,DATEADD(day,-88,@today)),
(14,N'Tiếng Pháp nhập môn',5,13,N'A1',12,24,3200000,N'/images/language-fr.svg',N'Làm quen âm, chữ viết và từ vựng tiếng pháp. Xây nền tảng nghe, nói, đọc, viết qua các chủ đề gần gũi, dành cho người bắt đầu từ đầu.',N'<p>Tuần 1–4: Phát âm, chữ viết và lời chào Bonjour.</p><p>Tuần 5–8: Gia đình, số đếm, thời gian và sinh hoạt.</p><p>Tuần 9–12: Hội thoại thực tế, ôn tập và dự án cuối khóa.</p>',1,0,DATEADD(day,-87,@today)),
(15,N'Tiếng Pháp giao tiếp',5,13,N'A2',12,24,3600000,N'/images/language-fr.svg',N'Thực hành tiếng pháp trong giới thiệu bản thân, mua sắm, du lịch và công việc. Luyện nghe nói theo cặp, học mẫu câu và nhận phản hồi sau mỗi buổi.',N'<p>Tuần 1–4: Phát âm, chữ viết và lời chào Bonjour.</p><p>Tuần 5–8: Gia đình, số đếm, thời gian và sinh hoạt.</p><p>Tuần 9–12: Hội thoại thực tế, ôn tập và dự án cuối khóa.</p>',1,1,DATEADD(day,-86,@today)),
(16,N'Tiếng Đức nhập môn',6,14,N'A1',12,24,3400000,N'/images/language-de.svg',N'Làm quen âm, chữ viết và từ vựng tiếng đức. Xây nền tảng nghe, nói, đọc, viết qua các chủ đề gần gũi, dành cho người bắt đầu từ đầu.',N'<p>Tuần 1–4: Phát âm, chữ viết và lời chào Hallo.</p><p>Tuần 5–8: Gia đình, số đếm, thời gian và sinh hoạt.</p><p>Tuần 9–12: Hội thoại thực tế, ôn tập và dự án cuối khóa.</p>',1,0,DATEADD(day,-85,@today)),
(17,N'Tiếng Đức giao tiếp',6,14,N'A2',12,24,3800000,N'/images/language-de.svg',N'Thực hành tiếng đức trong giới thiệu bản thân, mua sắm, du lịch và công việc. Luyện nghe nói theo cặp, học mẫu câu và nhận phản hồi sau mỗi buổi.',N'<p>Tuần 1–4: Phát âm, chữ viết và lời chào Hallo.</p><p>Tuần 5–8: Gia đình, số đếm, thời gian và sinh hoạt.</p><p>Tuần 9–12: Hội thoại thực tế, ôn tập và dự án cuối khóa.</p>',1,0,DATEADD(day,-84,@today)),
(18,N'Tiếng Ý nhập môn',7,15,N'A1',12,24,2600000,N'/images/language-it.svg',N'Làm quen âm, chữ viết và từ vựng tiếng ý. Xây nền tảng nghe, nói, đọc, viết qua các chủ đề gần gũi, dành cho người bắt đầu từ đầu.',N'<p>Tuần 1–4: Phát âm, chữ viết và lời chào Ciao.</p><p>Tuần 5–8: Gia đình, số đếm, thời gian và sinh hoạt.</p><p>Tuần 9–12: Hội thoại thực tế, ôn tập và dự án cuối khóa.</p>',1,0,DATEADD(day,-83,@today)),
(19,N'Tiếng Ý giao tiếp',7,15,N'A2',12,24,3000000,N'/images/language-it.svg',N'Thực hành tiếng ý trong giới thiệu bản thân, mua sắm, du lịch và công việc. Luyện nghe nói theo cặp, học mẫu câu và nhận phản hồi sau mỗi buổi.',N'<p>Tuần 1–4: Phát âm, chữ viết và lời chào Ciao.</p><p>Tuần 5–8: Gia đình, số đếm, thời gian và sinh hoạt.</p><p>Tuần 9–12: Hội thoại thực tế, ôn tập và dự án cuối khóa.</p>',1,0,DATEADD(day,-82,@today)),
(20,N'Tiếng Tây Ban Nha nhập môn',8,16,N'A1',12,24,2800000,N'/images/language-es.svg',N'Làm quen âm, chữ viết và từ vựng tiếng tây ban nha. Xây nền tảng nghe, nói, đọc, viết qua các chủ đề gần gũi, dành cho người bắt đầu từ đầu.',N'<p>Tuần 1–4: Phát âm, chữ viết và lời chào Hola.</p><p>Tuần 5–8: Gia đình, số đếm, thời gian và sinh hoạt.</p><p>Tuần 9–12: Hội thoại thực tế, ôn tập và dự án cuối khóa.</p>',1,0,DATEADD(day,-81,@today)),
(21,N'Tiếng Tây Ban Nha giao tiếp',8,16,N'A2',12,24,3200000,N'/images/language-es.svg',N'Thực hành tiếng tây ban nha trong giới thiệu bản thân, mua sắm, du lịch và công việc. Luyện nghe nói theo cặp, học mẫu câu và nhận phản hồi sau mỗi buổi.',N'<p>Tuần 1–4: Phát âm, chữ viết và lời chào Hola.</p><p>Tuần 5–8: Gia đình, số đếm, thời gian và sinh hoạt.</p><p>Tuần 9–12: Hội thoại thực tế, ôn tập và dự án cuối khóa.</p>',1,1,DATEADD(day,-80,@today)),
(22,N'Tiếng Bồ Đào Nha nhập môn',9,17,N'A1',12,24,3000000,N'/images/language-pt.svg',N'Làm quen âm, chữ viết và từ vựng tiếng bồ đào nha. Xây nền tảng nghe, nói, đọc, viết qua các chủ đề gần gũi, dành cho người bắt đầu từ đầu.',N'<p>Tuần 1–4: Phát âm, chữ viết và lời chào Olá.</p><p>Tuần 5–8: Gia đình, số đếm, thời gian và sinh hoạt.</p><p>Tuần 9–12: Hội thoại thực tế, ôn tập và dự án cuối khóa.</p>',1,0,DATEADD(day,-79,@today)),
(23,N'Tiếng Bồ Đào Nha giao tiếp',9,17,N'A2',12,24,3400000,N'/images/language-pt.svg',N'Thực hành tiếng bồ đào nha trong giới thiệu bản thân, mua sắm, du lịch và công việc. Luyện nghe nói theo cặp, học mẫu câu và nhận phản hồi sau mỗi buổi.',N'<p>Tuần 1–4: Phát âm, chữ viết và lời chào Olá.</p><p>Tuần 5–8: Gia đình, số đếm, thời gian và sinh hoạt.</p><p>Tuần 9–12: Hội thoại thực tế, ôn tập và dự án cuối khóa.</p>',1,0,DATEADD(day,-78,@today)),
(24,N'Tiếng Nga nhập môn',10,18,N'A1',12,24,3200000,N'/images/language-ru.svg',N'Làm quen âm, chữ viết và từ vựng tiếng nga. Xây nền tảng nghe, nói, đọc, viết qua các chủ đề gần gũi, dành cho người bắt đầu từ đầu.',N'<p>Tuần 1–4: Phát âm, chữ viết và lời chào Здравствуйте.</p><p>Tuần 5–8: Gia đình, số đếm, thời gian và sinh hoạt.</p><p>Tuần 9–12: Hội thoại thực tế, ôn tập và dự án cuối khóa.</p>',1,0,DATEADD(day,-77,@today)),
(25,N'Tiếng Nga giao tiếp',10,18,N'A2',12,24,3600000,N'/images/language-ru.svg',N'Thực hành tiếng nga trong giới thiệu bản thân, mua sắm, du lịch và công việc. Luyện nghe nói theo cặp, học mẫu câu và nhận phản hồi sau mỗi buổi.',N'<p>Tuần 1–4: Phát âm, chữ viết và lời chào Здравствуйте.</p><p>Tuần 5–8: Gia đình, số đếm, thời gian và sinh hoạt.</p><p>Tuần 9–12: Hội thoại thực tế, ôn tập và dự án cuối khóa.</p>',1,0,DATEADD(day,-76,@today)),
(26,N'Tiếng Ả Rập nhập môn',11,19,N'A1',12,24,3400000,N'/images/language-ar.svg',N'Làm quen âm, chữ viết và từ vựng tiếng ả rập. Xây nền tảng nghe, nói, đọc, viết qua các chủ đề gần gũi, dành cho người bắt đầu từ đầu.',N'<p>Tuần 1–4: Phát âm, chữ viết và lời chào مرحبا.</p><p>Tuần 5–8: Gia đình, số đếm, thời gian và sinh hoạt.</p><p>Tuần 9–12: Hội thoại thực tế, ôn tập và dự án cuối khóa.</p>',1,0,DATEADD(day,-75,@today)),
(27,N'Tiếng Ả Rập giao tiếp',11,19,N'A2',12,24,3800000,N'/images/language-ar.svg',N'Thực hành tiếng ả rập trong giới thiệu bản thân, mua sắm, du lịch và công việc. Luyện nghe nói theo cặp, học mẫu câu và nhận phản hồi sau mỗi buổi.',N'<p>Tuần 1–4: Phát âm, chữ viết và lời chào مرحبا.</p><p>Tuần 5–8: Gia đình, số đếm, thời gian và sinh hoạt.</p><p>Tuần 9–12: Hội thoại thực tế, ôn tập và dự án cuối khóa.</p>',1,0,DATEADD(day,-74,@today)),
(28,N'Tiếng Hindi nhập môn',12,20,N'A1',12,24,2600000,N'/images/language-hi.svg',N'Làm quen âm, chữ viết và từ vựng tiếng hindi. Xây nền tảng nghe, nói, đọc, viết qua các chủ đề gần gũi, dành cho người bắt đầu từ đầu.',N'<p>Tuần 1–4: Phát âm, chữ viết và lời chào नमस्ते.</p><p>Tuần 5–8: Gia đình, số đếm, thời gian và sinh hoạt.</p><p>Tuần 9–12: Hội thoại thực tế, ôn tập và dự án cuối khóa.</p>',1,0,DATEADD(day,-73,@today)),
(29,N'Tiếng Hindi giao tiếp',12,20,N'A2',12,24,3000000,N'/images/language-hi.svg',N'Thực hành tiếng hindi trong giới thiệu bản thân, mua sắm, du lịch và công việc. Luyện nghe nói theo cặp, học mẫu câu và nhận phản hồi sau mỗi buổi.',N'<p>Tuần 1–4: Phát âm, chữ viết và lời chào नमस्ते.</p><p>Tuần 5–8: Gia đình, số đếm, thời gian và sinh hoạt.</p><p>Tuần 9–12: Hội thoại thực tế, ôn tập và dự án cuối khóa.</p>',1,0,DATEADD(day,-72,@today)),
(30,N'Tiếng Thái nhập môn',13,21,N'A1',12,24,2800000,N'/images/language-th.svg',N'Làm quen âm, chữ viết và từ vựng tiếng thái. Xây nền tảng nghe, nói, đọc, viết qua các chủ đề gần gũi, dành cho người bắt đầu từ đầu.',N'<p>Tuần 1–4: Phát âm, chữ viết và lời chào สวัสดี.</p><p>Tuần 5–8: Gia đình, số đếm, thời gian và sinh hoạt.</p><p>Tuần 9–12: Hội thoại thực tế, ôn tập và dự án cuối khóa.</p>',1,0,DATEADD(day,-71,@today)),
(31,N'Tiếng Thái giao tiếp',13,21,N'A2',12,24,3200000,N'/images/language-th.svg',N'Thực hành tiếng thái trong giới thiệu bản thân, mua sắm, du lịch và công việc. Luyện nghe nói theo cặp, học mẫu câu và nhận phản hồi sau mỗi buổi.',N'<p>Tuần 1–4: Phát âm, chữ viết và lời chào สวัสดี.</p><p>Tuần 5–8: Gia đình, số đếm, thời gian và sinh hoạt.</p><p>Tuần 9–12: Hội thoại thực tế, ôn tập và dự án cuối khóa.</p>',1,0,DATEADD(day,-70,@today)),
(32,N'Tiếng Indonesia nhập môn',14,22,N'A1',12,24,3000000,N'/images/language-id.svg',N'Làm quen âm, chữ viết và từ vựng tiếng indonesia. Xây nền tảng nghe, nói, đọc, viết qua các chủ đề gần gũi, dành cho người bắt đầu từ đầu.',N'<p>Tuần 1–4: Phát âm, chữ viết và lời chào Halo.</p><p>Tuần 5–8: Gia đình, số đếm, thời gian và sinh hoạt.</p><p>Tuần 9–12: Hội thoại thực tế, ôn tập và dự án cuối khóa.</p>',1,0,DATEADD(day,-69,@today)),
(33,N'Tiếng Indonesia giao tiếp',14,22,N'A2',12,24,3400000,N'/images/language-id.svg',N'Thực hành tiếng indonesia trong giới thiệu bản thân, mua sắm, du lịch và công việc. Luyện nghe nói theo cặp, học mẫu câu và nhận phản hồi sau mỗi buổi.',N'<p>Tuần 1–4: Phát âm, chữ viết và lời chào Halo.</p><p>Tuần 5–8: Gia đình, số đếm, thời gian và sinh hoạt.</p><p>Tuần 9–12: Hội thoại thực tế, ôn tập và dự án cuối khóa.</p>',1,0,DATEADD(day,-68,@today)),
(34,N'Tiếng Việt nhập môn',15,23,N'A1',12,24,3200000,N'/images/language-vi.svg',N'Làm quen âm, chữ viết và từ vựng tiếng việt. Xây nền tảng nghe, nói, đọc, viết qua các chủ đề gần gũi, dành cho người bắt đầu từ đầu.',N'<p>Tuần 1–4: Phát âm, chữ viết và lời chào Xin chào.</p><p>Tuần 5–8: Gia đình, số đếm, thời gian và sinh hoạt.</p><p>Tuần 9–12: Hội thoại thực tế, ôn tập và dự án cuối khóa.</p>',1,0,DATEADD(day,-67,@today)),
(35,N'Tiếng Việt giao tiếp',15,23,N'A2',12,24,3600000,N'/images/language-vi.svg',N'Thực hành tiếng việt trong giới thiệu bản thân, mua sắm, du lịch và công việc. Luyện nghe nói theo cặp, học mẫu câu và nhận phản hồi sau mỗi buổi.',N'<p>Tuần 1–4: Phát âm, chữ viết và lời chào Xin chào.</p><p>Tuần 5–8: Gia đình, số đếm, thời gian và sinh hoạt.</p><p>Tuần 9–12: Hội thoại thực tế, ôn tập và dự án cuối khóa.</p>',1,0,DATEADD(day,-66,@today)),
(36,N'Tiếng Thổ Nhĩ Kỳ nhập môn',16,24,N'A1',12,24,3400000,N'/images/language-tr.svg',N'Làm quen âm, chữ viết và từ vựng tiếng thổ nhĩ kỳ. Xây nền tảng nghe, nói, đọc, viết qua các chủ đề gần gũi, dành cho người bắt đầu từ đầu.',N'<p>Tuần 1–4: Phát âm, chữ viết và lời chào Merhaba.</p><p>Tuần 5–8: Gia đình, số đếm, thời gian và sinh hoạt.</p><p>Tuần 9–12: Hội thoại thực tế, ôn tập và dự án cuối khóa.</p>',1,0,DATEADD(day,-65,@today)),
(37,N'Tiếng Thổ Nhĩ Kỳ giao tiếp',16,24,N'A2',12,24,3800000,N'/images/language-tr.svg',N'Thực hành tiếng thổ nhĩ kỳ trong giới thiệu bản thân, mua sắm, du lịch và công việc. Luyện nghe nói theo cặp, học mẫu câu và nhận phản hồi sau mỗi buổi.',N'<p>Tuần 1–4: Phát âm, chữ viết và lời chào Merhaba.</p><p>Tuần 5–8: Gia đình, số đếm, thời gian và sinh hoạt.</p><p>Tuần 9–12: Hội thoại thực tế, ôn tập và dự án cuối khóa.</p>',1,0,DATEADD(day,-64,@today)),
(38,N'Tiếng Anh C1',1,1,N'C1',12,24,3800000,N'/images/language-en.svg',N'Phân tích nội dung phức tạp, diễn đạt linh hoạt theo ngữ cảnh. Khóa tiếng anh hướng tới C1; cần trao đổi thêm với giáo viên khi xếp lớp.',N'<p>Nghe nói, từ vựng, ngữ pháp và đọc viết theo lộ trình C1.</p><p>Ôn tập theo chủ đề, thực hành và đánh giá cuối khóa.</p>',1,0,DATEADD(day,-63,@today)),
(39,N'Tiếng Anh C2',1,1,N'C2',12,24,4000000,N'/images/language-en.svg',N'Phân biệt sắc thái, tổng hợp và phản biện nội dung trừu tượng. Khóa tiếng anh hướng tới C2; cần trao đổi thêm với giáo viên khi xếp lớp.',N'<p>Nghe nói, từ vựng, ngữ pháp và đọc viết theo lộ trình C2.</p><p>Ôn tập theo chủ đề, thực hành và đánh giá cuối khóa.</p>',1,0,DATEADD(day,-62,@today)),
(40,N'Tiếng Trung HSK 3',2,10,N'HSK 3',12,24,3400000,N'/images/language-zh.svg',N'Xử lý tình huống quen thuộc, trình bày trải nghiệm và ý kiến. Khóa tiếng trung hướng tới HSK 3; cần trao đổi thêm với giáo viên khi xếp lớp.',N'<p>Nghe nói, từ vựng, ngữ pháp và đọc viết theo lộ trình HSK 3.</p><p>Ôn tập theo chủ đề, thực hành và đánh giá cuối khóa.</p>',1,0,DATEADD(day,-61,@today)),
(41,N'Tiếng Trung HSK 4',2,10,N'HSK 4',12,24,3600000,N'/images/language-zh.svg',N'Đọc nội dung dài hơn và giải thích quan điểm với lập luận. Khóa tiếng trung hướng tới HSK 4; cần trao đổi thêm với giáo viên khi xếp lớp.',N'<p>Nghe nói, từ vựng, ngữ pháp và đọc viết theo lộ trình HSK 4.</p><p>Ôn tập theo chủ đề, thực hành và đánh giá cuối khóa.</p>',1,0,DATEADD(day,-60,@today)),
(42,N'Tiếng Trung HSK 5',2,10,N'HSK 5',12,24,3800000,N'/images/language-zh.svg',N'Phân tích nội dung phức tạp, diễn đạt linh hoạt theo ngữ cảnh. Khóa tiếng trung hướng tới HSK 5; cần trao đổi thêm với giáo viên khi xếp lớp.',N'<p>Nghe nói, từ vựng, ngữ pháp và đọc viết theo lộ trình HSK 5.</p><p>Ôn tập theo chủ đề, thực hành và đánh giá cuối khóa.</p>',1,0,DATEADD(day,-59,@today)),
(43,N'Tiếng Trung HSK 6',2,10,N'HSK 6',12,24,4000000,N'/images/language-zh.svg',N'Phân biệt sắc thái, tổng hợp và phản biện nội dung trừu tượng. Khóa tiếng trung hướng tới HSK 6; cần trao đổi thêm với giáo viên khi xếp lớp.',N'<p>Nghe nói, từ vựng, ngữ pháp và đọc viết theo lộ trình HSK 6.</p><p>Ôn tập theo chủ đề, thực hành và đánh giá cuối khóa.</p>',1,0,DATEADD(day,-58,@today)),
(44,N'Tiếng Trung HSK 7-9',2,10,N'HSK 7-9',12,24,4200000,N'/images/language-zh.svg',N'Phân biệt sắc thái, tổng hợp và phản biện nội dung trừu tượng. Khóa tiếng trung hướng tới HSK 7-9; cần trao đổi thêm với giáo viên khi xếp lớp.',N'<p>Nghe nói, từ vựng, ngữ pháp và đọc viết theo lộ trình HSK 7-9.</p><p>Ôn tập theo chủ đề, thực hành và đánh giá cuối khóa.</p>',1,0,DATEADD(day,-57,@today)),
(45,N'Tiếng Hàn TOPIK 3',3,11,N'TOPIK 3',12,24,3400000,N'/images/language-ko.svg',N'Xử lý tình huống quen thuộc, trình bày trải nghiệm và ý kiến. Khóa tiếng hàn hướng tới TOPIK 3; cần trao đổi thêm với giáo viên khi xếp lớp.',N'<p>Nghe nói, từ vựng, ngữ pháp và đọc viết theo lộ trình TOPIK 3.</p><p>Ôn tập theo chủ đề, thực hành và đánh giá cuối khóa.</p>',1,0,DATEADD(day,-56,@today)),
(46,N'Tiếng Hàn TOPIK 4',3,11,N'TOPIK 4',12,24,3600000,N'/images/language-ko.svg',N'Đọc nội dung dài hơn và giải thích quan điểm với lập luận. Khóa tiếng hàn hướng tới TOPIK 4; cần trao đổi thêm với giáo viên khi xếp lớp.',N'<p>Nghe nói, từ vựng, ngữ pháp và đọc viết theo lộ trình TOPIK 4.</p><p>Ôn tập theo chủ đề, thực hành và đánh giá cuối khóa.</p>',1,0,DATEADD(day,-55,@today)),
(47,N'Tiếng Hàn TOPIK 5',3,11,N'TOPIK 5',12,24,3800000,N'/images/language-ko.svg',N'Phân tích nội dung phức tạp, diễn đạt linh hoạt theo ngữ cảnh. Khóa tiếng hàn hướng tới TOPIK 5; cần trao đổi thêm với giáo viên khi xếp lớp.',N'<p>Nghe nói, từ vựng, ngữ pháp và đọc viết theo lộ trình TOPIK 5.</p><p>Ôn tập theo chủ đề, thực hành và đánh giá cuối khóa.</p>',1,0,DATEADD(day,-54,@today)),
(48,N'Tiếng Hàn TOPIK 6',3,11,N'TOPIK 6',12,24,4000000,N'/images/language-ko.svg',N'Phân biệt sắc thái, tổng hợp và phản biện nội dung trừu tượng. Khóa tiếng hàn hướng tới TOPIK 6; cần trao đổi thêm với giáo viên khi xếp lớp.',N'<p>Nghe nói, từ vựng, ngữ pháp và đọc viết theo lộ trình TOPIK 6.</p><p>Ôn tập theo chủ đề, thực hành và đánh giá cuối khóa.</p>',1,0,DATEADD(day,-53,@today)),
(49,N'Tiếng Nhật N3',4,12,N'N3',12,24,3400000,N'/images/language-ja.svg',N'Xử lý tình huống quen thuộc, trình bày trải nghiệm và ý kiến. Khóa tiếng nhật hướng tới N3; cần trao đổi thêm với giáo viên khi xếp lớp.',N'<p>Nghe nói, từ vựng, ngữ pháp và đọc viết theo lộ trình N3.</p><p>Ôn tập theo chủ đề, thực hành và đánh giá cuối khóa.</p>',1,0,DATEADD(day,-52,@today)),
(50,N'Tiếng Nhật N2',4,12,N'N2',12,24,3600000,N'/images/language-ja.svg',N'Đọc nội dung dài hơn và giải thích quan điểm với lập luận. Khóa tiếng nhật hướng tới N2; cần trao đổi thêm với giáo viên khi xếp lớp.',N'<p>Nghe nói, từ vựng, ngữ pháp và đọc viết theo lộ trình N2.</p><p>Ôn tập theo chủ đề, thực hành và đánh giá cuối khóa.</p>',1,0,DATEADD(day,-51,@today)),
(51,N'Tiếng Nhật N1',4,12,N'N1',12,24,3800000,N'/images/language-ja.svg',N'Phân tích nội dung phức tạp, diễn đạt linh hoạt theo ngữ cảnh. Khóa tiếng nhật hướng tới N1; cần trao đổi thêm với giáo viên khi xếp lớp.',N'<p>Nghe nói, từ vựng, ngữ pháp và đọc viết theo lộ trình N1.</p><p>Ôn tập theo chủ đề, thực hành và đánh giá cuối khóa.</p>',1,0,DATEADD(day,-50,@today)),
(52,N'Tiếng Pháp B1',5,13,N'B1',12,24,3400000,N'/images/language-fr.svg',N'Xử lý tình huống quen thuộc, trình bày trải nghiệm và ý kiến. Khóa tiếng pháp hướng tới B1; cần trao đổi thêm với giáo viên khi xếp lớp.',N'<p>Nghe nói, từ vựng, ngữ pháp và đọc viết theo lộ trình B1.</p><p>Ôn tập theo chủ đề, thực hành và đánh giá cuối khóa.</p>',1,0,DATEADD(day,-49,@today)),
(53,N'Tiếng Pháp B2',5,13,N'B2',12,24,3600000,N'/images/language-fr.svg',N'Đọc nội dung dài hơn và giải thích quan điểm với lập luận. Khóa tiếng pháp hướng tới B2; cần trao đổi thêm với giáo viên khi xếp lớp.',N'<p>Nghe nói, từ vựng, ngữ pháp và đọc viết theo lộ trình B2.</p><p>Ôn tập theo chủ đề, thực hành và đánh giá cuối khóa.</p>',1,0,DATEADD(day,-48,@today)),
(54,N'Tiếng Pháp C1',5,13,N'C1',12,24,3800000,N'/images/language-fr.svg',N'Phân tích nội dung phức tạp, diễn đạt linh hoạt theo ngữ cảnh. Khóa tiếng pháp hướng tới C1; cần trao đổi thêm với giáo viên khi xếp lớp.',N'<p>Nghe nói, từ vựng, ngữ pháp và đọc viết theo lộ trình C1.</p><p>Ôn tập theo chủ đề, thực hành và đánh giá cuối khóa.</p>',1,0,DATEADD(day,-47,@today)),
(55,N'Tiếng Pháp C2',5,13,N'C2',12,24,4000000,N'/images/language-fr.svg',N'Phân biệt sắc thái, tổng hợp và phản biện nội dung trừu tượng. Khóa tiếng pháp hướng tới C2; cần trao đổi thêm với giáo viên khi xếp lớp.',N'<p>Nghe nói, từ vựng, ngữ pháp và đọc viết theo lộ trình C2.</p><p>Ôn tập theo chủ đề, thực hành và đánh giá cuối khóa.</p>',1,0,DATEADD(day,-46,@today)),
(56,N'Tiếng Đức B1',6,14,N'B1',12,24,3400000,N'/images/language-de.svg',N'Xử lý tình huống quen thuộc, trình bày trải nghiệm và ý kiến. Khóa tiếng đức hướng tới B1; cần trao đổi thêm với giáo viên khi xếp lớp.',N'<p>Nghe nói, từ vựng, ngữ pháp và đọc viết theo lộ trình B1.</p><p>Ôn tập theo chủ đề, thực hành và đánh giá cuối khóa.</p>',1,0,DATEADD(day,-45,@today)),
(57,N'Tiếng Đức B2',6,14,N'B2',12,24,3600000,N'/images/language-de.svg',N'Đọc nội dung dài hơn và giải thích quan điểm với lập luận. Khóa tiếng đức hướng tới B2; cần trao đổi thêm với giáo viên khi xếp lớp.',N'<p>Nghe nói, từ vựng, ngữ pháp và đọc viết theo lộ trình B2.</p><p>Ôn tập theo chủ đề, thực hành và đánh giá cuối khóa.</p>',1,0,DATEADD(day,-44,@today)),
(58,N'Tiếng Đức C1',6,14,N'C1',12,24,3800000,N'/images/language-de.svg',N'Phân tích nội dung phức tạp, diễn đạt linh hoạt theo ngữ cảnh. Khóa tiếng đức hướng tới C1; cần trao đổi thêm với giáo viên khi xếp lớp.',N'<p>Nghe nói, từ vựng, ngữ pháp và đọc viết theo lộ trình C1.</p><p>Ôn tập theo chủ đề, thực hành và đánh giá cuối khóa.</p>',1,0,DATEADD(day,-43,@today)),
(59,N'Tiếng Đức C2',6,14,N'C2',12,24,4000000,N'/images/language-de.svg',N'Phân biệt sắc thái, tổng hợp và phản biện nội dung trừu tượng. Khóa tiếng đức hướng tới C2; cần trao đổi thêm với giáo viên khi xếp lớp.',N'<p>Nghe nói, từ vựng, ngữ pháp và đọc viết theo lộ trình C2.</p><p>Ôn tập theo chủ đề, thực hành và đánh giá cuối khóa.</p>',1,0,DATEADD(day,-42,@today)),
(60,N'Tiếng Ý B1',7,15,N'B1',12,24,3400000,N'/images/language-it.svg',N'Xử lý tình huống quen thuộc, trình bày trải nghiệm và ý kiến. Khóa tiếng ý hướng tới B1; cần trao đổi thêm với giáo viên khi xếp lớp.',N'<p>Nghe nói, từ vựng, ngữ pháp và đọc viết theo lộ trình B1.</p><p>Ôn tập theo chủ đề, thực hành và đánh giá cuối khóa.</p>',1,0,DATEADD(day,-41,@today)),
(61,N'Tiếng Ý B2',7,15,N'B2',12,24,3600000,N'/images/language-it.svg',N'Đọc nội dung dài hơn và giải thích quan điểm với lập luận. Khóa tiếng ý hướng tới B2; cần trao đổi thêm với giáo viên khi xếp lớp.',N'<p>Nghe nói, từ vựng, ngữ pháp và đọc viết theo lộ trình B2.</p><p>Ôn tập theo chủ đề, thực hành và đánh giá cuối khóa.</p>',1,0,DATEADD(day,-40,@today)),
(62,N'Tiếng Ý C1',7,15,N'C1',12,24,3800000,N'/images/language-it.svg',N'Phân tích nội dung phức tạp, diễn đạt linh hoạt theo ngữ cảnh. Khóa tiếng ý hướng tới C1; cần trao đổi thêm với giáo viên khi xếp lớp.',N'<p>Nghe nói, từ vựng, ngữ pháp và đọc viết theo lộ trình C1.</p><p>Ôn tập theo chủ đề, thực hành và đánh giá cuối khóa.</p>',1,0,DATEADD(day,-39,@today)),
(63,N'Tiếng Ý C2',7,15,N'C2',12,24,4000000,N'/images/language-it.svg',N'Phân biệt sắc thái, tổng hợp và phản biện nội dung trừu tượng. Khóa tiếng ý hướng tới C2; cần trao đổi thêm với giáo viên khi xếp lớp.',N'<p>Nghe nói, từ vựng, ngữ pháp và đọc viết theo lộ trình C2.</p><p>Ôn tập theo chủ đề, thực hành và đánh giá cuối khóa.</p>',1,0,DATEADD(day,-38,@today)),
(64,N'Tiếng Tây Ban Nha B1',8,16,N'B1',12,24,3400000,N'/images/language-es.svg',N'Xử lý tình huống quen thuộc, trình bày trải nghiệm và ý kiến. Khóa tiếng tây ban nha hướng tới B1; cần trao đổi thêm với giáo viên khi xếp lớp.',N'<p>Nghe nói, từ vựng, ngữ pháp và đọc viết theo lộ trình B1.</p><p>Ôn tập theo chủ đề, thực hành và đánh giá cuối khóa.</p>',1,0,DATEADD(day,-37,@today)),
(65,N'Tiếng Tây Ban Nha B2',8,16,N'B2',12,24,3600000,N'/images/language-es.svg',N'Đọc nội dung dài hơn và giải thích quan điểm với lập luận. Khóa tiếng tây ban nha hướng tới B2; cần trao đổi thêm với giáo viên khi xếp lớp.',N'<p>Nghe nói, từ vựng, ngữ pháp và đọc viết theo lộ trình B2.</p><p>Ôn tập theo chủ đề, thực hành và đánh giá cuối khóa.</p>',1,0,DATEADD(day,-36,@today)),
(66,N'Tiếng Tây Ban Nha C1',8,16,N'C1',12,24,3800000,N'/images/language-es.svg',N'Phân tích nội dung phức tạp, diễn đạt linh hoạt theo ngữ cảnh. Khóa tiếng tây ban nha hướng tới C1; cần trao đổi thêm với giáo viên khi xếp lớp.',N'<p>Nghe nói, từ vựng, ngữ pháp và đọc viết theo lộ trình C1.</p><p>Ôn tập theo chủ đề, thực hành và đánh giá cuối khóa.</p>',1,0,DATEADD(day,-35,@today)),
(67,N'Tiếng Tây Ban Nha C2',8,16,N'C2',12,24,4000000,N'/images/language-es.svg',N'Phân biệt sắc thái, tổng hợp và phản biện nội dung trừu tượng. Khóa tiếng tây ban nha hướng tới C2; cần trao đổi thêm với giáo viên khi xếp lớp.',N'<p>Nghe nói, từ vựng, ngữ pháp và đọc viết theo lộ trình C2.</p><p>Ôn tập theo chủ đề, thực hành và đánh giá cuối khóa.</p>',1,0,DATEADD(day,-34,@today)),
(68,N'Tiếng Bồ Đào Nha B1',9,17,N'B1',12,24,3400000,N'/images/language-pt.svg',N'Xử lý tình huống quen thuộc, trình bày trải nghiệm và ý kiến. Khóa tiếng bồ đào nha hướng tới B1; cần trao đổi thêm với giáo viên khi xếp lớp.',N'<p>Nghe nói, từ vựng, ngữ pháp và đọc viết theo lộ trình B1.</p><p>Ôn tập theo chủ đề, thực hành và đánh giá cuối khóa.</p>',1,0,DATEADD(day,-33,@today)),
(69,N'Tiếng Bồ Đào Nha B2',9,17,N'B2',12,24,3600000,N'/images/language-pt.svg',N'Đọc nội dung dài hơn và giải thích quan điểm với lập luận. Khóa tiếng bồ đào nha hướng tới B2; cần trao đổi thêm với giáo viên khi xếp lớp.',N'<p>Nghe nói, từ vựng, ngữ pháp và đọc viết theo lộ trình B2.</p><p>Ôn tập theo chủ đề, thực hành và đánh giá cuối khóa.</p>',1,0,DATEADD(day,-32,@today)),
(70,N'Tiếng Bồ Đào Nha C1',9,17,N'C1',12,24,3800000,N'/images/language-pt.svg',N'Phân tích nội dung phức tạp, diễn đạt linh hoạt theo ngữ cảnh. Khóa tiếng bồ đào nha hướng tới C1; cần trao đổi thêm với giáo viên khi xếp lớp.',N'<p>Nghe nói, từ vựng, ngữ pháp và đọc viết theo lộ trình C1.</p><p>Ôn tập theo chủ đề, thực hành và đánh giá cuối khóa.</p>',1,0,DATEADD(day,-31,@today)),
(71,N'Tiếng Bồ Đào Nha C2',9,17,N'C2',12,24,4000000,N'/images/language-pt.svg',N'Phân biệt sắc thái, tổng hợp và phản biện nội dung trừu tượng. Khóa tiếng bồ đào nha hướng tới C2; cần trao đổi thêm với giáo viên khi xếp lớp.',N'<p>Nghe nói, từ vựng, ngữ pháp và đọc viết theo lộ trình C2.</p><p>Ôn tập theo chủ đề, thực hành và đánh giá cuối khóa.</p>',1,0,DATEADD(day,-30,@today)),
(72,N'Tiếng Nga B1',10,18,N'B1',12,24,3400000,N'/images/language-ru.svg',N'Xử lý tình huống quen thuộc, trình bày trải nghiệm và ý kiến. Khóa tiếng nga hướng tới B1; cần trao đổi thêm với giáo viên khi xếp lớp.',N'<p>Nghe nói, từ vựng, ngữ pháp và đọc viết theo lộ trình B1.</p><p>Ôn tập theo chủ đề, thực hành và đánh giá cuối khóa.</p>',1,0,DATEADD(day,-29,@today)),
(73,N'Tiếng Nga B2',10,18,N'B2',12,24,3600000,N'/images/language-ru.svg',N'Đọc nội dung dài hơn và giải thích quan điểm với lập luận. Khóa tiếng nga hướng tới B2; cần trao đổi thêm với giáo viên khi xếp lớp.',N'<p>Nghe nói, từ vựng, ngữ pháp và đọc viết theo lộ trình B2.</p><p>Ôn tập theo chủ đề, thực hành và đánh giá cuối khóa.</p>',1,0,DATEADD(day,-28,@today)),
(74,N'Tiếng Nga C1',10,18,N'C1',12,24,3800000,N'/images/language-ru.svg',N'Phân tích nội dung phức tạp, diễn đạt linh hoạt theo ngữ cảnh. Khóa tiếng nga hướng tới C1; cần trao đổi thêm với giáo viên khi xếp lớp.',N'<p>Nghe nói, từ vựng, ngữ pháp và đọc viết theo lộ trình C1.</p><p>Ôn tập theo chủ đề, thực hành và đánh giá cuối khóa.</p>',1,0,DATEADD(day,-27,@today)),
(75,N'Tiếng Nga C2',10,18,N'C2',12,24,4000000,N'/images/language-ru.svg',N'Phân biệt sắc thái, tổng hợp và phản biện nội dung trừu tượng. Khóa tiếng nga hướng tới C2; cần trao đổi thêm với giáo viên khi xếp lớp.',N'<p>Nghe nói, từ vựng, ngữ pháp và đọc viết theo lộ trình C2.</p><p>Ôn tập theo chủ đề, thực hành và đánh giá cuối khóa.</p>',1,0,DATEADD(day,-26,@today)),
(76,N'Tiếng Ả Rập B1',11,19,N'B1',12,24,3400000,N'/images/language-ar.svg',N'Xử lý tình huống quen thuộc, trình bày trải nghiệm và ý kiến. Khóa tiếng ả rập hướng tới B1; cần trao đổi thêm với giáo viên khi xếp lớp.',N'<p>Nghe nói, từ vựng, ngữ pháp và đọc viết theo lộ trình B1.</p><p>Ôn tập theo chủ đề, thực hành và đánh giá cuối khóa.</p>',1,0,DATEADD(day,-25,@today)),
(77,N'Tiếng Ả Rập B2',11,19,N'B2',12,24,3600000,N'/images/language-ar.svg',N'Đọc nội dung dài hơn và giải thích quan điểm với lập luận. Khóa tiếng ả rập hướng tới B2; cần trao đổi thêm với giáo viên khi xếp lớp.',N'<p>Nghe nói, từ vựng, ngữ pháp và đọc viết theo lộ trình B2.</p><p>Ôn tập theo chủ đề, thực hành và đánh giá cuối khóa.</p>',1,0,DATEADD(day,-24,@today)),
(78,N'Tiếng Ả Rập C1',11,19,N'C1',12,24,3800000,N'/images/language-ar.svg',N'Phân tích nội dung phức tạp, diễn đạt linh hoạt theo ngữ cảnh. Khóa tiếng ả rập hướng tới C1; cần trao đổi thêm với giáo viên khi xếp lớp.',N'<p>Nghe nói, từ vựng, ngữ pháp và đọc viết theo lộ trình C1.</p><p>Ôn tập theo chủ đề, thực hành và đánh giá cuối khóa.</p>',1,0,DATEADD(day,-23,@today)),
(79,N'Tiếng Ả Rập C2',11,19,N'C2',12,24,4000000,N'/images/language-ar.svg',N'Phân biệt sắc thái, tổng hợp và phản biện nội dung trừu tượng. Khóa tiếng ả rập hướng tới C2; cần trao đổi thêm với giáo viên khi xếp lớp.',N'<p>Nghe nói, từ vựng, ngữ pháp và đọc viết theo lộ trình C2.</p><p>Ôn tập theo chủ đề, thực hành và đánh giá cuối khóa.</p>',1,0,DATEADD(day,-22,@today)),
(80,N'Tiếng Hindi B1',12,20,N'B1',12,24,3400000,N'/images/language-hi.svg',N'Xử lý tình huống quen thuộc, trình bày trải nghiệm và ý kiến. Khóa tiếng hindi hướng tới B1; cần trao đổi thêm với giáo viên khi xếp lớp.',N'<p>Nghe nói, từ vựng, ngữ pháp và đọc viết theo lộ trình B1.</p><p>Ôn tập theo chủ đề, thực hành và đánh giá cuối khóa.</p>',1,0,DATEADD(day,-21,@today)),
(81,N'Tiếng Hindi B2',12,20,N'B2',12,24,3600000,N'/images/language-hi.svg',N'Đọc nội dung dài hơn và giải thích quan điểm với lập luận. Khóa tiếng hindi hướng tới B2; cần trao đổi thêm với giáo viên khi xếp lớp.',N'<p>Nghe nói, từ vựng, ngữ pháp và đọc viết theo lộ trình B2.</p><p>Ôn tập theo chủ đề, thực hành và đánh giá cuối khóa.</p>',1,0,DATEADD(day,-20,@today)),
(82,N'Tiếng Hindi C1',12,20,N'C1',12,24,3800000,N'/images/language-hi.svg',N'Phân tích nội dung phức tạp, diễn đạt linh hoạt theo ngữ cảnh. Khóa tiếng hindi hướng tới C1; cần trao đổi thêm với giáo viên khi xếp lớp.',N'<p>Nghe nói, từ vựng, ngữ pháp và đọc viết theo lộ trình C1.</p><p>Ôn tập theo chủ đề, thực hành và đánh giá cuối khóa.</p>',1,0,DATEADD(day,-19,@today)),
(83,N'Tiếng Hindi C2',12,20,N'C2',12,24,4000000,N'/images/language-hi.svg',N'Phân biệt sắc thái, tổng hợp và phản biện nội dung trừu tượng. Khóa tiếng hindi hướng tới C2; cần trao đổi thêm với giáo viên khi xếp lớp.',N'<p>Nghe nói, từ vựng, ngữ pháp và đọc viết theo lộ trình C2.</p><p>Ôn tập theo chủ đề, thực hành và đánh giá cuối khóa.</p>',1,0,DATEADD(day,-18,@today)),
(84,N'Tiếng Thái B1',13,21,N'B1',12,24,3400000,N'/images/language-th.svg',N'Xử lý tình huống quen thuộc, trình bày trải nghiệm và ý kiến. Khóa tiếng thái hướng tới B1; cần trao đổi thêm với giáo viên khi xếp lớp.',N'<p>Nghe nói, từ vựng, ngữ pháp và đọc viết theo lộ trình B1.</p><p>Ôn tập theo chủ đề, thực hành và đánh giá cuối khóa.</p>',1,0,DATEADD(day,-17,@today)),
(85,N'Tiếng Thái B2',13,21,N'B2',12,24,3600000,N'/images/language-th.svg',N'Đọc nội dung dài hơn và giải thích quan điểm với lập luận. Khóa tiếng thái hướng tới B2; cần trao đổi thêm với giáo viên khi xếp lớp.',N'<p>Nghe nói, từ vựng, ngữ pháp và đọc viết theo lộ trình B2.</p><p>Ôn tập theo chủ đề, thực hành và đánh giá cuối khóa.</p>',1,0,DATEADD(day,-16,@today)),
(86,N'Tiếng Thái C1',13,21,N'C1',12,24,3800000,N'/images/language-th.svg',N'Phân tích nội dung phức tạp, diễn đạt linh hoạt theo ngữ cảnh. Khóa tiếng thái hướng tới C1; cần trao đổi thêm với giáo viên khi xếp lớp.',N'<p>Nghe nói, từ vựng, ngữ pháp và đọc viết theo lộ trình C1.</p><p>Ôn tập theo chủ đề, thực hành và đánh giá cuối khóa.</p>',1,0,DATEADD(day,-15,@today)),
(87,N'Tiếng Thái C2',13,21,N'C2',12,24,4000000,N'/images/language-th.svg',N'Phân biệt sắc thái, tổng hợp và phản biện nội dung trừu tượng. Khóa tiếng thái hướng tới C2; cần trao đổi thêm với giáo viên khi xếp lớp.',N'<p>Nghe nói, từ vựng, ngữ pháp và đọc viết theo lộ trình C2.</p><p>Ôn tập theo chủ đề, thực hành và đánh giá cuối khóa.</p>',1,0,DATEADD(day,-14,@today)),
(88,N'Tiếng Indonesia B1',14,22,N'B1',12,24,3400000,N'/images/language-id.svg',N'Xử lý tình huống quen thuộc, trình bày trải nghiệm và ý kiến. Khóa tiếng indonesia hướng tới B1; cần trao đổi thêm với giáo viên khi xếp lớp.',N'<p>Nghe nói, từ vựng, ngữ pháp và đọc viết theo lộ trình B1.</p><p>Ôn tập theo chủ đề, thực hành và đánh giá cuối khóa.</p>',1,0,DATEADD(day,-13,@today)),
(89,N'Tiếng Indonesia B2',14,22,N'B2',12,24,3600000,N'/images/language-id.svg',N'Đọc nội dung dài hơn và giải thích quan điểm với lập luận. Khóa tiếng indonesia hướng tới B2; cần trao đổi thêm với giáo viên khi xếp lớp.',N'<p>Nghe nói, từ vựng, ngữ pháp và đọc viết theo lộ trình B2.</p><p>Ôn tập theo chủ đề, thực hành và đánh giá cuối khóa.</p>',1,0,DATEADD(day,-12,@today)),
(90,N'Tiếng Indonesia C1',14,22,N'C1',12,24,3800000,N'/images/language-id.svg',N'Phân tích nội dung phức tạp, diễn đạt linh hoạt theo ngữ cảnh. Khóa tiếng indonesia hướng tới C1; cần trao đổi thêm với giáo viên khi xếp lớp.',N'<p>Nghe nói, từ vựng, ngữ pháp và đọc viết theo lộ trình C1.</p><p>Ôn tập theo chủ đề, thực hành và đánh giá cuối khóa.</p>',1,0,DATEADD(day,-11,@today)),
(91,N'Tiếng Indonesia C2',14,22,N'C2',12,24,4000000,N'/images/language-id.svg',N'Phân biệt sắc thái, tổng hợp và phản biện nội dung trừu tượng. Khóa tiếng indonesia hướng tới C2; cần trao đổi thêm với giáo viên khi xếp lớp.',N'<p>Nghe nói, từ vựng, ngữ pháp và đọc viết theo lộ trình C2.</p><p>Ôn tập theo chủ đề, thực hành và đánh giá cuối khóa.</p>',1,0,DATEADD(day,-10,@today)),
(92,N'Tiếng Việt B1',15,23,N'B1',12,24,3400000,N'/images/language-vi.svg',N'Xử lý tình huống quen thuộc, trình bày trải nghiệm và ý kiến. Khóa tiếng việt hướng tới B1; cần trao đổi thêm với giáo viên khi xếp lớp.',N'<p>Nghe nói, từ vựng, ngữ pháp và đọc viết theo lộ trình B1.</p><p>Ôn tập theo chủ đề, thực hành và đánh giá cuối khóa.</p>',1,0,DATEADD(day,-9,@today)),
(93,N'Tiếng Việt B2',15,23,N'B2',12,24,3600000,N'/images/language-vi.svg',N'Đọc nội dung dài hơn và giải thích quan điểm với lập luận. Khóa tiếng việt hướng tới B2; cần trao đổi thêm với giáo viên khi xếp lớp.',N'<p>Nghe nói, từ vựng, ngữ pháp và đọc viết theo lộ trình B2.</p><p>Ôn tập theo chủ đề, thực hành và đánh giá cuối khóa.</p>',1,0,DATEADD(day,-8,@today)),
(94,N'Tiếng Việt C1',15,23,N'C1',12,24,3800000,N'/images/language-vi.svg',N'Phân tích nội dung phức tạp, diễn đạt linh hoạt theo ngữ cảnh. Khóa tiếng việt hướng tới C1; cần trao đổi thêm với giáo viên khi xếp lớp.',N'<p>Nghe nói, từ vựng, ngữ pháp và đọc viết theo lộ trình C1.</p><p>Ôn tập theo chủ đề, thực hành và đánh giá cuối khóa.</p>',1,0,DATEADD(day,-7,@today)),
(95,N'Tiếng Việt C2',15,23,N'C2',12,24,4000000,N'/images/language-vi.svg',N'Phân biệt sắc thái, tổng hợp và phản biện nội dung trừu tượng. Khóa tiếng việt hướng tới C2; cần trao đổi thêm với giáo viên khi xếp lớp.',N'<p>Nghe nói, từ vựng, ngữ pháp và đọc viết theo lộ trình C2.</p><p>Ôn tập theo chủ đề, thực hành và đánh giá cuối khóa.</p>',1,0,DATEADD(day,-6,@today)),
(96,N'Tiếng Thổ Nhĩ Kỳ B1',16,24,N'B1',12,24,3400000,N'/images/language-tr.svg',N'Xử lý tình huống quen thuộc, trình bày trải nghiệm và ý kiến. Khóa tiếng thổ nhĩ kỳ hướng tới B1; cần trao đổi thêm với giáo viên khi xếp lớp.',N'<p>Nghe nói, từ vựng, ngữ pháp và đọc viết theo lộ trình B1.</p><p>Ôn tập theo chủ đề, thực hành và đánh giá cuối khóa.</p>',1,0,DATEADD(day,-5,@today)),
(97,N'Tiếng Thổ Nhĩ Kỳ B2',16,24,N'B2',12,24,3600000,N'/images/language-tr.svg',N'Đọc nội dung dài hơn và giải thích quan điểm với lập luận. Khóa tiếng thổ nhĩ kỳ hướng tới B2; cần trao đổi thêm với giáo viên khi xếp lớp.',N'<p>Nghe nói, từ vựng, ngữ pháp và đọc viết theo lộ trình B2.</p><p>Ôn tập theo chủ đề, thực hành và đánh giá cuối khóa.</p>',1,0,DATEADD(day,-4,@today)),
(98,N'Tiếng Thổ Nhĩ Kỳ C1',16,24,N'C1',12,24,3800000,N'/images/language-tr.svg',N'Phân tích nội dung phức tạp, diễn đạt linh hoạt theo ngữ cảnh. Khóa tiếng thổ nhĩ kỳ hướng tới C1; cần trao đổi thêm với giáo viên khi xếp lớp.',N'<p>Nghe nói, từ vựng, ngữ pháp và đọc viết theo lộ trình C1.</p><p>Ôn tập theo chủ đề, thực hành và đánh giá cuối khóa.</p>',1,0,DATEADD(day,-3,@today)),
(99,N'Tiếng Thổ Nhĩ Kỳ C2',16,24,N'C2',12,24,4000000,N'/images/language-tr.svg',N'Phân biệt sắc thái, tổng hợp và phản biện nội dung trừu tượng. Khóa tiếng thổ nhĩ kỳ hướng tới C2; cần trao đổi thêm với giáo viên khi xếp lớp.',N'<p>Nghe nói, từ vựng, ngữ pháp và đọc viết theo lộ trình C2.</p><p>Ôn tập theo chủ đề, thực hành và đánh giá cuối khóa.</p>',1,0,DATEADD(day,-2,@today)),
(100,N'Gói học thử 1K – Tiếng Anh giao tiếp',1,5,N'Mọi trình độ',1,1,1000,N'/images/adults.jpg',N'Một buổi luyện chào hỏi, giới thiệu bản thân và đặt câu hỏi bằng tiếng Anh. Học phí minh họa cho bản thực hành.',N'<p>Luyện nói theo cặp và nhận nhận xét từ giáo viên.</p>',1,0,DATEADD(day,-1,@today));

SET IDENTITY_INSERT dbo.tb_Course OFF;

INSERT INTO dbo.tb_CourseImage ([CourseId],[Url]) VALUES
(1,N'/images/hero.jpg'),
(1,N'/images/basics.jpg'),
(2,N'/images/hero.jpg'),
(2,N'/images/basics.jpg'),
(3,N'/images/hero.jpg'),
(3,N'/images/basics.jpg'),
(4,N'/images/hero.jpg'),
(4,N'/images/basics.jpg'),
(5,N'/images/hero.jpg'),
(5,N'/images/adults.jpg'),
(6,N'/images/hero.jpg'),
(6,N'/images/basics.jpg'),
(7,N'/images/hero.jpg'),
(7,N'/images/basics.jpg'),
(8,N'/images/hero.jpg'),
(8,N'/images/basics.jpg'),
(9,N'/images/hero.jpg'),
(9,N'/images/basics.jpg'),
(10,N'/images/hero.jpg'),
(10,N'/images/basics.jpg'),
(11,N'/images/hero.jpg'),
(11,N'/images/basics.jpg'),
(12,N'/images/hero.jpg'),
(12,N'/images/basics.jpg'),
(13,N'/images/hero.jpg'),
(13,N'/images/basics.jpg'),
(14,N'/images/hero.jpg'),
(14,N'/images/basics.jpg'),
(15,N'/images/hero.jpg'),
(15,N'/images/basics.jpg'),
(16,N'/images/hero.jpg'),
(16,N'/images/basics.jpg'),
(17,N'/images/hero.jpg'),
(17,N'/images/basics.jpg'),
(18,N'/images/hero.jpg'),
(18,N'/images/basics.jpg'),
(19,N'/images/hero.jpg'),
(19,N'/images/basics.jpg'),
(20,N'/images/hero.jpg'),
(20,N'/images/basics.jpg'),
(21,N'/images/hero.jpg'),
(21,N'/images/basics.jpg'),
(22,N'/images/hero.jpg'),
(22,N'/images/basics.jpg'),
(23,N'/images/hero.jpg'),
(23,N'/images/basics.jpg'),
(24,N'/images/hero.jpg'),
(24,N'/images/basics.jpg'),
(25,N'/images/hero.jpg'),
(25,N'/images/basics.jpg'),
(26,N'/images/hero.jpg'),
(26,N'/images/basics.jpg'),
(27,N'/images/hero.jpg'),
(27,N'/images/basics.jpg'),
(28,N'/images/hero.jpg'),
(28,N'/images/basics.jpg'),
(29,N'/images/hero.jpg'),
(29,N'/images/basics.jpg'),
(30,N'/images/hero.jpg'),
(30,N'/images/basics.jpg'),
(31,N'/images/hero.jpg'),
(31,N'/images/basics.jpg'),
(32,N'/images/hero.jpg'),
(32,N'/images/basics.jpg'),
(33,N'/images/hero.jpg'),
(33,N'/images/basics.jpg'),
(34,N'/images/hero.jpg'),
(34,N'/images/basics.jpg'),
(35,N'/images/hero.jpg'),
(35,N'/images/basics.jpg'),
(36,N'/images/hero.jpg'),
(36,N'/images/basics.jpg'),
(37,N'/images/hero.jpg'),
(37,N'/images/basics.jpg'),
(38,N'/images/hero.jpg'),
(38,N'/images/basics.jpg'),
(39,N'/images/hero.jpg'),
(39,N'/images/basics.jpg'),
(40,N'/images/hero.jpg'),
(40,N'/images/basics.jpg'),
(41,N'/images/hero.jpg'),
(41,N'/images/basics.jpg'),
(42,N'/images/hero.jpg'),
(42,N'/images/basics.jpg'),
(43,N'/images/hero.jpg'),
(43,N'/images/basics.jpg'),
(44,N'/images/hero.jpg'),
(44,N'/images/basics.jpg'),
(45,N'/images/hero.jpg'),
(45,N'/images/basics.jpg'),
(46,N'/images/hero.jpg'),
(46,N'/images/basics.jpg'),
(47,N'/images/hero.jpg'),
(47,N'/images/basics.jpg'),
(48,N'/images/hero.jpg'),
(48,N'/images/basics.jpg'),
(49,N'/images/hero.jpg'),
(49,N'/images/basics.jpg'),
(50,N'/images/hero.jpg'),
(50,N'/images/basics.jpg'),
(51,N'/images/hero.jpg'),
(51,N'/images/basics.jpg'),
(52,N'/images/hero.jpg'),
(52,N'/images/basics.jpg'),
(53,N'/images/hero.jpg'),
(53,N'/images/basics.jpg'),
(54,N'/images/hero.jpg'),
(54,N'/images/basics.jpg'),
(55,N'/images/hero.jpg'),
(55,N'/images/basics.jpg'),
(56,N'/images/hero.jpg'),
(56,N'/images/basics.jpg'),
(57,N'/images/hero.jpg'),
(57,N'/images/basics.jpg'),
(58,N'/images/hero.jpg'),
(58,N'/images/basics.jpg'),
(59,N'/images/hero.jpg'),
(59,N'/images/basics.jpg'),
(60,N'/images/hero.jpg'),
(60,N'/images/basics.jpg'),
(61,N'/images/hero.jpg'),
(61,N'/images/basics.jpg'),
(62,N'/images/hero.jpg'),
(62,N'/images/basics.jpg'),
(63,N'/images/hero.jpg'),
(63,N'/images/basics.jpg'),
(64,N'/images/hero.jpg'),
(64,N'/images/basics.jpg'),
(65,N'/images/hero.jpg'),
(65,N'/images/basics.jpg'),
(66,N'/images/hero.jpg'),
(66,N'/images/basics.jpg'),
(67,N'/images/hero.jpg'),
(67,N'/images/basics.jpg'),
(68,N'/images/hero.jpg'),
(68,N'/images/basics.jpg'),
(69,N'/images/hero.jpg'),
(69,N'/images/basics.jpg'),
(70,N'/images/hero.jpg'),
(70,N'/images/basics.jpg'),
(71,N'/images/hero.jpg'),
(71,N'/images/basics.jpg'),
(72,N'/images/hero.jpg'),
(72,N'/images/basics.jpg'),
(73,N'/images/hero.jpg'),
(73,N'/images/basics.jpg'),
(74,N'/images/hero.jpg'),
(74,N'/images/basics.jpg'),
(75,N'/images/hero.jpg'),
(75,N'/images/basics.jpg'),
(76,N'/images/hero.jpg'),
(76,N'/images/basics.jpg'),
(77,N'/images/hero.jpg'),
(77,N'/images/basics.jpg'),
(78,N'/images/hero.jpg'),
(78,N'/images/basics.jpg'),
(79,N'/images/hero.jpg'),
(79,N'/images/basics.jpg'),
(80,N'/images/hero.jpg'),
(80,N'/images/basics.jpg'),
(81,N'/images/hero.jpg'),
(81,N'/images/basics.jpg'),
(82,N'/images/hero.jpg'),
(82,N'/images/basics.jpg'),
(83,N'/images/hero.jpg'),
(83,N'/images/basics.jpg'),
(84,N'/images/hero.jpg'),
(84,N'/images/basics.jpg'),
(85,N'/images/hero.jpg'),
(85,N'/images/basics.jpg'),
(86,N'/images/hero.jpg'),
(86,N'/images/basics.jpg'),
(87,N'/images/hero.jpg'),
(87,N'/images/basics.jpg'),
(88,N'/images/hero.jpg'),
(88,N'/images/basics.jpg'),
(89,N'/images/hero.jpg'),
(89,N'/images/basics.jpg'),
(90,N'/images/hero.jpg'),
(90,N'/images/basics.jpg'),
(91,N'/images/hero.jpg'),
(91,N'/images/basics.jpg'),
(92,N'/images/hero.jpg'),
(92,N'/images/basics.jpg'),
(93,N'/images/hero.jpg'),
(93,N'/images/basics.jpg'),
(94,N'/images/hero.jpg'),
(94,N'/images/basics.jpg'),
(95,N'/images/hero.jpg'),
(95,N'/images/basics.jpg'),
(96,N'/images/hero.jpg'),
(96,N'/images/basics.jpg'),
(97,N'/images/hero.jpg'),
(97,N'/images/basics.jpg'),
(98,N'/images/hero.jpg'),
(98,N'/images/basics.jpg'),
(99,N'/images/hero.jpg'),
(99,N'/images/basics.jpg'),
(100,N'/images/hero.jpg'),
(100,N'/images/basics.jpg');

INSERT INTO dbo.tb_Class ([Name],[CourseId],[TeacherId],[StartDate],[EndDate],[Schedule],[Campus],[Room],[Capacity],[IsActive]) VALUES
(N'IELTS-F01',1,1,DATEADD(day,18+(0-DATEDIFF(day,0,DATEADD(day,18,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,18+(0-DATEDIFF(day,0,DATEADD(day,18,@today))%7+7)%7,@today)),N'Thứ 2, Thứ 4 · 18:30 – 20:30',N'Cơ sở Lê Lợi',N'P.101',18,1),
(N'GT-02',2,2,DATEADD(day,19+(1-DATEDIFF(day,0,DATEADD(day,19,@today))%7+7)%7,@today),DATEADD(day,69,DATEADD(day,19+(1-DATEDIFF(day,0,DATEADD(day,19,@today))%7+7)%7,@today)),N'Thứ 3, Thứ 5 · 19:00 – 21:00',N'Cơ sở Nguyễn Văn Cừ',N'P.102',18,1),
(N'KIDS-03',3,3,DATEADD(day,20+(2-DATEDIFF(day,0,DATEADD(day,20,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,20+(2-DATEDIFF(day,0,DATEADD(day,20,@today))%7+7)%7,@today)),N'Thứ 2, Thứ 4 · 18:30 – 20:30',N'Cơ sở Lê Lợi',N'P.103',18,1),
(N'TEEN-04',4,3,DATEADD(day,26+(1-DATEDIFF(day,0,DATEADD(day,26,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,26+(1-DATEDIFF(day,0,DATEADD(day,26,@today))%7+7)%7,@today)),N'Thứ 3, Thứ 5 · 19:00 – 21:00',N'Cơ sở Nguyễn Văn Cừ',N'P.104',18,1),
(N'CB-05',5,1,DATEADD(day,27+(2-DATEDIFF(day,0,DATEADD(day,27,@today))%7+7)%7,@today),DATEADD(day,55,DATEADD(day,27+(2-DATEDIFF(day,0,DATEADD(day,27,@today))%7+7)%7,@today)),N'Thứ 2, Thứ 4 · 16:00 – 18:00',N'Cơ sở Lê Lợi',N'P.105',18,1),
(N'WORK-06',6,2,DATEADD(day,30+(5-DATEDIFF(day,0,DATEADD(day,30,@today))%7+7)%7,@today),DATEADD(day,69,DATEADD(day,30+(5-DATEDIFF(day,0,DATEADD(day,30,@today))%7+7)%7,@today)),N'Thứ 7, Chủ nhật · 08:00 – 10:00',N'Cơ sở Nguyễn Văn Cừ',N'P.106',18,1),
(N'TOEIC-TOI-01',7,9,DATEADD(day,14+(3-DATEDIFF(day,0,DATEADD(day,14,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,14+(3-DATEDIFF(day,0,DATEADD(day,14,@today))%7+7)%7,@today)),N'Thứ 3, Thứ 5 · 18:30 – 20:30',N'Cơ sở Lê Lợi',N'TOEIC-01',18,1),
(N'TOEIC-SANG-02',7,9,DATEADD(day,16+(5-DATEDIFF(day,0,DATEADD(day,16,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,16+(5-DATEDIFF(day,0,DATEADD(day,16,@today))%7+7)%7,@today)),N'Thứ 7, Chủ nhật · 08:00 – 10:00',N'Cơ sở Nguyễn Văn Cừ',N'TOEIC-01',18,1),
(N'ZH-CB-SANG',8,10,DATEADD(day,18+(0-DATEDIFF(day,0,DATEADD(day,18,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,18+(0-DATEDIFF(day,0,DATEADD(day,18,@today))%7+7)%7,@today)),N'Thứ 2, Thứ 4 · 08:00 – 09:30',N'Cơ sở Lê Lợi',N'NN1',18,1),
(N'ZH-CB-TOI',8,10,DATEADD(day,14+(3-DATEDIFF(day,0,DATEADD(day,14,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,14+(3-DATEDIFF(day,0,DATEADD(day,14,@today))%7+7)%7,@today)),N'Thứ 3, Thứ 5 · 18:30 – 20:00',N'Cơ sở Lê Lợi',N'NN1',18,1),
(N'ZH-CB-CUOITUAN',8,10,DATEADD(day,16+(5-DATEDIFF(day,0,DATEADD(day,16,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,16+(5-DATEDIFF(day,0,DATEADD(day,16,@today))%7+7)%7,@today)),N'Thứ 7, Chủ nhật · 08:00 – 10:00',N'Cơ sở Lê Lợi',N'NN1',18,1),
(N'ZH-GT-SANG',9,10,DATEADD(day,18+(0-DATEDIFF(day,0,DATEADD(day,18,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,18+(0-DATEDIFF(day,0,DATEADD(day,18,@today))%7+7)%7,@today)),N'Thứ 2, Thứ 4 · 10:00 – 11:30',N'Cơ sở Lê Lợi',N'NN1',18,1),
(N'ZH-GT-TOI',9,10,DATEADD(day,14+(3-DATEDIFF(day,0,DATEADD(day,14,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,14+(3-DATEDIFF(day,0,DATEADD(day,14,@today))%7+7)%7,@today)),N'Thứ 3, Thứ 5 · 20:00 – 21:30',N'Cơ sở Lê Lợi',N'NN1',18,1),
(N'ZH-GT-CUOITUAN',9,10,DATEADD(day,16+(5-DATEDIFF(day,0,DATEADD(day,16,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,16+(5-DATEDIFF(day,0,DATEADD(day,16,@today))%7+7)%7,@today)),N'Thứ 7, Chủ nhật · 10:15 – 12:15',N'Cơ sở Lê Lợi',N'NN1',18,1),
(N'KO-CB-SANG',10,11,DATEADD(day,18+(0-DATEDIFF(day,0,DATEADD(day,18,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,18+(0-DATEDIFF(day,0,DATEADD(day,18,@today))%7+7)%7,@today)),N'Thứ 2, Thứ 4 · 08:00 – 09:30',N'Cơ sở Quang Trung',N'NN2',18,1),
(N'KO-CB-TOI',10,11,DATEADD(day,14+(3-DATEDIFF(day,0,DATEADD(day,14,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,14+(3-DATEDIFF(day,0,DATEADD(day,14,@today))%7+7)%7,@today)),N'Thứ 3, Thứ 5 · 18:30 – 20:00',N'Cơ sở Quang Trung',N'NN2',18,1),
(N'KO-CB-CUOITUAN',10,11,DATEADD(day,16+(5-DATEDIFF(day,0,DATEADD(day,16,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,16+(5-DATEDIFF(day,0,DATEADD(day,16,@today))%7+7)%7,@today)),N'Thứ 7, Chủ nhật · 08:00 – 10:00',N'Cơ sở Quang Trung',N'NN2',18,1),
(N'KO-GT-SANG',11,11,DATEADD(day,18+(0-DATEDIFF(day,0,DATEADD(day,18,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,18+(0-DATEDIFF(day,0,DATEADD(day,18,@today))%7+7)%7,@today)),N'Thứ 2, Thứ 4 · 10:00 – 11:30',N'Cơ sở Quang Trung',N'NN2',18,1),
(N'KO-GT-TOI',11,11,DATEADD(day,14+(3-DATEDIFF(day,0,DATEADD(day,14,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,14+(3-DATEDIFF(day,0,DATEADD(day,14,@today))%7+7)%7,@today)),N'Thứ 3, Thứ 5 · 20:00 – 21:30',N'Cơ sở Quang Trung',N'NN2',18,1),
(N'KO-GT-CUOITUAN',11,11,DATEADD(day,16+(5-DATEDIFF(day,0,DATEADD(day,16,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,16+(5-DATEDIFF(day,0,DATEADD(day,16,@today))%7+7)%7,@today)),N'Thứ 7, Chủ nhật · 10:15 – 12:15',N'Cơ sở Quang Trung',N'NN2',18,1),
(N'JA-CB-SANG',12,12,DATEADD(day,18+(0-DATEDIFF(day,0,DATEADD(day,18,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,18+(0-DATEDIFF(day,0,DATEADD(day,18,@today))%7+7)%7,@today)),N'Thứ 2, Thứ 4 · 08:00 – 09:30',N'Cơ sở Lê Lợi',N'NN3',18,1),
(N'JA-CB-TOI',12,12,DATEADD(day,14+(3-DATEDIFF(day,0,DATEADD(day,14,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,14+(3-DATEDIFF(day,0,DATEADD(day,14,@today))%7+7)%7,@today)),N'Thứ 3, Thứ 5 · 18:30 – 20:00',N'Cơ sở Lê Lợi',N'NN3',18,1),
(N'JA-CB-CUOITUAN',12,12,DATEADD(day,16+(5-DATEDIFF(day,0,DATEADD(day,16,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,16+(5-DATEDIFF(day,0,DATEADD(day,16,@today))%7+7)%7,@today)),N'Thứ 7, Chủ nhật · 08:00 – 10:00',N'Cơ sở Lê Lợi',N'NN3',18,1),
(N'JA-GT-SANG',13,12,DATEADD(day,18+(0-DATEDIFF(day,0,DATEADD(day,18,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,18+(0-DATEDIFF(day,0,DATEADD(day,18,@today))%7+7)%7,@today)),N'Thứ 2, Thứ 4 · 10:00 – 11:30',N'Cơ sở Lê Lợi',N'NN3',18,1),
(N'JA-GT-TOI',13,12,DATEADD(day,14+(3-DATEDIFF(day,0,DATEADD(day,14,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,14+(3-DATEDIFF(day,0,DATEADD(day,14,@today))%7+7)%7,@today)),N'Thứ 3, Thứ 5 · 20:00 – 21:30',N'Cơ sở Lê Lợi',N'NN3',18,1),
(N'JA-GT-CUOITUAN',13,12,DATEADD(day,16+(5-DATEDIFF(day,0,DATEADD(day,16,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,16+(5-DATEDIFF(day,0,DATEADD(day,16,@today))%7+7)%7,@today)),N'Thứ 7, Chủ nhật · 10:15 – 12:15',N'Cơ sở Lê Lợi',N'NN3',18,1),
(N'FR-CB-SANG',14,13,DATEADD(day,18+(0-DATEDIFF(day,0,DATEADD(day,18,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,18+(0-DATEDIFF(day,0,DATEADD(day,18,@today))%7+7)%7,@today)),N'Thứ 2, Thứ 4 · 08:00 – 09:30',N'Cơ sở Quang Trung',N'NN4',18,1),
(N'FR-CB-TOI',14,13,DATEADD(day,14+(3-DATEDIFF(day,0,DATEADD(day,14,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,14+(3-DATEDIFF(day,0,DATEADD(day,14,@today))%7+7)%7,@today)),N'Thứ 3, Thứ 5 · 18:30 – 20:00',N'Cơ sở Quang Trung',N'NN4',18,1),
(N'FR-CB-CUOITUAN',14,13,DATEADD(day,16+(5-DATEDIFF(day,0,DATEADD(day,16,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,16+(5-DATEDIFF(day,0,DATEADD(day,16,@today))%7+7)%7,@today)),N'Thứ 7, Chủ nhật · 08:00 – 10:00',N'Cơ sở Quang Trung',N'NN4',18,1),
(N'FR-GT-SANG',15,13,DATEADD(day,18+(0-DATEDIFF(day,0,DATEADD(day,18,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,18+(0-DATEDIFF(day,0,DATEADD(day,18,@today))%7+7)%7,@today)),N'Thứ 2, Thứ 4 · 10:00 – 11:30',N'Cơ sở Quang Trung',N'NN4',18,1),
(N'FR-GT-TOI',15,13,DATEADD(day,14+(3-DATEDIFF(day,0,DATEADD(day,14,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,14+(3-DATEDIFF(day,0,DATEADD(day,14,@today))%7+7)%7,@today)),N'Thứ 3, Thứ 5 · 20:00 – 21:30',N'Cơ sở Quang Trung',N'NN4',18,1),
(N'FR-GT-CUOITUAN',15,13,DATEADD(day,16+(5-DATEDIFF(day,0,DATEADD(day,16,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,16+(5-DATEDIFF(day,0,DATEADD(day,16,@today))%7+7)%7,@today)),N'Thứ 7, Chủ nhật · 10:15 – 12:15',N'Cơ sở Quang Trung',N'NN4',18,1),
(N'DE-CB-SANG',16,14,DATEADD(day,18+(0-DATEDIFF(day,0,DATEADD(day,18,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,18+(0-DATEDIFF(day,0,DATEADD(day,18,@today))%7+7)%7,@today)),N'Thứ 2, Thứ 4 · 08:00 – 09:30',N'Cơ sở Lê Lợi',N'NN5',18,1),
(N'DE-CB-TOI',16,14,DATEADD(day,14+(3-DATEDIFF(day,0,DATEADD(day,14,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,14+(3-DATEDIFF(day,0,DATEADD(day,14,@today))%7+7)%7,@today)),N'Thứ 3, Thứ 5 · 18:30 – 20:00',N'Cơ sở Lê Lợi',N'NN5',18,1),
(N'DE-CB-CUOITUAN',16,14,DATEADD(day,16+(5-DATEDIFF(day,0,DATEADD(day,16,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,16+(5-DATEDIFF(day,0,DATEADD(day,16,@today))%7+7)%7,@today)),N'Thứ 7, Chủ nhật · 08:00 – 10:00',N'Cơ sở Lê Lợi',N'NN5',18,1),
(N'DE-GT-SANG',17,14,DATEADD(day,18+(0-DATEDIFF(day,0,DATEADD(day,18,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,18+(0-DATEDIFF(day,0,DATEADD(day,18,@today))%7+7)%7,@today)),N'Thứ 2, Thứ 4 · 10:00 – 11:30',N'Cơ sở Lê Lợi',N'NN5',18,1),
(N'DE-GT-TOI',17,14,DATEADD(day,14+(3-DATEDIFF(day,0,DATEADD(day,14,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,14+(3-DATEDIFF(day,0,DATEADD(day,14,@today))%7+7)%7,@today)),N'Thứ 3, Thứ 5 · 20:00 – 21:30',N'Cơ sở Lê Lợi',N'NN5',18,1),
(N'DE-GT-CUOITUAN',17,14,DATEADD(day,16+(5-DATEDIFF(day,0,DATEADD(day,16,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,16+(5-DATEDIFF(day,0,DATEADD(day,16,@today))%7+7)%7,@today)),N'Thứ 7, Chủ nhật · 10:15 – 12:15',N'Cơ sở Lê Lợi',N'NN5',18,1),
(N'IT-CB-SANG',18,15,DATEADD(day,18+(0-DATEDIFF(day,0,DATEADD(day,18,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,18+(0-DATEDIFF(day,0,DATEADD(day,18,@today))%7+7)%7,@today)),N'Thứ 2, Thứ 4 · 08:00 – 09:30',N'Cơ sở Quang Trung',N'NN6',18,1),
(N'IT-CB-TOI',18,15,DATEADD(day,14+(3-DATEDIFF(day,0,DATEADD(day,14,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,14+(3-DATEDIFF(day,0,DATEADD(day,14,@today))%7+7)%7,@today)),N'Thứ 3, Thứ 5 · 18:30 – 20:00',N'Cơ sở Quang Trung',N'NN6',18,1),
(N'IT-CB-CUOITUAN',18,15,DATEADD(day,16+(5-DATEDIFF(day,0,DATEADD(day,16,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,16+(5-DATEDIFF(day,0,DATEADD(day,16,@today))%7+7)%7,@today)),N'Thứ 7, Chủ nhật · 08:00 – 10:00',N'Cơ sở Quang Trung',N'NN6',18,1),
(N'IT-GT-SANG',19,15,DATEADD(day,18+(0-DATEDIFF(day,0,DATEADD(day,18,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,18+(0-DATEDIFF(day,0,DATEADD(day,18,@today))%7+7)%7,@today)),N'Thứ 2, Thứ 4 · 10:00 – 11:30',N'Cơ sở Quang Trung',N'NN6',18,1),
(N'IT-GT-TOI',19,15,DATEADD(day,14+(3-DATEDIFF(day,0,DATEADD(day,14,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,14+(3-DATEDIFF(day,0,DATEADD(day,14,@today))%7+7)%7,@today)),N'Thứ 3, Thứ 5 · 20:00 – 21:30',N'Cơ sở Quang Trung',N'NN6',18,1),
(N'IT-GT-CUOITUAN',19,15,DATEADD(day,16+(5-DATEDIFF(day,0,DATEADD(day,16,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,16+(5-DATEDIFF(day,0,DATEADD(day,16,@today))%7+7)%7,@today)),N'Thứ 7, Chủ nhật · 10:15 – 12:15',N'Cơ sở Quang Trung',N'NN6',18,1),
(N'ES-CB-SANG',20,16,DATEADD(day,18+(0-DATEDIFF(day,0,DATEADD(day,18,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,18+(0-DATEDIFF(day,0,DATEADD(day,18,@today))%7+7)%7,@today)),N'Thứ 2, Thứ 4 · 08:00 – 09:30',N'Cơ sở Lê Lợi',N'NN7',18,1),
(N'ES-CB-TOI',20,16,DATEADD(day,14+(3-DATEDIFF(day,0,DATEADD(day,14,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,14+(3-DATEDIFF(day,0,DATEADD(day,14,@today))%7+7)%7,@today)),N'Thứ 3, Thứ 5 · 18:30 – 20:00',N'Cơ sở Lê Lợi',N'NN7',18,1),
(N'ES-CB-CUOITUAN',20,16,DATEADD(day,16+(5-DATEDIFF(day,0,DATEADD(day,16,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,16+(5-DATEDIFF(day,0,DATEADD(day,16,@today))%7+7)%7,@today)),N'Thứ 7, Chủ nhật · 08:00 – 10:00',N'Cơ sở Lê Lợi',N'NN7',18,1),
(N'ES-GT-SANG',21,16,DATEADD(day,18+(0-DATEDIFF(day,0,DATEADD(day,18,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,18+(0-DATEDIFF(day,0,DATEADD(day,18,@today))%7+7)%7,@today)),N'Thứ 2, Thứ 4 · 10:00 – 11:30',N'Cơ sở Lê Lợi',N'NN7',18,1),
(N'ES-GT-TOI',21,16,DATEADD(day,14+(3-DATEDIFF(day,0,DATEADD(day,14,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,14+(3-DATEDIFF(day,0,DATEADD(day,14,@today))%7+7)%7,@today)),N'Thứ 3, Thứ 5 · 20:00 – 21:30',N'Cơ sở Lê Lợi',N'NN7',18,1),
(N'ES-GT-CUOITUAN',21,16,DATEADD(day,16+(5-DATEDIFF(day,0,DATEADD(day,16,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,16+(5-DATEDIFF(day,0,DATEADD(day,16,@today))%7+7)%7,@today)),N'Thứ 7, Chủ nhật · 10:15 – 12:15',N'Cơ sở Lê Lợi',N'NN7',18,1),
(N'PT-CB-SANG',22,17,DATEADD(day,18+(0-DATEDIFF(day,0,DATEADD(day,18,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,18+(0-DATEDIFF(day,0,DATEADD(day,18,@today))%7+7)%7,@today)),N'Thứ 2, Thứ 4 · 08:00 – 09:30',N'Cơ sở Quang Trung',N'NN8',18,1),
(N'PT-CB-TOI',22,17,DATEADD(day,14+(3-DATEDIFF(day,0,DATEADD(day,14,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,14+(3-DATEDIFF(day,0,DATEADD(day,14,@today))%7+7)%7,@today)),N'Thứ 3, Thứ 5 · 18:30 – 20:00',N'Cơ sở Quang Trung',N'NN8',18,1),
(N'PT-CB-CUOITUAN',22,17,DATEADD(day,16+(5-DATEDIFF(day,0,DATEADD(day,16,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,16+(5-DATEDIFF(day,0,DATEADD(day,16,@today))%7+7)%7,@today)),N'Thứ 7, Chủ nhật · 08:00 – 10:00',N'Cơ sở Quang Trung',N'NN8',18,1),
(N'PT-GT-SANG',23,17,DATEADD(day,18+(0-DATEDIFF(day,0,DATEADD(day,18,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,18+(0-DATEDIFF(day,0,DATEADD(day,18,@today))%7+7)%7,@today)),N'Thứ 2, Thứ 4 · 10:00 – 11:30',N'Cơ sở Quang Trung',N'NN8',18,1),
(N'PT-GT-TOI',23,17,DATEADD(day,14+(3-DATEDIFF(day,0,DATEADD(day,14,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,14+(3-DATEDIFF(day,0,DATEADD(day,14,@today))%7+7)%7,@today)),N'Thứ 3, Thứ 5 · 20:00 – 21:30',N'Cơ sở Quang Trung',N'NN8',18,1),
(N'PT-GT-CUOITUAN',23,17,DATEADD(day,16+(5-DATEDIFF(day,0,DATEADD(day,16,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,16+(5-DATEDIFF(day,0,DATEADD(day,16,@today))%7+7)%7,@today)),N'Thứ 7, Chủ nhật · 10:15 – 12:15',N'Cơ sở Quang Trung',N'NN8',18,1),
(N'RU-CB-SANG',24,18,DATEADD(day,18+(0-DATEDIFF(day,0,DATEADD(day,18,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,18+(0-DATEDIFF(day,0,DATEADD(day,18,@today))%7+7)%7,@today)),N'Thứ 2, Thứ 4 · 08:00 – 09:30',N'Cơ sở Lê Lợi',N'NN9',18,1),
(N'RU-CB-TOI',24,18,DATEADD(day,14+(3-DATEDIFF(day,0,DATEADD(day,14,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,14+(3-DATEDIFF(day,0,DATEADD(day,14,@today))%7+7)%7,@today)),N'Thứ 3, Thứ 5 · 18:30 – 20:00',N'Cơ sở Lê Lợi',N'NN9',18,1),
(N'RU-CB-CUOITUAN',24,18,DATEADD(day,16+(5-DATEDIFF(day,0,DATEADD(day,16,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,16+(5-DATEDIFF(day,0,DATEADD(day,16,@today))%7+7)%7,@today)),N'Thứ 7, Chủ nhật · 08:00 – 10:00',N'Cơ sở Lê Lợi',N'NN9',18,1),
(N'RU-GT-SANG',25,18,DATEADD(day,18+(0-DATEDIFF(day,0,DATEADD(day,18,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,18+(0-DATEDIFF(day,0,DATEADD(day,18,@today))%7+7)%7,@today)),N'Thứ 2, Thứ 4 · 10:00 – 11:30',N'Cơ sở Lê Lợi',N'NN9',18,1),
(N'RU-GT-TOI',25,18,DATEADD(day,14+(3-DATEDIFF(day,0,DATEADD(day,14,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,14+(3-DATEDIFF(day,0,DATEADD(day,14,@today))%7+7)%7,@today)),N'Thứ 3, Thứ 5 · 20:00 – 21:30',N'Cơ sở Lê Lợi',N'NN9',18,1),
(N'RU-GT-CUOITUAN',25,18,DATEADD(day,16+(5-DATEDIFF(day,0,DATEADD(day,16,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,16+(5-DATEDIFF(day,0,DATEADD(day,16,@today))%7+7)%7,@today)),N'Thứ 7, Chủ nhật · 10:15 – 12:15',N'Cơ sở Lê Lợi',N'NN9',18,1),
(N'AR-CB-SANG',26,19,DATEADD(day,18+(0-DATEDIFF(day,0,DATEADD(day,18,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,18+(0-DATEDIFF(day,0,DATEADD(day,18,@today))%7+7)%7,@today)),N'Thứ 2, Thứ 4 · 08:00 – 09:30',N'Cơ sở Quang Trung',N'NN10',18,1),
(N'AR-CB-TOI',26,19,DATEADD(day,14+(3-DATEDIFF(day,0,DATEADD(day,14,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,14+(3-DATEDIFF(day,0,DATEADD(day,14,@today))%7+7)%7,@today)),N'Thứ 3, Thứ 5 · 18:30 – 20:00',N'Cơ sở Quang Trung',N'NN10',18,1),
(N'AR-CB-CUOITUAN',26,19,DATEADD(day,16+(5-DATEDIFF(day,0,DATEADD(day,16,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,16+(5-DATEDIFF(day,0,DATEADD(day,16,@today))%7+7)%7,@today)),N'Thứ 7, Chủ nhật · 08:00 – 10:00',N'Cơ sở Quang Trung',N'NN10',18,1),
(N'AR-GT-SANG',27,19,DATEADD(day,18+(0-DATEDIFF(day,0,DATEADD(day,18,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,18+(0-DATEDIFF(day,0,DATEADD(day,18,@today))%7+7)%7,@today)),N'Thứ 2, Thứ 4 · 10:00 – 11:30',N'Cơ sở Quang Trung',N'NN10',18,1),
(N'AR-GT-TOI',27,19,DATEADD(day,14+(3-DATEDIFF(day,0,DATEADD(day,14,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,14+(3-DATEDIFF(day,0,DATEADD(day,14,@today))%7+7)%7,@today)),N'Thứ 3, Thứ 5 · 20:00 – 21:30',N'Cơ sở Quang Trung',N'NN10',18,1),
(N'AR-GT-CUOITUAN',27,19,DATEADD(day,16+(5-DATEDIFF(day,0,DATEADD(day,16,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,16+(5-DATEDIFF(day,0,DATEADD(day,16,@today))%7+7)%7,@today)),N'Thứ 7, Chủ nhật · 10:15 – 12:15',N'Cơ sở Quang Trung',N'NN10',18,1),
(N'HI-CB-SANG',28,20,DATEADD(day,18+(0-DATEDIFF(day,0,DATEADD(day,18,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,18+(0-DATEDIFF(day,0,DATEADD(day,18,@today))%7+7)%7,@today)),N'Thứ 2, Thứ 4 · 08:00 – 09:30',N'Cơ sở Lê Lợi',N'NN11',18,1),
(N'HI-CB-TOI',28,20,DATEADD(day,14+(3-DATEDIFF(day,0,DATEADD(day,14,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,14+(3-DATEDIFF(day,0,DATEADD(day,14,@today))%7+7)%7,@today)),N'Thứ 3, Thứ 5 · 18:30 – 20:00',N'Cơ sở Lê Lợi',N'NN11',18,1),
(N'HI-CB-CUOITUAN',28,20,DATEADD(day,16+(5-DATEDIFF(day,0,DATEADD(day,16,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,16+(5-DATEDIFF(day,0,DATEADD(day,16,@today))%7+7)%7,@today)),N'Thứ 7, Chủ nhật · 08:00 – 10:00',N'Cơ sở Lê Lợi',N'NN11',18,1),
(N'HI-GT-SANG',29,20,DATEADD(day,18+(0-DATEDIFF(day,0,DATEADD(day,18,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,18+(0-DATEDIFF(day,0,DATEADD(day,18,@today))%7+7)%7,@today)),N'Thứ 2, Thứ 4 · 10:00 – 11:30',N'Cơ sở Lê Lợi',N'NN11',18,1),
(N'HI-GT-TOI',29,20,DATEADD(day,14+(3-DATEDIFF(day,0,DATEADD(day,14,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,14+(3-DATEDIFF(day,0,DATEADD(day,14,@today))%7+7)%7,@today)),N'Thứ 3, Thứ 5 · 20:00 – 21:30',N'Cơ sở Lê Lợi',N'NN11',18,1),
(N'HI-GT-CUOITUAN',29,20,DATEADD(day,16+(5-DATEDIFF(day,0,DATEADD(day,16,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,16+(5-DATEDIFF(day,0,DATEADD(day,16,@today))%7+7)%7,@today)),N'Thứ 7, Chủ nhật · 10:15 – 12:15',N'Cơ sở Lê Lợi',N'NN11',18,1),
(N'TH-CB-SANG',30,21,DATEADD(day,18+(0-DATEDIFF(day,0,DATEADD(day,18,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,18+(0-DATEDIFF(day,0,DATEADD(day,18,@today))%7+7)%7,@today)),N'Thứ 2, Thứ 4 · 08:00 – 09:30',N'Cơ sở Quang Trung',N'NN12',18,1),
(N'TH-CB-TOI',30,21,DATEADD(day,14+(3-DATEDIFF(day,0,DATEADD(day,14,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,14+(3-DATEDIFF(day,0,DATEADD(day,14,@today))%7+7)%7,@today)),N'Thứ 3, Thứ 5 · 18:30 – 20:00',N'Cơ sở Quang Trung',N'NN12',18,1),
(N'TH-CB-CUOITUAN',30,21,DATEADD(day,16+(5-DATEDIFF(day,0,DATEADD(day,16,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,16+(5-DATEDIFF(day,0,DATEADD(day,16,@today))%7+7)%7,@today)),N'Thứ 7, Chủ nhật · 08:00 – 10:00',N'Cơ sở Quang Trung',N'NN12',18,1),
(N'TH-GT-SANG',31,21,DATEADD(day,18+(0-DATEDIFF(day,0,DATEADD(day,18,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,18+(0-DATEDIFF(day,0,DATEADD(day,18,@today))%7+7)%7,@today)),N'Thứ 2, Thứ 4 · 10:00 – 11:30',N'Cơ sở Quang Trung',N'NN12',18,1),
(N'TH-GT-TOI',31,21,DATEADD(day,14+(3-DATEDIFF(day,0,DATEADD(day,14,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,14+(3-DATEDIFF(day,0,DATEADD(day,14,@today))%7+7)%7,@today)),N'Thứ 3, Thứ 5 · 20:00 – 21:30',N'Cơ sở Quang Trung',N'NN12',18,1),
(N'TH-GT-CUOITUAN',31,21,DATEADD(day,16+(5-DATEDIFF(day,0,DATEADD(day,16,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,16+(5-DATEDIFF(day,0,DATEADD(day,16,@today))%7+7)%7,@today)),N'Thứ 7, Chủ nhật · 10:15 – 12:15',N'Cơ sở Quang Trung',N'NN12',18,1),
(N'ID-CB-SANG',32,22,DATEADD(day,18+(0-DATEDIFF(day,0,DATEADD(day,18,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,18+(0-DATEDIFF(day,0,DATEADD(day,18,@today))%7+7)%7,@today)),N'Thứ 2, Thứ 4 · 08:00 – 09:30',N'Cơ sở Lê Lợi',N'NN13',18,1),
(N'ID-CB-TOI',32,22,DATEADD(day,14+(3-DATEDIFF(day,0,DATEADD(day,14,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,14+(3-DATEDIFF(day,0,DATEADD(day,14,@today))%7+7)%7,@today)),N'Thứ 3, Thứ 5 · 18:30 – 20:00',N'Cơ sở Lê Lợi',N'NN13',18,1),
(N'ID-CB-CUOITUAN',32,22,DATEADD(day,16+(5-DATEDIFF(day,0,DATEADD(day,16,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,16+(5-DATEDIFF(day,0,DATEADD(day,16,@today))%7+7)%7,@today)),N'Thứ 7, Chủ nhật · 08:00 – 10:00',N'Cơ sở Lê Lợi',N'NN13',18,1),
(N'ID-GT-SANG',33,22,DATEADD(day,18+(0-DATEDIFF(day,0,DATEADD(day,18,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,18+(0-DATEDIFF(day,0,DATEADD(day,18,@today))%7+7)%7,@today)),N'Thứ 2, Thứ 4 · 10:00 – 11:30',N'Cơ sở Lê Lợi',N'NN13',18,1),
(N'ID-GT-TOI',33,22,DATEADD(day,14+(3-DATEDIFF(day,0,DATEADD(day,14,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,14+(3-DATEDIFF(day,0,DATEADD(day,14,@today))%7+7)%7,@today)),N'Thứ 3, Thứ 5 · 20:00 – 21:30',N'Cơ sở Lê Lợi',N'NN13',18,1),
(N'ID-GT-CUOITUAN',33,22,DATEADD(day,16+(5-DATEDIFF(day,0,DATEADD(day,16,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,16+(5-DATEDIFF(day,0,DATEADD(day,16,@today))%7+7)%7,@today)),N'Thứ 7, Chủ nhật · 10:15 – 12:15',N'Cơ sở Lê Lợi',N'NN13',18,1),
(N'VI-CB-SANG',34,23,DATEADD(day,18+(0-DATEDIFF(day,0,DATEADD(day,18,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,18+(0-DATEDIFF(day,0,DATEADD(day,18,@today))%7+7)%7,@today)),N'Thứ 2, Thứ 4 · 08:00 – 09:30',N'Cơ sở Quang Trung',N'NN14',18,1),
(N'VI-CB-TOI',34,23,DATEADD(day,14+(3-DATEDIFF(day,0,DATEADD(day,14,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,14+(3-DATEDIFF(day,0,DATEADD(day,14,@today))%7+7)%7,@today)),N'Thứ 3, Thứ 5 · 18:30 – 20:00',N'Cơ sở Quang Trung',N'NN14',18,1),
(N'VI-CB-CUOITUAN',34,23,DATEADD(day,16+(5-DATEDIFF(day,0,DATEADD(day,16,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,16+(5-DATEDIFF(day,0,DATEADD(day,16,@today))%7+7)%7,@today)),N'Thứ 7, Chủ nhật · 08:00 – 10:00',N'Cơ sở Quang Trung',N'NN14',18,1),
(N'VI-GT-SANG',35,23,DATEADD(day,18+(0-DATEDIFF(day,0,DATEADD(day,18,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,18+(0-DATEDIFF(day,0,DATEADD(day,18,@today))%7+7)%7,@today)),N'Thứ 2, Thứ 4 · 10:00 – 11:30',N'Cơ sở Quang Trung',N'NN14',18,1),
(N'VI-GT-TOI',35,23,DATEADD(day,14+(3-DATEDIFF(day,0,DATEADD(day,14,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,14+(3-DATEDIFF(day,0,DATEADD(day,14,@today))%7+7)%7,@today)),N'Thứ 3, Thứ 5 · 20:00 – 21:30',N'Cơ sở Quang Trung',N'NN14',18,1),
(N'VI-GT-CUOITUAN',35,23,DATEADD(day,16+(5-DATEDIFF(day,0,DATEADD(day,16,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,16+(5-DATEDIFF(day,0,DATEADD(day,16,@today))%7+7)%7,@today)),N'Thứ 7, Chủ nhật · 10:15 – 12:15',N'Cơ sở Quang Trung',N'NN14',18,1),
(N'TR-CB-SANG',36,24,DATEADD(day,18+(0-DATEDIFF(day,0,DATEADD(day,18,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,18+(0-DATEDIFF(day,0,DATEADD(day,18,@today))%7+7)%7,@today)),N'Thứ 2, Thứ 4 · 08:00 – 09:30',N'Cơ sở Lê Lợi',N'NN15',18,1),
(N'TR-CB-TOI',36,24,DATEADD(day,14+(3-DATEDIFF(day,0,DATEADD(day,14,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,14+(3-DATEDIFF(day,0,DATEADD(day,14,@today))%7+7)%7,@today)),N'Thứ 3, Thứ 5 · 18:30 – 20:00',N'Cơ sở Lê Lợi',N'NN15',18,1),
(N'TR-CB-CUOITUAN',36,24,DATEADD(day,16+(5-DATEDIFF(day,0,DATEADD(day,16,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,16+(5-DATEDIFF(day,0,DATEADD(day,16,@today))%7+7)%7,@today)),N'Thứ 7, Chủ nhật · 08:00 – 10:00',N'Cơ sở Lê Lợi',N'NN15',18,1),
(N'TR-GT-SANG',37,24,DATEADD(day,18+(0-DATEDIFF(day,0,DATEADD(day,18,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,18+(0-DATEDIFF(day,0,DATEADD(day,18,@today))%7+7)%7,@today)),N'Thứ 2, Thứ 4 · 10:00 – 11:30',N'Cơ sở Lê Lợi',N'NN15',18,1),
(N'TR-GT-TOI',37,24,DATEADD(day,14+(3-DATEDIFF(day,0,DATEADD(day,14,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,14+(3-DATEDIFF(day,0,DATEADD(day,14,@today))%7+7)%7,@today)),N'Thứ 3, Thứ 5 · 20:00 – 21:30',N'Cơ sở Lê Lợi',N'NN15',18,1),
(N'TR-GT-CUOITUAN',37,24,DATEADD(day,16+(5-DATEDIFF(day,0,DATEADD(day,16,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,16+(5-DATEDIFF(day,0,DATEADD(day,16,@today))%7+7)%7,@today)),N'Thứ 7, Chủ nhật · 10:15 – 12:15',N'Cơ sở Lê Lợi',N'NN15',18,1),
(N'EN-C1-1',38,1,DATEADD(day,25+(0-DATEDIFF(day,0,DATEADD(day,25,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,25+(0-DATEDIFF(day,0,DATEADD(day,25,@today))%7+7)%7,@today)),N'Thứ 2, Thứ 4 · 08:00 – 09:30',N'Cơ sở Lê Lợi',N'LV-en-C1',18,1),
(N'EN-C1-2',38,1,DATEADD(day,21+(3-DATEDIFF(day,0,DATEADD(day,21,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,21+(3-DATEDIFF(day,0,DATEADD(day,21,@today))%7+7)%7,@today)),N'Thứ 3, Thứ 5 · 18:00 – 19:30',N'Cơ sở Lê Lợi',N'LV-en-C1',18,1),
(N'EN-C1-3',38,1,DATEADD(day,23+(5-DATEDIFF(day,0,DATEADD(day,23,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,23+(5-DATEDIFF(day,0,DATEADD(day,23,@today))%7+7)%7,@today)),N'Thứ 7 · 08:00 – 09:30',N'Cơ sở Lê Lợi',N'LV-en-C1',18,1),
(N'EN-C2-1',39,1,DATEADD(day,25+(0-DATEDIFF(day,0,DATEADD(day,25,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,25+(0-DATEDIFF(day,0,DATEADD(day,25,@today))%7+7)%7,@today)),N'Thứ 2, Thứ 4 · 10:00 – 11:30',N'Cơ sở Lê Lợi',N'LV-en-C2',18,1),
(N'EN-C2-2',39,1,DATEADD(day,21+(3-DATEDIFF(day,0,DATEADD(day,21,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,21+(3-DATEDIFF(day,0,DATEADD(day,21,@today))%7+7)%7,@today)),N'Thứ 3, Thứ 5 · 19:30 – 21:00',N'Cơ sở Lê Lợi',N'LV-en-C2',18,1),
(N'EN-C2-3',39,1,DATEADD(day,23+(5-DATEDIFF(day,0,DATEADD(day,23,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,23+(5-DATEDIFF(day,0,DATEADD(day,23,@today))%7+7)%7,@today)),N'Thứ 7 · 10:00 – 11:30',N'Cơ sở Lê Lợi',N'LV-en-C2',18,1),
(N'ZH-HSK3-1',40,10,DATEADD(day,21+(3-DATEDIFF(day,0,DATEADD(day,21,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,21+(3-DATEDIFF(day,0,DATEADD(day,21,@today))%7+7)%7,@today)),N'Thứ 3, Thứ 5 · 08:00 – 09:30',N'Cơ sở Lê Lợi',N'LV-zh-HSK3',18,1),
(N'ZH-HSK3-2',40,10,DATEADD(day,25+(0-DATEDIFF(day,0,DATEADD(day,25,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,25+(0-DATEDIFF(day,0,DATEADD(day,25,@today))%7+7)%7,@today)),N'Thứ 2, Thứ 4 · 18:00 – 19:30',N'Cơ sở Lê Lợi',N'LV-zh-HSK3',18,1),
(N'ZH-HSK3-3',40,10,DATEADD(day,23+(5-DATEDIFF(day,0,DATEADD(day,23,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,23+(5-DATEDIFF(day,0,DATEADD(day,23,@today))%7+7)%7,@today)),N'Thứ 7 · 13:30 – 15:00',N'Cơ sở Lê Lợi',N'LV-zh-HSK3',18,1),
(N'ZH-HSK4-1',41,10,DATEADD(day,21+(3-DATEDIFF(day,0,DATEADD(day,21,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,21+(3-DATEDIFF(day,0,DATEADD(day,21,@today))%7+7)%7,@today)),N'Thứ 3, Thứ 5 · 10:00 – 11:30',N'Cơ sở Lê Lợi',N'LV-zh-HSK4',18,1),
(N'ZH-HSK4-2',41,10,DATEADD(day,25+(0-DATEDIFF(day,0,DATEADD(day,25,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,25+(0-DATEDIFF(day,0,DATEADD(day,25,@today))%7+7)%7,@today)),N'Thứ 2, Thứ 4 · 19:30 – 21:00',N'Cơ sở Lê Lợi',N'LV-zh-HSK4',18,1),
(N'ZH-HSK4-3',41,10,DATEADD(day,23+(5-DATEDIFF(day,0,DATEADD(day,23,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,23+(5-DATEDIFF(day,0,DATEADD(day,23,@today))%7+7)%7,@today)),N'Thứ 7 · 15:30 – 17:00',N'Cơ sở Lê Lợi',N'LV-zh-HSK4',18,1),
(N'ZH-HSK5-1',42,10,DATEADD(day,22+(4-DATEDIFF(day,0,DATEADD(day,22,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,22+(4-DATEDIFF(day,0,DATEADD(day,22,@today))%7+7)%7,@today)),N'Thứ 6 · 08:00 – 09:30',N'Cơ sở Lê Lợi',N'LV-zh-HSK5',18,1),
(N'ZH-HSK5-2',42,10,DATEADD(day,22+(4-DATEDIFF(day,0,DATEADD(day,22,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,22+(4-DATEDIFF(day,0,DATEADD(day,22,@today))%7+7)%7,@today)),N'Thứ 6 · 18:00 – 19:30',N'Cơ sở Lê Lợi',N'LV-zh-HSK5',18,1),
(N'ZH-HSK5-3',42,10,DATEADD(day,23+(5-DATEDIFF(day,0,DATEADD(day,23,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,23+(5-DATEDIFF(day,0,DATEADD(day,23,@today))%7+7)%7,@today)),N'Thứ 7 · 18:00 – 19:30',N'Cơ sở Lê Lợi',N'LV-zh-HSK5',18,1),
(N'ZH-HSK6-1',43,10,DATEADD(day,22+(4-DATEDIFF(day,0,DATEADD(day,22,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,22+(4-DATEDIFF(day,0,DATEADD(day,22,@today))%7+7)%7,@today)),N'Thứ 6 · 10:00 – 11:30',N'Cơ sở Lê Lợi',N'LV-zh-HSK6',18,1),
(N'ZH-HSK6-2',43,10,DATEADD(day,22+(4-DATEDIFF(day,0,DATEADD(day,22,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,22+(4-DATEDIFF(day,0,DATEADD(day,22,@today))%7+7)%7,@today)),N'Thứ 6 · 19:30 – 21:00',N'Cơ sở Lê Lợi',N'LV-zh-HSK6',18,1),
(N'ZH-HSK6-3',43,10,DATEADD(day,23+(5-DATEDIFF(day,0,DATEADD(day,23,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,23+(5-DATEDIFF(day,0,DATEADD(day,23,@today))%7+7)%7,@today)),N'Thứ 7 · 19:30 – 21:00',N'Cơ sở Lê Lợi',N'LV-zh-HSK6',18,1),
(N'ZH-HSK7-9-1',44,10,DATEADD(day,25+(0-DATEDIFF(day,0,DATEADD(day,25,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,25+(0-DATEDIFF(day,0,DATEADD(day,25,@today))%7+7)%7,@today)),N'Thứ 2, Thứ 4 · 13:30 – 15:00',N'Cơ sở Lê Lợi',N'LV-zh-HSK7-9',18,1),
(N'ZH-HSK7-9-2',44,10,DATEADD(day,24+(6-DATEDIFF(day,0,DATEADD(day,24,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,24+(6-DATEDIFF(day,0,DATEADD(day,24,@today))%7+7)%7,@today)),N'Chủ nhật · 18:00 – 19:30',N'Cơ sở Lê Lợi',N'LV-zh-HSK7-9',18,1),
(N'ZH-HSK7-9-3',44,10,DATEADD(day,24+(6-DATEDIFF(day,0,DATEADD(day,24,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,24+(6-DATEDIFF(day,0,DATEADD(day,24,@today))%7+7)%7,@today)),N'Chủ nhật · 13:30 – 15:00',N'Cơ sở Lê Lợi',N'LV-zh-HSK7-9',18,1),
(N'KO-TOPIK3-1',45,11,DATEADD(day,21+(3-DATEDIFF(day,0,DATEADD(day,21,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,21+(3-DATEDIFF(day,0,DATEADD(day,21,@today))%7+7)%7,@today)),N'Thứ 3, Thứ 5 · 08:00 – 09:30',N'Cơ sở Lê Lợi',N'LV-ko-TOPIK3',18,1),
(N'KO-TOPIK3-2',45,11,DATEADD(day,25+(0-DATEDIFF(day,0,DATEADD(day,25,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,25+(0-DATEDIFF(day,0,DATEADD(day,25,@today))%7+7)%7,@today)),N'Thứ 2, Thứ 4 · 18:00 – 19:30',N'Cơ sở Lê Lợi',N'LV-ko-TOPIK3',18,1),
(N'KO-TOPIK3-3',45,11,DATEADD(day,23+(5-DATEDIFF(day,0,DATEADD(day,23,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,23+(5-DATEDIFF(day,0,DATEADD(day,23,@today))%7+7)%7,@today)),N'Thứ 7 · 13:30 – 15:00',N'Cơ sở Lê Lợi',N'LV-ko-TOPIK3',18,1),
(N'KO-TOPIK4-1',46,11,DATEADD(day,21+(3-DATEDIFF(day,0,DATEADD(day,21,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,21+(3-DATEDIFF(day,0,DATEADD(day,21,@today))%7+7)%7,@today)),N'Thứ 3, Thứ 5 · 10:00 – 11:30',N'Cơ sở Lê Lợi',N'LV-ko-TOPIK4',18,1),
(N'KO-TOPIK4-2',46,11,DATEADD(day,25+(0-DATEDIFF(day,0,DATEADD(day,25,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,25+(0-DATEDIFF(day,0,DATEADD(day,25,@today))%7+7)%7,@today)),N'Thứ 2, Thứ 4 · 19:30 – 21:00',N'Cơ sở Lê Lợi',N'LV-ko-TOPIK4',18,1),
(N'KO-TOPIK4-3',46,11,DATEADD(day,23+(5-DATEDIFF(day,0,DATEADD(day,23,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,23+(5-DATEDIFF(day,0,DATEADD(day,23,@today))%7+7)%7,@today)),N'Thứ 7 · 15:30 – 17:00',N'Cơ sở Lê Lợi',N'LV-ko-TOPIK4',18,1),
(N'KO-TOPIK5-1',47,11,DATEADD(day,22+(4-DATEDIFF(day,0,DATEADD(day,22,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,22+(4-DATEDIFF(day,0,DATEADD(day,22,@today))%7+7)%7,@today)),N'Thứ 6 · 08:00 – 09:30',N'Cơ sở Lê Lợi',N'LV-ko-TOPIK5',18,1),
(N'KO-TOPIK5-2',47,11,DATEADD(day,22+(4-DATEDIFF(day,0,DATEADD(day,22,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,22+(4-DATEDIFF(day,0,DATEADD(day,22,@today))%7+7)%7,@today)),N'Thứ 6 · 18:00 – 19:30',N'Cơ sở Lê Lợi',N'LV-ko-TOPIK5',18,1),
(N'KO-TOPIK5-3',47,11,DATEADD(day,23+(5-DATEDIFF(day,0,DATEADD(day,23,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,23+(5-DATEDIFF(day,0,DATEADD(day,23,@today))%7+7)%7,@today)),N'Thứ 7 · 18:00 – 19:30',N'Cơ sở Lê Lợi',N'LV-ko-TOPIK5',18,1),
(N'KO-TOPIK6-1',48,11,DATEADD(day,22+(4-DATEDIFF(day,0,DATEADD(day,22,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,22+(4-DATEDIFF(day,0,DATEADD(day,22,@today))%7+7)%7,@today)),N'Thứ 6 · 10:00 – 11:30',N'Cơ sở Lê Lợi',N'LV-ko-TOPIK6',18,1),
(N'KO-TOPIK6-2',48,11,DATEADD(day,22+(4-DATEDIFF(day,0,DATEADD(day,22,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,22+(4-DATEDIFF(day,0,DATEADD(day,22,@today))%7+7)%7,@today)),N'Thứ 6 · 19:30 – 21:00',N'Cơ sở Lê Lợi',N'LV-ko-TOPIK6',18,1),
(N'KO-TOPIK6-3',48,11,DATEADD(day,23+(5-DATEDIFF(day,0,DATEADD(day,23,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,23+(5-DATEDIFF(day,0,DATEADD(day,23,@today))%7+7)%7,@today)),N'Thứ 7 · 19:30 – 21:00',N'Cơ sở Lê Lợi',N'LV-ko-TOPIK6',18,1),
(N'JA-N3-1',49,12,DATEADD(day,21+(3-DATEDIFF(day,0,DATEADD(day,21,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,21+(3-DATEDIFF(day,0,DATEADD(day,21,@today))%7+7)%7,@today)),N'Thứ 3, Thứ 5 · 08:00 – 09:30',N'Cơ sở Lê Lợi',N'LV-ja-N3',18,1),
(N'JA-N3-2',49,12,DATEADD(day,25+(0-DATEDIFF(day,0,DATEADD(day,25,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,25+(0-DATEDIFF(day,0,DATEADD(day,25,@today))%7+7)%7,@today)),N'Thứ 2, Thứ 4 · 18:00 – 19:30',N'Cơ sở Lê Lợi',N'LV-ja-N3',18,1),
(N'JA-N3-3',49,12,DATEADD(day,23+(5-DATEDIFF(day,0,DATEADD(day,23,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,23+(5-DATEDIFF(day,0,DATEADD(day,23,@today))%7+7)%7,@today)),N'Thứ 7 · 13:30 – 15:00',N'Cơ sở Lê Lợi',N'LV-ja-N3',18,1),
(N'JA-N2-1',50,12,DATEADD(day,21+(3-DATEDIFF(day,0,DATEADD(day,21,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,21+(3-DATEDIFF(day,0,DATEADD(day,21,@today))%7+7)%7,@today)),N'Thứ 3, Thứ 5 · 10:00 – 11:30',N'Cơ sở Lê Lợi',N'LV-ja-N2',18,1),
(N'JA-N2-2',50,12,DATEADD(day,25+(0-DATEDIFF(day,0,DATEADD(day,25,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,25+(0-DATEDIFF(day,0,DATEADD(day,25,@today))%7+7)%7,@today)),N'Thứ 2, Thứ 4 · 19:30 – 21:00',N'Cơ sở Lê Lợi',N'LV-ja-N2',18,1),
(N'JA-N2-3',50,12,DATEADD(day,23+(5-DATEDIFF(day,0,DATEADD(day,23,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,23+(5-DATEDIFF(day,0,DATEADD(day,23,@today))%7+7)%7,@today)),N'Thứ 7 · 15:30 – 17:00',N'Cơ sở Lê Lợi',N'LV-ja-N2',18,1),
(N'JA-N1-1',51,12,DATEADD(day,22+(4-DATEDIFF(day,0,DATEADD(day,22,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,22+(4-DATEDIFF(day,0,DATEADD(day,22,@today))%7+7)%7,@today)),N'Thứ 6 · 08:00 – 09:30',N'Cơ sở Lê Lợi',N'LV-ja-N1',18,1),
(N'JA-N1-2',51,12,DATEADD(day,22+(4-DATEDIFF(day,0,DATEADD(day,22,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,22+(4-DATEDIFF(day,0,DATEADD(day,22,@today))%7+7)%7,@today)),N'Thứ 6 · 18:00 – 19:30',N'Cơ sở Lê Lợi',N'LV-ja-N1',18,1),
(N'JA-N1-3',51,12,DATEADD(day,23+(5-DATEDIFF(day,0,DATEADD(day,23,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,23+(5-DATEDIFF(day,0,DATEADD(day,23,@today))%7+7)%7,@today)),N'Thứ 7 · 18:00 – 19:30',N'Cơ sở Lê Lợi',N'LV-ja-N1',18,1),
(N'FR-B1-1',52,13,DATEADD(day,21+(3-DATEDIFF(day,0,DATEADD(day,21,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,21+(3-DATEDIFF(day,0,DATEADD(day,21,@today))%7+7)%7,@today)),N'Thứ 3, Thứ 5 · 08:00 – 09:30',N'Cơ sở Lê Lợi',N'LV-fr-B1',18,1),
(N'FR-B1-2',52,13,DATEADD(day,25+(0-DATEDIFF(day,0,DATEADD(day,25,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,25+(0-DATEDIFF(day,0,DATEADD(day,25,@today))%7+7)%7,@today)),N'Thứ 2, Thứ 4 · 18:00 – 19:30',N'Cơ sở Lê Lợi',N'LV-fr-B1',18,1),
(N'FR-B1-3',52,13,DATEADD(day,23+(5-DATEDIFF(day,0,DATEADD(day,23,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,23+(5-DATEDIFF(day,0,DATEADD(day,23,@today))%7+7)%7,@today)),N'Thứ 7 · 13:30 – 15:00',N'Cơ sở Lê Lợi',N'LV-fr-B1',18,1),
(N'FR-B2-1',53,13,DATEADD(day,21+(3-DATEDIFF(day,0,DATEADD(day,21,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,21+(3-DATEDIFF(day,0,DATEADD(day,21,@today))%7+7)%7,@today)),N'Thứ 3, Thứ 5 · 10:00 – 11:30',N'Cơ sở Lê Lợi',N'LV-fr-B2',18,1),
(N'FR-B2-2',53,13,DATEADD(day,25+(0-DATEDIFF(day,0,DATEADD(day,25,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,25+(0-DATEDIFF(day,0,DATEADD(day,25,@today))%7+7)%7,@today)),N'Thứ 2, Thứ 4 · 19:30 – 21:00',N'Cơ sở Lê Lợi',N'LV-fr-B2',18,1),
(N'FR-B2-3',53,13,DATEADD(day,23+(5-DATEDIFF(day,0,DATEADD(day,23,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,23+(5-DATEDIFF(day,0,DATEADD(day,23,@today))%7+7)%7,@today)),N'Thứ 7 · 15:30 – 17:00',N'Cơ sở Lê Lợi',N'LV-fr-B2',18,1),
(N'FR-C1-1',54,13,DATEADD(day,22+(4-DATEDIFF(day,0,DATEADD(day,22,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,22+(4-DATEDIFF(day,0,DATEADD(day,22,@today))%7+7)%7,@today)),N'Thứ 6 · 08:00 – 09:30',N'Cơ sở Lê Lợi',N'LV-fr-C1',18,1),
(N'FR-C1-2',54,13,DATEADD(day,22+(4-DATEDIFF(day,0,DATEADD(day,22,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,22+(4-DATEDIFF(day,0,DATEADD(day,22,@today))%7+7)%7,@today)),N'Thứ 6 · 18:00 – 19:30',N'Cơ sở Lê Lợi',N'LV-fr-C1',18,1),
(N'FR-C1-3',54,13,DATEADD(day,23+(5-DATEDIFF(day,0,DATEADD(day,23,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,23+(5-DATEDIFF(day,0,DATEADD(day,23,@today))%7+7)%7,@today)),N'Thứ 7 · 18:00 – 19:30',N'Cơ sở Lê Lợi',N'LV-fr-C1',18,1),
(N'FR-C2-1',55,13,DATEADD(day,22+(4-DATEDIFF(day,0,DATEADD(day,22,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,22+(4-DATEDIFF(day,0,DATEADD(day,22,@today))%7+7)%7,@today)),N'Thứ 6 · 10:00 – 11:30',N'Cơ sở Lê Lợi',N'LV-fr-C2',18,1),
(N'FR-C2-2',55,13,DATEADD(day,22+(4-DATEDIFF(day,0,DATEADD(day,22,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,22+(4-DATEDIFF(day,0,DATEADD(day,22,@today))%7+7)%7,@today)),N'Thứ 6 · 19:30 – 21:00',N'Cơ sở Lê Lợi',N'LV-fr-C2',18,1),
(N'FR-C2-3',55,13,DATEADD(day,23+(5-DATEDIFF(day,0,DATEADD(day,23,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,23+(5-DATEDIFF(day,0,DATEADD(day,23,@today))%7+7)%7,@today)),N'Thứ 7 · 19:30 – 21:00',N'Cơ sở Lê Lợi',N'LV-fr-C2',18,1),
(N'DE-B1-1',56,14,DATEADD(day,21+(3-DATEDIFF(day,0,DATEADD(day,21,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,21+(3-DATEDIFF(day,0,DATEADD(day,21,@today))%7+7)%7,@today)),N'Thứ 3, Thứ 5 · 08:00 – 09:30',N'Cơ sở Lê Lợi',N'LV-de-B1',18,1),
(N'DE-B1-2',56,14,DATEADD(day,25+(0-DATEDIFF(day,0,DATEADD(day,25,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,25+(0-DATEDIFF(day,0,DATEADD(day,25,@today))%7+7)%7,@today)),N'Thứ 2, Thứ 4 · 18:00 – 19:30',N'Cơ sở Lê Lợi',N'LV-de-B1',18,1),
(N'DE-B1-3',56,14,DATEADD(day,23+(5-DATEDIFF(day,0,DATEADD(day,23,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,23+(5-DATEDIFF(day,0,DATEADD(day,23,@today))%7+7)%7,@today)),N'Thứ 7 · 13:30 – 15:00',N'Cơ sở Lê Lợi',N'LV-de-B1',18,1),
(N'DE-B2-1',57,14,DATEADD(day,21+(3-DATEDIFF(day,0,DATEADD(day,21,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,21+(3-DATEDIFF(day,0,DATEADD(day,21,@today))%7+7)%7,@today)),N'Thứ 3, Thứ 5 · 10:00 – 11:30',N'Cơ sở Lê Lợi',N'LV-de-B2',18,1),
(N'DE-B2-2',57,14,DATEADD(day,25+(0-DATEDIFF(day,0,DATEADD(day,25,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,25+(0-DATEDIFF(day,0,DATEADD(day,25,@today))%7+7)%7,@today)),N'Thứ 2, Thứ 4 · 19:30 – 21:00',N'Cơ sở Lê Lợi',N'LV-de-B2',18,1),
(N'DE-B2-3',57,14,DATEADD(day,23+(5-DATEDIFF(day,0,DATEADD(day,23,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,23+(5-DATEDIFF(day,0,DATEADD(day,23,@today))%7+7)%7,@today)),N'Thứ 7 · 15:30 – 17:00',N'Cơ sở Lê Lợi',N'LV-de-B2',18,1),
(N'DE-C1-1',58,14,DATEADD(day,22+(4-DATEDIFF(day,0,DATEADD(day,22,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,22+(4-DATEDIFF(day,0,DATEADD(day,22,@today))%7+7)%7,@today)),N'Thứ 6 · 08:00 – 09:30',N'Cơ sở Lê Lợi',N'LV-de-C1',18,1),
(N'DE-C1-2',58,14,DATEADD(day,22+(4-DATEDIFF(day,0,DATEADD(day,22,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,22+(4-DATEDIFF(day,0,DATEADD(day,22,@today))%7+7)%7,@today)),N'Thứ 6 · 18:00 – 19:30',N'Cơ sở Lê Lợi',N'LV-de-C1',18,1),
(N'DE-C1-3',58,14,DATEADD(day,23+(5-DATEDIFF(day,0,DATEADD(day,23,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,23+(5-DATEDIFF(day,0,DATEADD(day,23,@today))%7+7)%7,@today)),N'Thứ 7 · 18:00 – 19:30',N'Cơ sở Lê Lợi',N'LV-de-C1',18,1),
(N'DE-C2-1',59,14,DATEADD(day,22+(4-DATEDIFF(day,0,DATEADD(day,22,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,22+(4-DATEDIFF(day,0,DATEADD(day,22,@today))%7+7)%7,@today)),N'Thứ 6 · 10:00 – 11:30',N'Cơ sở Lê Lợi',N'LV-de-C2',18,1),
(N'DE-C2-2',59,14,DATEADD(day,22+(4-DATEDIFF(day,0,DATEADD(day,22,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,22+(4-DATEDIFF(day,0,DATEADD(day,22,@today))%7+7)%7,@today)),N'Thứ 6 · 19:30 – 21:00',N'Cơ sở Lê Lợi',N'LV-de-C2',18,1),
(N'DE-C2-3',59,14,DATEADD(day,23+(5-DATEDIFF(day,0,DATEADD(day,23,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,23+(5-DATEDIFF(day,0,DATEADD(day,23,@today))%7+7)%7,@today)),N'Thứ 7 · 19:30 – 21:00',N'Cơ sở Lê Lợi',N'LV-de-C2',18,1),
(N'IT-B1-1',60,15,DATEADD(day,21+(3-DATEDIFF(day,0,DATEADD(day,21,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,21+(3-DATEDIFF(day,0,DATEADD(day,21,@today))%7+7)%7,@today)),N'Thứ 3, Thứ 5 · 08:00 – 09:30',N'Cơ sở Lê Lợi',N'LV-it-B1',18,1),
(N'IT-B1-2',60,15,DATEADD(day,25+(0-DATEDIFF(day,0,DATEADD(day,25,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,25+(0-DATEDIFF(day,0,DATEADD(day,25,@today))%7+7)%7,@today)),N'Thứ 2, Thứ 4 · 18:00 – 19:30',N'Cơ sở Lê Lợi',N'LV-it-B1',18,1),
(N'IT-B1-3',60,15,DATEADD(day,23+(5-DATEDIFF(day,0,DATEADD(day,23,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,23+(5-DATEDIFF(day,0,DATEADD(day,23,@today))%7+7)%7,@today)),N'Thứ 7 · 13:30 – 15:00',N'Cơ sở Lê Lợi',N'LV-it-B1',18,1),
(N'IT-B2-1',61,15,DATEADD(day,21+(3-DATEDIFF(day,0,DATEADD(day,21,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,21+(3-DATEDIFF(day,0,DATEADD(day,21,@today))%7+7)%7,@today)),N'Thứ 3, Thứ 5 · 10:00 – 11:30',N'Cơ sở Lê Lợi',N'LV-it-B2',18,1),
(N'IT-B2-2',61,15,DATEADD(day,25+(0-DATEDIFF(day,0,DATEADD(day,25,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,25+(0-DATEDIFF(day,0,DATEADD(day,25,@today))%7+7)%7,@today)),N'Thứ 2, Thứ 4 · 19:30 – 21:00',N'Cơ sở Lê Lợi',N'LV-it-B2',18,1),
(N'IT-B2-3',61,15,DATEADD(day,23+(5-DATEDIFF(day,0,DATEADD(day,23,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,23+(5-DATEDIFF(day,0,DATEADD(day,23,@today))%7+7)%7,@today)),N'Thứ 7 · 15:30 – 17:00',N'Cơ sở Lê Lợi',N'LV-it-B2',18,1),
(N'IT-C1-1',62,15,DATEADD(day,22+(4-DATEDIFF(day,0,DATEADD(day,22,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,22+(4-DATEDIFF(day,0,DATEADD(day,22,@today))%7+7)%7,@today)),N'Thứ 6 · 08:00 – 09:30',N'Cơ sở Lê Lợi',N'LV-it-C1',18,1),
(N'IT-C1-2',62,15,DATEADD(day,22+(4-DATEDIFF(day,0,DATEADD(day,22,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,22+(4-DATEDIFF(day,0,DATEADD(day,22,@today))%7+7)%7,@today)),N'Thứ 6 · 18:00 – 19:30',N'Cơ sở Lê Lợi',N'LV-it-C1',18,1),
(N'IT-C1-3',62,15,DATEADD(day,23+(5-DATEDIFF(day,0,DATEADD(day,23,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,23+(5-DATEDIFF(day,0,DATEADD(day,23,@today))%7+7)%7,@today)),N'Thứ 7 · 18:00 – 19:30',N'Cơ sở Lê Lợi',N'LV-it-C1',18,1),
(N'IT-C2-1',63,15,DATEADD(day,22+(4-DATEDIFF(day,0,DATEADD(day,22,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,22+(4-DATEDIFF(day,0,DATEADD(day,22,@today))%7+7)%7,@today)),N'Thứ 6 · 10:00 – 11:30',N'Cơ sở Lê Lợi',N'LV-it-C2',18,1),
(N'IT-C2-2',63,15,DATEADD(day,22+(4-DATEDIFF(day,0,DATEADD(day,22,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,22+(4-DATEDIFF(day,0,DATEADD(day,22,@today))%7+7)%7,@today)),N'Thứ 6 · 19:30 – 21:00',N'Cơ sở Lê Lợi',N'LV-it-C2',18,1),
(N'IT-C2-3',63,15,DATEADD(day,23+(5-DATEDIFF(day,0,DATEADD(day,23,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,23+(5-DATEDIFF(day,0,DATEADD(day,23,@today))%7+7)%7,@today)),N'Thứ 7 · 19:30 – 21:00',N'Cơ sở Lê Lợi',N'LV-it-C2',18,1),
(N'ES-B1-1',64,16,DATEADD(day,21+(3-DATEDIFF(day,0,DATEADD(day,21,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,21+(3-DATEDIFF(day,0,DATEADD(day,21,@today))%7+7)%7,@today)),N'Thứ 3, Thứ 5 · 08:00 – 09:30',N'Cơ sở Lê Lợi',N'LV-es-B1',18,1),
(N'ES-B1-2',64,16,DATEADD(day,25+(0-DATEDIFF(day,0,DATEADD(day,25,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,25+(0-DATEDIFF(day,0,DATEADD(day,25,@today))%7+7)%7,@today)),N'Thứ 2, Thứ 4 · 18:00 – 19:30',N'Cơ sở Lê Lợi',N'LV-es-B1',18,1),
(N'ES-B1-3',64,16,DATEADD(day,23+(5-DATEDIFF(day,0,DATEADD(day,23,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,23+(5-DATEDIFF(day,0,DATEADD(day,23,@today))%7+7)%7,@today)),N'Thứ 7 · 13:30 – 15:00',N'Cơ sở Lê Lợi',N'LV-es-B1',18,1),
(N'ES-B2-1',65,16,DATEADD(day,21+(3-DATEDIFF(day,0,DATEADD(day,21,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,21+(3-DATEDIFF(day,0,DATEADD(day,21,@today))%7+7)%7,@today)),N'Thứ 3, Thứ 5 · 10:00 – 11:30',N'Cơ sở Lê Lợi',N'LV-es-B2',18,1),
(N'ES-B2-2',65,16,DATEADD(day,25+(0-DATEDIFF(day,0,DATEADD(day,25,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,25+(0-DATEDIFF(day,0,DATEADD(day,25,@today))%7+7)%7,@today)),N'Thứ 2, Thứ 4 · 19:30 – 21:00',N'Cơ sở Lê Lợi',N'LV-es-B2',18,1),
(N'ES-B2-3',65,16,DATEADD(day,23+(5-DATEDIFF(day,0,DATEADD(day,23,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,23+(5-DATEDIFF(day,0,DATEADD(day,23,@today))%7+7)%7,@today)),N'Thứ 7 · 15:30 – 17:00',N'Cơ sở Lê Lợi',N'LV-es-B2',18,1),
(N'ES-C1-1',66,16,DATEADD(day,22+(4-DATEDIFF(day,0,DATEADD(day,22,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,22+(4-DATEDIFF(day,0,DATEADD(day,22,@today))%7+7)%7,@today)),N'Thứ 6 · 08:00 – 09:30',N'Cơ sở Lê Lợi',N'LV-es-C1',18,1),
(N'ES-C1-2',66,16,DATEADD(day,22+(4-DATEDIFF(day,0,DATEADD(day,22,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,22+(4-DATEDIFF(day,0,DATEADD(day,22,@today))%7+7)%7,@today)),N'Thứ 6 · 18:00 – 19:30',N'Cơ sở Lê Lợi',N'LV-es-C1',18,1),
(N'ES-C1-3',66,16,DATEADD(day,23+(5-DATEDIFF(day,0,DATEADD(day,23,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,23+(5-DATEDIFF(day,0,DATEADD(day,23,@today))%7+7)%7,@today)),N'Thứ 7 · 18:00 – 19:30',N'Cơ sở Lê Lợi',N'LV-es-C1',18,1),
(N'ES-C2-1',67,16,DATEADD(day,22+(4-DATEDIFF(day,0,DATEADD(day,22,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,22+(4-DATEDIFF(day,0,DATEADD(day,22,@today))%7+7)%7,@today)),N'Thứ 6 · 10:00 – 11:30',N'Cơ sở Lê Lợi',N'LV-es-C2',18,1),
(N'ES-C2-2',67,16,DATEADD(day,22+(4-DATEDIFF(day,0,DATEADD(day,22,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,22+(4-DATEDIFF(day,0,DATEADD(day,22,@today))%7+7)%7,@today)),N'Thứ 6 · 19:30 – 21:00',N'Cơ sở Lê Lợi',N'LV-es-C2',18,1),
(N'ES-C2-3',67,16,DATEADD(day,23+(5-DATEDIFF(day,0,DATEADD(day,23,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,23+(5-DATEDIFF(day,0,DATEADD(day,23,@today))%7+7)%7,@today)),N'Thứ 7 · 19:30 – 21:00',N'Cơ sở Lê Lợi',N'LV-es-C2',18,1),
(N'PT-B1-1',68,17,DATEADD(day,21+(3-DATEDIFF(day,0,DATEADD(day,21,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,21+(3-DATEDIFF(day,0,DATEADD(day,21,@today))%7+7)%7,@today)),N'Thứ 3, Thứ 5 · 08:00 – 09:30',N'Cơ sở Lê Lợi',N'LV-pt-B1',18,1),
(N'PT-B1-2',68,17,DATEADD(day,25+(0-DATEDIFF(day,0,DATEADD(day,25,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,25+(0-DATEDIFF(day,0,DATEADD(day,25,@today))%7+7)%7,@today)),N'Thứ 2, Thứ 4 · 18:00 – 19:30',N'Cơ sở Lê Lợi',N'LV-pt-B1',18,1),
(N'PT-B1-3',68,17,DATEADD(day,23+(5-DATEDIFF(day,0,DATEADD(day,23,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,23+(5-DATEDIFF(day,0,DATEADD(day,23,@today))%7+7)%7,@today)),N'Thứ 7 · 13:30 – 15:00',N'Cơ sở Lê Lợi',N'LV-pt-B1',18,1),
(N'PT-B2-1',69,17,DATEADD(day,21+(3-DATEDIFF(day,0,DATEADD(day,21,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,21+(3-DATEDIFF(day,0,DATEADD(day,21,@today))%7+7)%7,@today)),N'Thứ 3, Thứ 5 · 10:00 – 11:30',N'Cơ sở Lê Lợi',N'LV-pt-B2',18,1),
(N'PT-B2-2',69,17,DATEADD(day,25+(0-DATEDIFF(day,0,DATEADD(day,25,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,25+(0-DATEDIFF(day,0,DATEADD(day,25,@today))%7+7)%7,@today)),N'Thứ 2, Thứ 4 · 19:30 – 21:00',N'Cơ sở Lê Lợi',N'LV-pt-B2',18,1),
(N'PT-B2-3',69,17,DATEADD(day,23+(5-DATEDIFF(day,0,DATEADD(day,23,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,23+(5-DATEDIFF(day,0,DATEADD(day,23,@today))%7+7)%7,@today)),N'Thứ 7 · 15:30 – 17:00',N'Cơ sở Lê Lợi',N'LV-pt-B2',18,1),
(N'PT-C1-1',70,17,DATEADD(day,22+(4-DATEDIFF(day,0,DATEADD(day,22,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,22+(4-DATEDIFF(day,0,DATEADD(day,22,@today))%7+7)%7,@today)),N'Thứ 6 · 08:00 – 09:30',N'Cơ sở Lê Lợi',N'LV-pt-C1',18,1),
(N'PT-C1-2',70,17,DATEADD(day,22+(4-DATEDIFF(day,0,DATEADD(day,22,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,22+(4-DATEDIFF(day,0,DATEADD(day,22,@today))%7+7)%7,@today)),N'Thứ 6 · 18:00 – 19:30',N'Cơ sở Lê Lợi',N'LV-pt-C1',18,1),
(N'PT-C1-3',70,17,DATEADD(day,23+(5-DATEDIFF(day,0,DATEADD(day,23,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,23+(5-DATEDIFF(day,0,DATEADD(day,23,@today))%7+7)%7,@today)),N'Thứ 7 · 18:00 – 19:30',N'Cơ sở Lê Lợi',N'LV-pt-C1',18,1),
(N'PT-C2-1',71,17,DATEADD(day,22+(4-DATEDIFF(day,0,DATEADD(day,22,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,22+(4-DATEDIFF(day,0,DATEADD(day,22,@today))%7+7)%7,@today)),N'Thứ 6 · 10:00 – 11:30',N'Cơ sở Lê Lợi',N'LV-pt-C2',18,1),
(N'PT-C2-2',71,17,DATEADD(day,22+(4-DATEDIFF(day,0,DATEADD(day,22,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,22+(4-DATEDIFF(day,0,DATEADD(day,22,@today))%7+7)%7,@today)),N'Thứ 6 · 19:30 – 21:00',N'Cơ sở Lê Lợi',N'LV-pt-C2',18,1),
(N'PT-C2-3',71,17,DATEADD(day,23+(5-DATEDIFF(day,0,DATEADD(day,23,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,23+(5-DATEDIFF(day,0,DATEADD(day,23,@today))%7+7)%7,@today)),N'Thứ 7 · 19:30 – 21:00',N'Cơ sở Lê Lợi',N'LV-pt-C2',18,1),
(N'RU-B1-1',72,18,DATEADD(day,21+(3-DATEDIFF(day,0,DATEADD(day,21,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,21+(3-DATEDIFF(day,0,DATEADD(day,21,@today))%7+7)%7,@today)),N'Thứ 3, Thứ 5 · 08:00 – 09:30',N'Cơ sở Lê Lợi',N'LV-ru-B1',18,1),
(N'RU-B1-2',72,18,DATEADD(day,25+(0-DATEDIFF(day,0,DATEADD(day,25,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,25+(0-DATEDIFF(day,0,DATEADD(day,25,@today))%7+7)%7,@today)),N'Thứ 2, Thứ 4 · 18:00 – 19:30',N'Cơ sở Lê Lợi',N'LV-ru-B1',18,1),
(N'RU-B1-3',72,18,DATEADD(day,23+(5-DATEDIFF(day,0,DATEADD(day,23,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,23+(5-DATEDIFF(day,0,DATEADD(day,23,@today))%7+7)%7,@today)),N'Thứ 7 · 13:30 – 15:00',N'Cơ sở Lê Lợi',N'LV-ru-B1',18,1),
(N'RU-B2-1',73,18,DATEADD(day,21+(3-DATEDIFF(day,0,DATEADD(day,21,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,21+(3-DATEDIFF(day,0,DATEADD(day,21,@today))%7+7)%7,@today)),N'Thứ 3, Thứ 5 · 10:00 – 11:30',N'Cơ sở Lê Lợi',N'LV-ru-B2',18,1),
(N'RU-B2-2',73,18,DATEADD(day,25+(0-DATEDIFF(day,0,DATEADD(day,25,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,25+(0-DATEDIFF(day,0,DATEADD(day,25,@today))%7+7)%7,@today)),N'Thứ 2, Thứ 4 · 19:30 – 21:00',N'Cơ sở Lê Lợi',N'LV-ru-B2',18,1),
(N'RU-B2-3',73,18,DATEADD(day,23+(5-DATEDIFF(day,0,DATEADD(day,23,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,23+(5-DATEDIFF(day,0,DATEADD(day,23,@today))%7+7)%7,@today)),N'Thứ 7 · 15:30 – 17:00',N'Cơ sở Lê Lợi',N'LV-ru-B2',18,1),
(N'RU-C1-1',74,18,DATEADD(day,22+(4-DATEDIFF(day,0,DATEADD(day,22,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,22+(4-DATEDIFF(day,0,DATEADD(day,22,@today))%7+7)%7,@today)),N'Thứ 6 · 08:00 – 09:30',N'Cơ sở Lê Lợi',N'LV-ru-C1',18,1),
(N'RU-C1-2',74,18,DATEADD(day,22+(4-DATEDIFF(day,0,DATEADD(day,22,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,22+(4-DATEDIFF(day,0,DATEADD(day,22,@today))%7+7)%7,@today)),N'Thứ 6 · 18:00 – 19:30',N'Cơ sở Lê Lợi',N'LV-ru-C1',18,1),
(N'RU-C1-3',74,18,DATEADD(day,23+(5-DATEDIFF(day,0,DATEADD(day,23,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,23+(5-DATEDIFF(day,0,DATEADD(day,23,@today))%7+7)%7,@today)),N'Thứ 7 · 18:00 – 19:30',N'Cơ sở Lê Lợi',N'LV-ru-C1',18,1),
(N'RU-C2-1',75,18,DATEADD(day,22+(4-DATEDIFF(day,0,DATEADD(day,22,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,22+(4-DATEDIFF(day,0,DATEADD(day,22,@today))%7+7)%7,@today)),N'Thứ 6 · 10:00 – 11:30',N'Cơ sở Lê Lợi',N'LV-ru-C2',18,1),
(N'RU-C2-2',75,18,DATEADD(day,22+(4-DATEDIFF(day,0,DATEADD(day,22,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,22+(4-DATEDIFF(day,0,DATEADD(day,22,@today))%7+7)%7,@today)),N'Thứ 6 · 19:30 – 21:00',N'Cơ sở Lê Lợi',N'LV-ru-C2',18,1),
(N'RU-C2-3',75,18,DATEADD(day,23+(5-DATEDIFF(day,0,DATEADD(day,23,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,23+(5-DATEDIFF(day,0,DATEADD(day,23,@today))%7+7)%7,@today)),N'Thứ 7 · 19:30 – 21:00',N'Cơ sở Lê Lợi',N'LV-ru-C2',18,1),
(N'AR-B1-1',76,19,DATEADD(day,21+(3-DATEDIFF(day,0,DATEADD(day,21,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,21+(3-DATEDIFF(day,0,DATEADD(day,21,@today))%7+7)%7,@today)),N'Thứ 3, Thứ 5 · 08:00 – 09:30',N'Cơ sở Lê Lợi',N'LV-ar-B1',18,1),
(N'AR-B1-2',76,19,DATEADD(day,25+(0-DATEDIFF(day,0,DATEADD(day,25,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,25+(0-DATEDIFF(day,0,DATEADD(day,25,@today))%7+7)%7,@today)),N'Thứ 2, Thứ 4 · 18:00 – 19:30',N'Cơ sở Lê Lợi',N'LV-ar-B1',18,1),
(N'AR-B1-3',76,19,DATEADD(day,23+(5-DATEDIFF(day,0,DATEADD(day,23,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,23+(5-DATEDIFF(day,0,DATEADD(day,23,@today))%7+7)%7,@today)),N'Thứ 7 · 13:30 – 15:00',N'Cơ sở Lê Lợi',N'LV-ar-B1',18,1),
(N'AR-B2-1',77,19,DATEADD(day,21+(3-DATEDIFF(day,0,DATEADD(day,21,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,21+(3-DATEDIFF(day,0,DATEADD(day,21,@today))%7+7)%7,@today)),N'Thứ 3, Thứ 5 · 10:00 – 11:30',N'Cơ sở Lê Lợi',N'LV-ar-B2',18,1),
(N'AR-B2-2',77,19,DATEADD(day,25+(0-DATEDIFF(day,0,DATEADD(day,25,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,25+(0-DATEDIFF(day,0,DATEADD(day,25,@today))%7+7)%7,@today)),N'Thứ 2, Thứ 4 · 19:30 – 21:00',N'Cơ sở Lê Lợi',N'LV-ar-B2',18,1),
(N'AR-B2-3',77,19,DATEADD(day,23+(5-DATEDIFF(day,0,DATEADD(day,23,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,23+(5-DATEDIFF(day,0,DATEADD(day,23,@today))%7+7)%7,@today)),N'Thứ 7 · 15:30 – 17:00',N'Cơ sở Lê Lợi',N'LV-ar-B2',18,1),
(N'AR-C1-1',78,19,DATEADD(day,22+(4-DATEDIFF(day,0,DATEADD(day,22,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,22+(4-DATEDIFF(day,0,DATEADD(day,22,@today))%7+7)%7,@today)),N'Thứ 6 · 08:00 – 09:30',N'Cơ sở Lê Lợi',N'LV-ar-C1',18,1),
(N'AR-C1-2',78,19,DATEADD(day,22+(4-DATEDIFF(day,0,DATEADD(day,22,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,22+(4-DATEDIFF(day,0,DATEADD(day,22,@today))%7+7)%7,@today)),N'Thứ 6 · 18:00 – 19:30',N'Cơ sở Lê Lợi',N'LV-ar-C1',18,1),
(N'AR-C1-3',78,19,DATEADD(day,23+(5-DATEDIFF(day,0,DATEADD(day,23,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,23+(5-DATEDIFF(day,0,DATEADD(day,23,@today))%7+7)%7,@today)),N'Thứ 7 · 18:00 – 19:30',N'Cơ sở Lê Lợi',N'LV-ar-C1',18,1),
(N'AR-C2-1',79,19,DATEADD(day,22+(4-DATEDIFF(day,0,DATEADD(day,22,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,22+(4-DATEDIFF(day,0,DATEADD(day,22,@today))%7+7)%7,@today)),N'Thứ 6 · 10:00 – 11:30',N'Cơ sở Lê Lợi',N'LV-ar-C2',18,1),
(N'AR-C2-2',79,19,DATEADD(day,22+(4-DATEDIFF(day,0,DATEADD(day,22,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,22+(4-DATEDIFF(day,0,DATEADD(day,22,@today))%7+7)%7,@today)),N'Thứ 6 · 19:30 – 21:00',N'Cơ sở Lê Lợi',N'LV-ar-C2',18,1),
(N'AR-C2-3',79,19,DATEADD(day,23+(5-DATEDIFF(day,0,DATEADD(day,23,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,23+(5-DATEDIFF(day,0,DATEADD(day,23,@today))%7+7)%7,@today)),N'Thứ 7 · 19:30 – 21:00',N'Cơ sở Lê Lợi',N'LV-ar-C2',18,1),
(N'HI-B1-1',80,20,DATEADD(day,21+(3-DATEDIFF(day,0,DATEADD(day,21,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,21+(3-DATEDIFF(day,0,DATEADD(day,21,@today))%7+7)%7,@today)),N'Thứ 3, Thứ 5 · 08:00 – 09:30',N'Cơ sở Lê Lợi',N'LV-hi-B1',18,1),
(N'HI-B1-2',80,20,DATEADD(day,25+(0-DATEDIFF(day,0,DATEADD(day,25,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,25+(0-DATEDIFF(day,0,DATEADD(day,25,@today))%7+7)%7,@today)),N'Thứ 2, Thứ 4 · 18:00 – 19:30',N'Cơ sở Lê Lợi',N'LV-hi-B1',18,1),
(N'HI-B1-3',80,20,DATEADD(day,23+(5-DATEDIFF(day,0,DATEADD(day,23,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,23+(5-DATEDIFF(day,0,DATEADD(day,23,@today))%7+7)%7,@today)),N'Thứ 7 · 13:30 – 15:00',N'Cơ sở Lê Lợi',N'LV-hi-B1',18,1),
(N'HI-B2-1',81,20,DATEADD(day,21+(3-DATEDIFF(day,0,DATEADD(day,21,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,21+(3-DATEDIFF(day,0,DATEADD(day,21,@today))%7+7)%7,@today)),N'Thứ 3, Thứ 5 · 10:00 – 11:30',N'Cơ sở Lê Lợi',N'LV-hi-B2',18,1),
(N'HI-B2-2',81,20,DATEADD(day,25+(0-DATEDIFF(day,0,DATEADD(day,25,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,25+(0-DATEDIFF(day,0,DATEADD(day,25,@today))%7+7)%7,@today)),N'Thứ 2, Thứ 4 · 19:30 – 21:00',N'Cơ sở Lê Lợi',N'LV-hi-B2',18,1),
(N'HI-B2-3',81,20,DATEADD(day,23+(5-DATEDIFF(day,0,DATEADD(day,23,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,23+(5-DATEDIFF(day,0,DATEADD(day,23,@today))%7+7)%7,@today)),N'Thứ 7 · 15:30 – 17:00',N'Cơ sở Lê Lợi',N'LV-hi-B2',18,1),
(N'HI-C1-1',82,20,DATEADD(day,22+(4-DATEDIFF(day,0,DATEADD(day,22,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,22+(4-DATEDIFF(day,0,DATEADD(day,22,@today))%7+7)%7,@today)),N'Thứ 6 · 08:00 – 09:30',N'Cơ sở Lê Lợi',N'LV-hi-C1',18,1),
(N'HI-C1-2',82,20,DATEADD(day,22+(4-DATEDIFF(day,0,DATEADD(day,22,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,22+(4-DATEDIFF(day,0,DATEADD(day,22,@today))%7+7)%7,@today)),N'Thứ 6 · 18:00 – 19:30',N'Cơ sở Lê Lợi',N'LV-hi-C1',18,1),
(N'HI-C1-3',82,20,DATEADD(day,23+(5-DATEDIFF(day,0,DATEADD(day,23,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,23+(5-DATEDIFF(day,0,DATEADD(day,23,@today))%7+7)%7,@today)),N'Thứ 7 · 18:00 – 19:30',N'Cơ sở Lê Lợi',N'LV-hi-C1',18,1),
(N'HI-C2-1',83,20,DATEADD(day,22+(4-DATEDIFF(day,0,DATEADD(day,22,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,22+(4-DATEDIFF(day,0,DATEADD(day,22,@today))%7+7)%7,@today)),N'Thứ 6 · 10:00 – 11:30',N'Cơ sở Lê Lợi',N'LV-hi-C2',18,1),
(N'HI-C2-2',83,20,DATEADD(day,22+(4-DATEDIFF(day,0,DATEADD(day,22,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,22+(4-DATEDIFF(day,0,DATEADD(day,22,@today))%7+7)%7,@today)),N'Thứ 6 · 19:30 – 21:00',N'Cơ sở Lê Lợi',N'LV-hi-C2',18,1),
(N'HI-C2-3',83,20,DATEADD(day,23+(5-DATEDIFF(day,0,DATEADD(day,23,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,23+(5-DATEDIFF(day,0,DATEADD(day,23,@today))%7+7)%7,@today)),N'Thứ 7 · 19:30 – 21:00',N'Cơ sở Lê Lợi',N'LV-hi-C2',18,1),
(N'TH-B1-1',84,21,DATEADD(day,21+(3-DATEDIFF(day,0,DATEADD(day,21,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,21+(3-DATEDIFF(day,0,DATEADD(day,21,@today))%7+7)%7,@today)),N'Thứ 3, Thứ 5 · 08:00 – 09:30',N'Cơ sở Lê Lợi',N'LV-th-B1',18,1),
(N'TH-B1-2',84,21,DATEADD(day,25+(0-DATEDIFF(day,0,DATEADD(day,25,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,25+(0-DATEDIFF(day,0,DATEADD(day,25,@today))%7+7)%7,@today)),N'Thứ 2, Thứ 4 · 18:00 – 19:30',N'Cơ sở Lê Lợi',N'LV-th-B1',18,1),
(N'TH-B1-3',84,21,DATEADD(day,23+(5-DATEDIFF(day,0,DATEADD(day,23,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,23+(5-DATEDIFF(day,0,DATEADD(day,23,@today))%7+7)%7,@today)),N'Thứ 7 · 13:30 – 15:00',N'Cơ sở Lê Lợi',N'LV-th-B1',18,1),
(N'TH-B2-1',85,21,DATEADD(day,21+(3-DATEDIFF(day,0,DATEADD(day,21,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,21+(3-DATEDIFF(day,0,DATEADD(day,21,@today))%7+7)%7,@today)),N'Thứ 3, Thứ 5 · 10:00 – 11:30',N'Cơ sở Lê Lợi',N'LV-th-B2',18,1),
(N'TH-B2-2',85,21,DATEADD(day,25+(0-DATEDIFF(day,0,DATEADD(day,25,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,25+(0-DATEDIFF(day,0,DATEADD(day,25,@today))%7+7)%7,@today)),N'Thứ 2, Thứ 4 · 19:30 – 21:00',N'Cơ sở Lê Lợi',N'LV-th-B2',18,1),
(N'TH-B2-3',85,21,DATEADD(day,23+(5-DATEDIFF(day,0,DATEADD(day,23,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,23+(5-DATEDIFF(day,0,DATEADD(day,23,@today))%7+7)%7,@today)),N'Thứ 7 · 15:30 – 17:00',N'Cơ sở Lê Lợi',N'LV-th-B2',18,1),
(N'TH-C1-1',86,21,DATEADD(day,22+(4-DATEDIFF(day,0,DATEADD(day,22,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,22+(4-DATEDIFF(day,0,DATEADD(day,22,@today))%7+7)%7,@today)),N'Thứ 6 · 08:00 – 09:30',N'Cơ sở Lê Lợi',N'LV-th-C1',18,1),
(N'TH-C1-2',86,21,DATEADD(day,22+(4-DATEDIFF(day,0,DATEADD(day,22,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,22+(4-DATEDIFF(day,0,DATEADD(day,22,@today))%7+7)%7,@today)),N'Thứ 6 · 18:00 – 19:30',N'Cơ sở Lê Lợi',N'LV-th-C1',18,1),
(N'TH-C1-3',86,21,DATEADD(day,23+(5-DATEDIFF(day,0,DATEADD(day,23,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,23+(5-DATEDIFF(day,0,DATEADD(day,23,@today))%7+7)%7,@today)),N'Thứ 7 · 18:00 – 19:30',N'Cơ sở Lê Lợi',N'LV-th-C1',18,1),
(N'TH-C2-1',87,21,DATEADD(day,22+(4-DATEDIFF(day,0,DATEADD(day,22,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,22+(4-DATEDIFF(day,0,DATEADD(day,22,@today))%7+7)%7,@today)),N'Thứ 6 · 10:00 – 11:30',N'Cơ sở Lê Lợi',N'LV-th-C2',18,1),
(N'TH-C2-2',87,21,DATEADD(day,22+(4-DATEDIFF(day,0,DATEADD(day,22,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,22+(4-DATEDIFF(day,0,DATEADD(day,22,@today))%7+7)%7,@today)),N'Thứ 6 · 19:30 – 21:00',N'Cơ sở Lê Lợi',N'LV-th-C2',18,1),
(N'TH-C2-3',87,21,DATEADD(day,23+(5-DATEDIFF(day,0,DATEADD(day,23,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,23+(5-DATEDIFF(day,0,DATEADD(day,23,@today))%7+7)%7,@today)),N'Thứ 7 · 19:30 – 21:00',N'Cơ sở Lê Lợi',N'LV-th-C2',18,1),
(N'ID-B1-1',88,22,DATEADD(day,21+(3-DATEDIFF(day,0,DATEADD(day,21,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,21+(3-DATEDIFF(day,0,DATEADD(day,21,@today))%7+7)%7,@today)),N'Thứ 3, Thứ 5 · 08:00 – 09:30',N'Cơ sở Lê Lợi',N'LV-id-B1',18,1),
(N'ID-B1-2',88,22,DATEADD(day,25+(0-DATEDIFF(day,0,DATEADD(day,25,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,25+(0-DATEDIFF(day,0,DATEADD(day,25,@today))%7+7)%7,@today)),N'Thứ 2, Thứ 4 · 18:00 – 19:30',N'Cơ sở Lê Lợi',N'LV-id-B1',18,1),
(N'ID-B1-3',88,22,DATEADD(day,23+(5-DATEDIFF(day,0,DATEADD(day,23,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,23+(5-DATEDIFF(day,0,DATEADD(day,23,@today))%7+7)%7,@today)),N'Thứ 7 · 13:30 – 15:00',N'Cơ sở Lê Lợi',N'LV-id-B1',18,1),
(N'ID-B2-1',89,22,DATEADD(day,21+(3-DATEDIFF(day,0,DATEADD(day,21,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,21+(3-DATEDIFF(day,0,DATEADD(day,21,@today))%7+7)%7,@today)),N'Thứ 3, Thứ 5 · 10:00 – 11:30',N'Cơ sở Lê Lợi',N'LV-id-B2',18,1),
(N'ID-B2-2',89,22,DATEADD(day,25+(0-DATEDIFF(day,0,DATEADD(day,25,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,25+(0-DATEDIFF(day,0,DATEADD(day,25,@today))%7+7)%7,@today)),N'Thứ 2, Thứ 4 · 19:30 – 21:00',N'Cơ sở Lê Lợi',N'LV-id-B2',18,1),
(N'ID-B2-3',89,22,DATEADD(day,23+(5-DATEDIFF(day,0,DATEADD(day,23,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,23+(5-DATEDIFF(day,0,DATEADD(day,23,@today))%7+7)%7,@today)),N'Thứ 7 · 15:30 – 17:00',N'Cơ sở Lê Lợi',N'LV-id-B2',18,1),
(N'ID-C1-1',90,22,DATEADD(day,22+(4-DATEDIFF(day,0,DATEADD(day,22,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,22+(4-DATEDIFF(day,0,DATEADD(day,22,@today))%7+7)%7,@today)),N'Thứ 6 · 08:00 – 09:30',N'Cơ sở Lê Lợi',N'LV-id-C1',18,1),
(N'ID-C1-2',90,22,DATEADD(day,22+(4-DATEDIFF(day,0,DATEADD(day,22,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,22+(4-DATEDIFF(day,0,DATEADD(day,22,@today))%7+7)%7,@today)),N'Thứ 6 · 18:00 – 19:30',N'Cơ sở Lê Lợi',N'LV-id-C1',18,1),
(N'ID-C1-3',90,22,DATEADD(day,23+(5-DATEDIFF(day,0,DATEADD(day,23,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,23+(5-DATEDIFF(day,0,DATEADD(day,23,@today))%7+7)%7,@today)),N'Thứ 7 · 18:00 – 19:30',N'Cơ sở Lê Lợi',N'LV-id-C1',18,1),
(N'ID-C2-1',91,22,DATEADD(day,22+(4-DATEDIFF(day,0,DATEADD(day,22,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,22+(4-DATEDIFF(day,0,DATEADD(day,22,@today))%7+7)%7,@today)),N'Thứ 6 · 10:00 – 11:30',N'Cơ sở Lê Lợi',N'LV-id-C2',18,1),
(N'ID-C2-2',91,22,DATEADD(day,22+(4-DATEDIFF(day,0,DATEADD(day,22,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,22+(4-DATEDIFF(day,0,DATEADD(day,22,@today))%7+7)%7,@today)),N'Thứ 6 · 19:30 – 21:00',N'Cơ sở Lê Lợi',N'LV-id-C2',18,1),
(N'ID-C2-3',91,22,DATEADD(day,23+(5-DATEDIFF(day,0,DATEADD(day,23,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,23+(5-DATEDIFF(day,0,DATEADD(day,23,@today))%7+7)%7,@today)),N'Thứ 7 · 19:30 – 21:00',N'Cơ sở Lê Lợi',N'LV-id-C2',18,1),
(N'VI-B1-1',92,23,DATEADD(day,21+(3-DATEDIFF(day,0,DATEADD(day,21,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,21+(3-DATEDIFF(day,0,DATEADD(day,21,@today))%7+7)%7,@today)),N'Thứ 3, Thứ 5 · 08:00 – 09:30',N'Cơ sở Lê Lợi',N'LV-vi-B1',18,1),
(N'VI-B1-2',92,23,DATEADD(day,25+(0-DATEDIFF(day,0,DATEADD(day,25,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,25+(0-DATEDIFF(day,0,DATEADD(day,25,@today))%7+7)%7,@today)),N'Thứ 2, Thứ 4 · 18:00 – 19:30',N'Cơ sở Lê Lợi',N'LV-vi-B1',18,1),
(N'VI-B1-3',92,23,DATEADD(day,23+(5-DATEDIFF(day,0,DATEADD(day,23,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,23+(5-DATEDIFF(day,0,DATEADD(day,23,@today))%7+7)%7,@today)),N'Thứ 7 · 13:30 – 15:00',N'Cơ sở Lê Lợi',N'LV-vi-B1',18,1),
(N'VI-B2-1',93,23,DATEADD(day,21+(3-DATEDIFF(day,0,DATEADD(day,21,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,21+(3-DATEDIFF(day,0,DATEADD(day,21,@today))%7+7)%7,@today)),N'Thứ 3, Thứ 5 · 10:00 – 11:30',N'Cơ sở Lê Lợi',N'LV-vi-B2',18,1),
(N'VI-B2-2',93,23,DATEADD(day,25+(0-DATEDIFF(day,0,DATEADD(day,25,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,25+(0-DATEDIFF(day,0,DATEADD(day,25,@today))%7+7)%7,@today)),N'Thứ 2, Thứ 4 · 19:30 – 21:00',N'Cơ sở Lê Lợi',N'LV-vi-B2',18,1),
(N'VI-B2-3',93,23,DATEADD(day,23+(5-DATEDIFF(day,0,DATEADD(day,23,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,23+(5-DATEDIFF(day,0,DATEADD(day,23,@today))%7+7)%7,@today)),N'Thứ 7 · 15:30 – 17:00',N'Cơ sở Lê Lợi',N'LV-vi-B2',18,1),
(N'VI-C1-1',94,23,DATEADD(day,22+(4-DATEDIFF(day,0,DATEADD(day,22,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,22+(4-DATEDIFF(day,0,DATEADD(day,22,@today))%7+7)%7,@today)),N'Thứ 6 · 08:00 – 09:30',N'Cơ sở Lê Lợi',N'LV-vi-C1',18,1),
(N'VI-C1-2',94,23,DATEADD(day,22+(4-DATEDIFF(day,0,DATEADD(day,22,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,22+(4-DATEDIFF(day,0,DATEADD(day,22,@today))%7+7)%7,@today)),N'Thứ 6 · 18:00 – 19:30',N'Cơ sở Lê Lợi',N'LV-vi-C1',18,1),
(N'VI-C1-3',94,23,DATEADD(day,23+(5-DATEDIFF(day,0,DATEADD(day,23,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,23+(5-DATEDIFF(day,0,DATEADD(day,23,@today))%7+7)%7,@today)),N'Thứ 7 · 18:00 – 19:30',N'Cơ sở Lê Lợi',N'LV-vi-C1',18,1),
(N'VI-C2-1',95,23,DATEADD(day,22+(4-DATEDIFF(day,0,DATEADD(day,22,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,22+(4-DATEDIFF(day,0,DATEADD(day,22,@today))%7+7)%7,@today)),N'Thứ 6 · 10:00 – 11:30',N'Cơ sở Lê Lợi',N'LV-vi-C2',18,1),
(N'VI-C2-2',95,23,DATEADD(day,22+(4-DATEDIFF(day,0,DATEADD(day,22,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,22+(4-DATEDIFF(day,0,DATEADD(day,22,@today))%7+7)%7,@today)),N'Thứ 6 · 19:30 – 21:00',N'Cơ sở Lê Lợi',N'LV-vi-C2',18,1),
(N'VI-C2-3',95,23,DATEADD(day,23+(5-DATEDIFF(day,0,DATEADD(day,23,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,23+(5-DATEDIFF(day,0,DATEADD(day,23,@today))%7+7)%7,@today)),N'Thứ 7 · 19:30 – 21:00',N'Cơ sở Lê Lợi',N'LV-vi-C2',18,1),
(N'TR-B1-1',96,24,DATEADD(day,21+(3-DATEDIFF(day,0,DATEADD(day,21,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,21+(3-DATEDIFF(day,0,DATEADD(day,21,@today))%7+7)%7,@today)),N'Thứ 3, Thứ 5 · 08:00 – 09:30',N'Cơ sở Lê Lợi',N'LV-tr-B1',18,1),
(N'TR-B1-2',96,24,DATEADD(day,25+(0-DATEDIFF(day,0,DATEADD(day,25,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,25+(0-DATEDIFF(day,0,DATEADD(day,25,@today))%7+7)%7,@today)),N'Thứ 2, Thứ 4 · 18:00 – 19:30',N'Cơ sở Lê Lợi',N'LV-tr-B1',18,1),
(N'TR-B1-3',96,24,DATEADD(day,23+(5-DATEDIFF(day,0,DATEADD(day,23,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,23+(5-DATEDIFF(day,0,DATEADD(day,23,@today))%7+7)%7,@today)),N'Thứ 7 · 13:30 – 15:00',N'Cơ sở Lê Lợi',N'LV-tr-B1',18,1),
(N'TR-B2-1',97,24,DATEADD(day,21+(3-DATEDIFF(day,0,DATEADD(day,21,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,21+(3-DATEDIFF(day,0,DATEADD(day,21,@today))%7+7)%7,@today)),N'Thứ 3, Thứ 5 · 10:00 – 11:30',N'Cơ sở Lê Lợi',N'LV-tr-B2',18,1),
(N'TR-B2-2',97,24,DATEADD(day,25+(0-DATEDIFF(day,0,DATEADD(day,25,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,25+(0-DATEDIFF(day,0,DATEADD(day,25,@today))%7+7)%7,@today)),N'Thứ 2, Thứ 4 · 19:30 – 21:00',N'Cơ sở Lê Lợi',N'LV-tr-B2',18,1),
(N'TR-B2-3',97,24,DATEADD(day,23+(5-DATEDIFF(day,0,DATEADD(day,23,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,23+(5-DATEDIFF(day,0,DATEADD(day,23,@today))%7+7)%7,@today)),N'Thứ 7 · 15:30 – 17:00',N'Cơ sở Lê Lợi',N'LV-tr-B2',18,1),
(N'TR-C1-1',98,24,DATEADD(day,22+(4-DATEDIFF(day,0,DATEADD(day,22,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,22+(4-DATEDIFF(day,0,DATEADD(day,22,@today))%7+7)%7,@today)),N'Thứ 6 · 08:00 – 09:30',N'Cơ sở Lê Lợi',N'LV-tr-C1',18,1),
(N'TR-C1-2',98,24,DATEADD(day,22+(4-DATEDIFF(day,0,DATEADD(day,22,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,22+(4-DATEDIFF(day,0,DATEADD(day,22,@today))%7+7)%7,@today)),N'Thứ 6 · 18:00 – 19:30',N'Cơ sở Lê Lợi',N'LV-tr-C1',18,1),
(N'TR-C1-3',98,24,DATEADD(day,23+(5-DATEDIFF(day,0,DATEADD(day,23,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,23+(5-DATEDIFF(day,0,DATEADD(day,23,@today))%7+7)%7,@today)),N'Thứ 7 · 18:00 – 19:30',N'Cơ sở Lê Lợi',N'LV-tr-C1',18,1),
(N'TR-C2-1',99,24,DATEADD(day,22+(4-DATEDIFF(day,0,DATEADD(day,22,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,22+(4-DATEDIFF(day,0,DATEADD(day,22,@today))%7+7)%7,@today)),N'Thứ 6 · 10:00 – 11:30',N'Cơ sở Lê Lợi',N'LV-tr-C2',18,1),
(N'TR-C2-2',99,24,DATEADD(day,22+(4-DATEDIFF(day,0,DATEADD(day,22,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,22+(4-DATEDIFF(day,0,DATEADD(day,22,@today))%7+7)%7,@today)),N'Thứ 6 · 19:30 – 21:00',N'Cơ sở Lê Lợi',N'LV-tr-C2',18,1),
(N'TR-C2-3',99,24,DATEADD(day,23+(5-DATEDIFF(day,0,DATEADD(day,23,@today))%7+7)%7,@today),DATEADD(day,83,DATEADD(day,23+(5-DATEDIFF(day,0,DATEADD(day,23,@today))%7+7)%7,@today)),N'Thứ 7 · 19:30 – 21:00',N'Cơ sở Lê Lợi',N'LV-tr-C2',18,1),
(N'THU-1K-SANG',100,5,DATEADD(day,4+(0-DATEDIFF(day,0,DATEADD(day,4,@today))%7+7)%7,@today),DATEADD(day,0,DATEADD(day,4+(0-DATEDIFF(day,0,DATEADD(day,4,@today))%7+7)%7,@today)),N'Thứ 2 · 09:00 – 10:00',N'Cơ sở Lê Lợi',N'P.201',12,1),
(N'THU-1K-TOI',100,8,DATEADD(day,6+(2-DATEDIFF(day,0,DATEADD(day,6,@today))%7+7)%7,@today),DATEADD(day,0,DATEADD(day,6+(2-DATEDIFF(day,0,DATEADD(day,6,@today))%7+7)%7,@today)),N'Thứ 4 · 18:30 – 19:30',N'Cơ sở Lê Lợi',N'P.201',12,1),
(N'THU-1K-CUOITUAN',100,9,DATEADD(day,9+(5-DATEDIFF(day,0,DATEADD(day,9,@today))%7+7)%7,@today),DATEADD(day,0,DATEADD(day,9+(5-DATEDIFF(day,0,DATEADD(day,9,@today))%7+7)%7,@today)),N'Thứ 7 · 15:00 – 16:00',N'Cơ sở Lê Lợi',N'P.201',12,1);

SET IDENTITY_INSERT dbo.tb_Blog ON;

INSERT INTO dbo.tb_Blog ([Id],[Title],[Image],[Summary],[Content],[Category],[AuthorId],[CreatedAt],[IsActive]) VALUES
(1,N'Bắt đầu hành trình IELTS: từ đâu và như thế nào?',N'/images/ielts.jpg',N'Một lộ trình rõ ràng sẽ giúp việc học nhẹ nhàng hơn. Cùng tìm điểm khởi đầu phù hợp với bạn.',N'Bước đầu tiên không phải là làm thật nhiều đề, mà là hiểu trình độ hiện tại của mình. Hãy dành thời gian kiểm tra từ vựng, ngữ pháp và khả năng đọc hiểu.

Tiếp theo, đặt một mục tiêu nhỏ cho từng tuần: học 20 từ mới theo chủ đề, nghe một đoạn hội thoại ngắn hoặc viết một đoạn văn 100 từ. Việc học đều đặn quan trọng hơn những buổi học kéo dài nhưng thiếu tập trung.

Cuối cùng, hãy tìm người phản hồi cho bài viết và phần nói của bạn. Giáo viên có thể giúp bạn nhận ra lỗi lặp lại và xây dựng cách sửa phù hợp.',N'Góc học tập',1,DATEADD(day,-4,@today),1),
(2,N'5 cách để con yêu tiếng Anh mỗi ngày',N'/images/kids.jpg',N'Những hoạt động nhỏ tại nhà để ba mẹ đồng hành cùng con, bắt đầu bằng niềm vui.',N'Đọc một cuốn truyện tranh ngắn, hát một bài hát hoặc cùng chơi trò đoán đồ vật đều là những cách đưa tiếng Anh vào cuộc sống.

Hãy để con chọn chủ đề mình thích. Khi con nói sai, ba mẹ có thể nhắc lại câu đúng một cách tự nhiên thay vì ngắt lời.

Mỗi ngày 10–15 phút là một khởi đầu tốt. Điều quan trọng là giữ không khí vui vẻ, khuyến khích con thử và ghi nhận sự tiến bộ của con.',N'Cùng con khôn lớn',1,DATEADD(day,-3,@today),1),
(3,N'Nói tiếng Anh tự tin hơn, từng chút một',N'/images/adults.jpg',N'Bạn không cần hoàn hảo để bắt đầu một cuộc trò chuyện. Bạn chỉ cần sẵn sàng mở lời.',N'Sự tự tin được hình thành qua luyện tập. Hãy bắt đầu với một chủ đề quen thuộc: công việc, sở thích hoặc một bộ phim bạn vừa xem.

Ghi âm một phút mỗi ngày, nghe lại và chọn một điểm muốn cải thiện. Không cần sửa tất cả lỗi cùng một lúc.

Khi trò chuyện, hãy dùng câu ngắn và hỏi lại nếu chưa hiểu. Giao tiếp là kết nối ý nghĩa, vì vậy hãy tập trung vào thông điệp bạn muốn chia sẻ.',N'Kỹ năng giao tiếp',1,DATEADD(day,-2,@today),1);

SET IDENTITY_INSERT dbo.tb_Blog OFF;

INSERT INTO dbo.tb_Review ([CourseId],[BlogId],[FullName],[Content],[Stars],[IsActive],[CreatedAt]) VALUES
(1,NULL,N'Trần Ngọc Anh',N'Bài chữa phần viết giúp mình nhìn ra lỗi dùng từ. Phần nghe có thể luyện lại ở nhà.',5,1,DATEADD(day,-4,@today)),
(2,NULL,N'Lê Quang Huy',N'Mỗi buổi đều có thời gian luyện nói theo cặp.',5,1,DATEADD(day,-3,@today)),
(NULL,1,N'Phạm Minh',N'Mình đã thử chia lịch học thành từng buổi ngắn. Rất dễ theo dõi!',5,1,DATEADD(day,-1,@today));

INSERT INTO dbo.tb_Question ([CategoryId],[Level],[Prompt],[Options],[Answer]) VALUES
(1,N'A1',N'“hello” có nghĩa là gì?',N'["xin chào","lịch hẹn","trách nhiệm","bền vững"]',0),
(1,N'A1',N'She ___ to school every day.',N'["go","goes","going","gone"]',1),
(1,N'A1',N'Linh goes to the library to borrow a book.

Mục đích đến thư viện là gì?',N'["Tìm việc","Mua vé","Mượn sách","Tham dự cuộc họp"]',2),
(1,N'A2',N'“appointment” có nghĩa là gì?',N'["bền vững","xin chào","trách nhiệm","lịch hẹn"]',3),
(1,N'A2',N'We ___ the museum yesterday.',N'["visited","visit","visiting","visits"]',0),
(1,N'A2',N'The picnic planned for Saturday has been moved to Sunday because of heavy rain.

Buổi dã ngoại được chuyển sang ngày nào?',N'["Thứ Bảy","Chủ nhật","Thứ Hai","Thứ Sáu"]',1),
(1,N'B1',N'“responsibility” có nghĩa là gì?',N'["lịch hẹn","xin chào","trách nhiệm","bền vững"]',2),
(1,N'B1',N'If I had more time, I ___ another language.',N'["have learned","will learn","learn","would learn"]',3),
(1,N'B1',N'The course had ten sessions. Mai missed two and attended all the others.

Mai đã tham gia bao nhiêu buổi học?',N'["8 buổi","2 buổi","10 buổi","12 buổi"]',0),
(1,N'B2',N'“sustainable” có nghĩa là gì?',N'["xin chào","bền vững","lịch hẹn","trách nhiệm"]',1),
(1,N'B2',N'___ the rain, they continued the journey.',N'["Because","Although","Despite","Even"]',2),
(1,N'B2',N'Although the study included many participants, all came from one city; its findings cannot automatically be applied everywhere.

Hạn chế chính của nghiên cứu là gì?',N'["Kết quả luôn áp dụng toàn cầu","Không có người tham gia","Đã khảo sát mọi nơi","Mẫu chỉ ở một thành phố, khó khái quát cho mọi nơi"]',3),
(1,N'C1',N'“nuance” có nghĩa là gì?',N'["sắc thái / khác biệt tinh tế","xin chào","lịch hẹn","trách nhiệm"]',0),
(1,N'C1',N'No sooner had she arrived ___ the meeting began.',N'["when","than","that","then"]',1),
(1,N'C1',N'The writer welcomes remote work for its flexibility, provided that employers protect privacy and give staff equal access to information.

Quan điểm của tác giả về làm việc từ xa là gì?',N'["Phản đối hoàn toàn","Ủng hộ bất kể quyền riêng tư","Ủng hộ có điều kiện về riêng tư và tiếp cận thông tin","Chỉ đề cập lương thưởng"]',2),
(1,N'C2',N'“paradox” có nghĩa là gì?',N'["trách nhiệm","xin chào","lịch hẹn","nghịch lý"]',3),
(1,N'C2',N'Had I known about the delay, I ___ earlier.',N'["would have left","will leave","would leave","had left"]',0),
(1,N'C2',N'The lack of evidence for a claim is not necessarily proof that the claim is false; it may instead reflect the limits of the available inquiry.

Có thể rút ra nhận định nào?',N'["Không có bằng chứng thì chắc chắn sai","Thiếu bằng chứng chưa đủ chứng minh nhận định sai","Mọi nhận định đều đúng","Không cần xem xét phương pháp nghiên cứu"]',1),
(2,N'HSK1',N'“你好” có nghĩa là gì?',N'["xin chào","lịch hẹn","trách nhiệm","bền vững"]',0),
(2,N'HSK1',N'我___学生。',N'["在","是","有","去"]',1),
(2,N'HSK1',N'小林去图书馆借书。

Mục đích đến thư viện là gì?',N'["Tìm việc","Mua vé","Mượn sách","Tham dự cuộc họp"]',2),
(2,N'HSK2',N'“预约” có nghĩa là gì?',N'["bền vững","xin chào","trách nhiệm","lịch hẹn"]',3),
(2,N'HSK2',N'昨天我___了三本书。',N'["买","很","的","从"]',0),
(2,N'HSK2',N'原定星期六的野餐因为大雨改到星期天。

Buổi dã ngoại được chuyển sang ngày nào?',N'["Thứ Bảy","Chủ nhật","Thứ Hai","Thứ Sáu"]',1),
(2,N'HSK3',N'“责任” có nghĩa là gì?',N'["lịch hẹn","xin chào","trách nhiệm","bền vững"]',2),
(2,N'HSK3',N'___下雨，我们还是出发了。',N'["只有","因为","如果","虽然"]',3),
(2,N'HSK3',N'这门课一共有十次课，小梅缺席了两次，其余都参加了。

Mai đã tham gia bao nhiêu buổi học?',N'["8 buổi","2 buổi","10 buổi","12 buổi"]',0),
(2,N'HSK4',N'“可持续” có nghĩa là gì?',N'["xin chào","bền vững","lịch hẹn","trách nhiệm"]',1),
(2,N'HSK4',N'只有认真准备，___能取得进步。',N'["又","就","才","也"]',2),
(2,N'HSK4',N'这项研究的参与者虽然很多，却都来自同一座城市，因此不能直接把结论推广到所有地区。

Hạn chế chính của nghiên cứu là gì?',N'["Kết quả luôn áp dụng toàn cầu","Không có người tham gia","Đã khảo sát mọi nơi","Mẫu chỉ ở một thành phố, khó khái quát cho mọi nơi"]',3),
(2,N'HSK5',N'“细微差别” có nghĩa là gì?',N'["sắc thái / khác biệt tinh tế","xin chào","lịch hẹn","trách nhiệm"]',0),
(2,N'HSK5',N'与其抱怨，___采取行动。',N'["由于","不如","以免","何况"]',1),
(2,N'HSK5',N'作者赞成远程工作的灵活性，但强调雇主必须保护隐私，并确保员工平等获取信息。

Quan điểm của tác giả về làm việc từ xa là gì?',N'["Phản đối hoàn toàn","Ủng hộ bất kể quyền riêng tư","Ủng hộ có điều kiện về riêng tư và tiếp cận thông tin","Chỉ đề cập lương thưởng"]',2),
(2,N'HSK6',N'“悖论” có nghĩa là gì?',N'["trách nhiệm","xin chào","lịch hẹn","nghịch lý"]',3),
(2,N'HSK6',N'他___没有放弃，反而更加努力了。',N'["非但","除非","既然","以便"]',0),
(2,N'HSK6',N'没有找到支持某一主张的证据，并不必然证明该主张错误，也可能反映调查方法的局限。

Có thể rút ra nhận định nào?',N'["Không có bằng chứng thì chắc chắn sai","Thiếu bằng chứng chưa đủ chứng minh nhận định sai","Mọi nhận định đều đúng","Không cần xem xét phương pháp nghiên cứu"]',1),
(2,N'HSK7-9',N'“认识论” có nghĩa là gì?',N'["lịch hẹn","xin chào","nhận thức luận","trách nhiệm"]',2),
(2,N'HSK7-9',N'计划固然周密，___执行仍需因地制宜。',N'["从而","因此","以致","但"]',3),
(2,N'HSK7-9',N'当一个理论能够解释现有材料，却无法排除其他同样合理的解释时，其说服力不应与结论的确定性混为一谈。

Tác giả phân biệt điều gì?',N'["Khả năng giải thích và mức độ chắc chắn của kết luận","Số người và số buổi học","Địa điểm và lịch hẹn","Mọi lý thuyết đều sai"]',0),
(3,N'TOPIK1',N'“안녕하세요” có nghĩa là gì?',N'["xin chào","lịch hẹn","trách nhiệm","bền vững"]',0),
(3,N'TOPIK1',N'저는 학생___.',N'["갑니다","입니다","먹습니다","있습니다"]',1),
(3,N'TOPIK1',N'린은 책을 빌리려고 도서관에 갑니다.

Mục đích đến thư viện là gì?',N'["Tìm việc","Mua vé","Mượn sách","Tham dự cuộc họp"]',2),
(3,N'TOPIK2',N'“예약” có nghĩa là gì?',N'["bền vững","xin chào","trách nhiệm","lịch hẹn"]',3),
(3,N'TOPIK2',N'어제 친구를 ___.',N'["만났어요","만나요","만날 거예요","만나세요"]',0),
(3,N'TOPIK2',N'토요일에 하기로 했던 소풍은 폭우 때문에 일요일로 미뤄졌습니다.

Buổi dã ngoại được chuyển sang ngày nào?',N'["Thứ Bảy","Chủ nhật","Thứ Hai","Thứ Sáu"]',1),
(3,N'TOPIK3',N'“책임” có nghĩa là gì?',N'["lịch hẹn","xin chào","trách nhiệm","bền vững"]',2),
(3,N'TOPIK3',N'비가 ___ 우산을 가져가세요.',N'["오려고","오지만","오거나","오니까"]',3),
(3,N'TOPIK3',N'수업은 모두 열 번이었습니다. 마이는 두 번 결석하고 나머지 수업에는 모두 참석했습니다.

Mai đã tham gia bao nhiêu buổi học?',N'["8 buổi","2 buổi","10 buổi","12 buổi"]',0),
(3,N'TOPIK4',N'“지속 가능한” có nghĩa là gì?',N'["xin chào","bền vững","lịch hẹn","trách nhiệm"]',1),
(3,N'TOPIK4',N'열심히 공부한 ___ 시험에 합격했다.',N'["중에","대신에","덕분에","뿐이다"]',2),
(3,N'TOPIK4',N'연구 참여자는 많았지만 모두 한 도시에서 모집했으므로 결과를 모든 지역에 그대로 적용하기는 어렵다.

Hạn chế chính của nghiên cứu là gì?',N'["Kết quả luôn áp dụng toàn cầu","Không có người tham gia","Đã khảo sát mọi nơi","Mẫu chỉ ở một thành phố, khó khái quát cho mọi nơi"]',3),
(3,N'TOPIK5',N'“미묘한 차이” có nghĩa là gì?',N'["sắc thái / khác biệt tinh tế","xin chào","lịch hẹn","trách nhiệm"]',0),
(3,N'TOPIK5',N'직접 확인하지 않고서는 사실이라고 ___ 어렵다.',N'["단정해서","단정하기","단정한 뒤","단정했지만"]',1),
(3,N'TOPIK5',N'필자는 재택근무의 유연성을 긍정적으로 평가하지만, 사생활 보호와 정보 접근의 공정성이 보장되어야 한다고 본다.

Quan điểm của tác giả về làm việc từ xa là gì?',N'["Phản đối hoàn toàn","Ủng hộ bất kể quyền riêng tư","Ủng hộ có điều kiện về riêng tư và tiếp cận thông tin","Chỉ đề cập lương thưởng"]',2),
(3,N'TOPIK6',N'“역설” có nghĩa là gì?',N'["trách nhiệm","xin chào","lịch hẹn","nghịch lý"]',3),
(3,N'TOPIK6',N'노력도 하지 않으면서 성공을 바라다니, 그야말로 ___.',N'["어불성설이다","금상첨화이다","일석이조이다","전화위복이다"]',0),
(3,N'TOPIK6',N'어떤 주장을 뒷받침할 증거가 발견되지 않았다는 사실만으로 그 주장이 거짓이라고 단정할 수는 없다. 이는 조사 방법의 한계를 드러낼 수도 있다.

Có thể rút ra nhận định nào?',N'["Không có bằng chứng thì chắc chắn sai","Thiếu bằng chứng chưa đủ chứng minh nhận định sai","Mọi nhận định đều đúng","Không cần xem xét phương pháp nghiên cứu"]',1),
(4,N'N5',N'“こんにちは” có nghĩa là gì?',N'["xin chào","lịch hẹn","trách nhiệm","bền vững"]',0),
(4,N'N5',N'わたしは学生___。',N'["ます","です","ある","する"]',1),
(4,N'N5',N'リンさんは本を借りに図書館へ行きます。

Mục đích đến thư viện là gì?',N'["Tìm việc","Mua vé","Mượn sách","Tham dự cuộc họp"]',2),
(4,N'N4',N'“予約” có nghĩa là gì?',N'["bền vững","xin chào","trách nhiệm","lịch hẹn"]',3),
(4,N'N4',N'昨日、図書館へ___。',N'["行きました","行きます","行きましょう","行きません"]',0),
(4,N'N4',N'土曜日に予定していたピクニックは、大雨のため日曜日に変更されました。

Buổi dã ngoại được chuyển sang ngày nào?',N'["Thứ Bảy","Chủ nhật","Thứ Hai","Thứ Sáu"]',1),
(4,N'N3',N'“責任” có nghĩa là gì?',N'["lịch hẹn","xin chào","trách nhiệm","bền vững"]',2),
(4,N'N3',N'雨が降っている___、試合は行われた。',N'["ことに","ために","ように","のに"]',3),
(4,N'N3',N'授業は全部で十回あった。マイさんは二回欠席し、それ以外はすべて出席した。

Mai đã tham gia bao nhiêu buổi học?',N'["8 buổi","2 buổi","10 buổi","12 buổi"]',0),
(4,N'N2',N'“微妙な違い” có nghĩa là gì?',N'["xin chào","sắc thái / khác biệt tinh tế","lịch hẹn","trách nhiệm"]',1),
(4,N'N2',N'この問題は、専門家___解決できないほど難しい。',N'["ばかりに","にだけ","でさえ","のうちに"]',2),
(4,N'N2',N'筆者は在宅勤務の柔軟性を評価する一方、個人情報の保護と情報への公平なアクセスが不可欠だと指摘している。

Quan điểm của tác giả về làm việc từ xa là gì?',N'["Chỉ đề cập lương thưởng","Ủng hộ bất kể quyền riêng tư","Phản đối hoàn toàn","Ủng hộ có điều kiện về riêng tư và tiếp cận thông tin"]',3),
(4,N'N1',N'“逆説” có nghĩa là gì?',N'["nghịch lý","xin chào","lịch hẹn","trách nhiệm"]',0),
(4,N'N1',N'十分な根拠がない以上、その結論には同意___。',N'["しがちだ","しかねる","し終える","しつつある"]',1),
(4,N'N1',N'ある主張を裏付ける証拠が見つからないからといって、その主張が誤りだと断定できるわけではない。調査の限界を示している可能性もある。

Có thể rút ra nhận định nào?',N'["Mọi nhận định đều đúng","Không có bằng chứng thì chắc chắn sai","Thiếu bằng chứng chưa đủ chứng minh nhận định sai","Không cần xem xét phương pháp nghiên cứu"]',2),
(5,N'A1',N'“bonjour” có nghĩa là gì?',N'["xin chào","lịch hẹn","trách nhiệm","bền vững"]',0),
(5,N'A1',N'Je ___ étudiant.',N'["es","suis","est","sommes"]',1),
(5,N'A1',N'Linh va à la bibliothèque pour emprunter un livre.

Mục đích đến thư viện là gì?',N'["Tìm việc","Mua vé","Mượn sách","Tham dự cuộc họp"]',2),
(5,N'A2',N'“rendez-vous” có nghĩa là gì?',N'["bền vững","xin chào","trách nhiệm","lịch hẹn"]',3),
(5,N'A2',N'Hier, nous ___ au musée.',N'["sommes allés","allons","irons","allez"]',0),
(5,N'A2',N'Le pique-nique prévu samedi est reporté à dimanche à cause de fortes pluies.

Buổi dã ngoại được chuyển sang ngày nào?',N'["Thứ Bảy","Chủ nhật","Thứ Hai","Thứ Sáu"]',1),
(5,N'B1',N'“responsabilité” có nghĩa là gì?',N'["lịch hẹn","xin chào","trách nhiệm","bền vững"]',2),
(5,N'B1',N'Si j''avais plus de temps, je ___ davantage.',N'["voyageais","voyagerai","voyage","voyagerais"]',3),
(5,N'B1',N'Le cours comptait dix séances. Mai en a manqué deux et a assisté à toutes les autres.

Mai đã tham gia bao nhiêu buổi học?',N'["8 buổi","2 buổi","10 buổi","12 buổi"]',0),
(5,N'B2',N'“durable” có nghĩa là gì?',N'["xin chào","bền vững","lịch hẹn","trách nhiệm"]',1),
(5,N'B2',N'Il faut que tu ___ à l''heure.',N'["viendras","viens","viennes","venais"]',2),
(5,N'B2',N'Malgré le nombre élevé de participants, l''étude porte sur une seule ville : ses résultats ne sont donc pas automatiquement généralisables.

Hạn chế chính của nghiên cứu là gì?',N'["Kết quả luôn áp dụng toàn cầu","Không có người tham gia","Đã khảo sát mọi nơi","Mẫu chỉ ở một thành phố, khó khái quát cho mọi nơi"]',3),
(5,N'C1',N'“nuance” có nghĩa là gì?',N'["sắc thái / khác biệt tinh tế","xin chào","lịch hẹn","trách nhiệm"]',0),
(5,N'C1',N'Bien qu''il ___ fatigué, il poursuit son travail.',N'["est","soit","sera","était"]',1),
(5,N'C1',N'L''auteur apprécie la souplesse du télétravail, à condition que la vie privée soit protégée et que chacun ait un accès équitable à l''information.

Quan điểm của tác giả về làm việc từ xa là gì?',N'["Phản đối hoàn toàn","Ủng hộ bất kể quyền riêng tư","Ủng hộ có điều kiện về riêng tư và tiếp cận thông tin","Chỉ đề cập lương thưởng"]',2),
(5,N'C2',N'“paradoxe” có nghĩa là gì?',N'["trách nhiệm","xin chào","lịch hẹn","nghịch lý"]',3),
(5,N'C2',N'Si j''avais su, je ___ autrement.',N'["serais parti","partirai","pars","partais"]',0),
(5,N'C2',N'L''absence de preuve en faveur d''une affirmation ne constitue pas nécessairement la preuve de sa fausseté ; elle peut révéler les limites de l''enquête.

Có thể rút ra nhận định nào?',N'["Không có bằng chứng thì chắc chắn sai","Thiếu bằng chứng chưa đủ chứng minh nhận định sai","Mọi nhận định đều đúng","Không cần xem xét phương pháp nghiên cứu"]',1),
(6,N'A1',N'“hallo” có nghĩa là gì?',N'["xin chào","lịch hẹn","trách nhiệm","bền vững"]',0),
(6,N'A1',N'Ich ___ Student.',N'["bist","bin","ist","sind"]',1),
(6,N'A1',N'Linh geht in die Bibliothek, um ein Buch auszuleihen.

Mục đích đến thư viện là gì?',N'["Tìm việc","Mua vé","Mượn sách","Tham dự cuộc họp"]',2),
(6,N'A2',N'“Termin” có nghĩa là gì?',N'["bền vững","xin chào","trách nhiệm","lịch hẹn"]',3),
(6,N'A2',N'Gestern ___ ich im Museum.',N'["war","bin","werde","sei"]',0),
(6,N'A2',N'Das für Samstag geplante Picknick wurde wegen starken Regens auf Sonntag verschoben.

Buổi dã ngoại được chuyển sang ngày nào?',N'["Thứ Bảy","Chủ nhật","Thứ Hai","Thứ Sáu"]',1),
(6,N'B1',N'“Verantwortung” có nghĩa là gì?',N'["lịch hẹn","xin chào","trách nhiệm","bền vững"]',2),
(6,N'B1',N'Wenn ich mehr Zeit hätte, ___ ich mehr lesen.',N'["bin","werde","habe","würde"]',3),
(6,N'B1',N'Der Kurs hatte zehn Termine. Mai fehlte zweimal und nahm an allen übrigen Terminen teil.

Mai đã tham gia bao nhiêu buổi học?',N'["8 buổi","2 buổi","10 buổi","12 buổi"]',0),
(6,N'B2',N'“nachhaltig” có nghĩa là gì?',N'["xin chào","bền vững","lịch hẹn","trách nhiệm"]',1),
(6,N'B2',N'___ es regnete, gingen wir spazieren.',N'["Damit","Weil","Obwohl","Sobald"]',2),
(6,N'B2',N'Obwohl viele Personen teilnahmen, stammen sie aus nur einer Stadt; die Ergebnisse lassen sich deshalb nicht ohne Weiteres verallgemeinern.

Hạn chế chính của nghiên cứu là gì?',N'["Kết quả luôn áp dụng toàn cầu","Không có người tham gia","Đã khảo sát mọi nơi","Mẫu chỉ ở một thành phố, khó khái quát cho mọi nơi"]',3),
(6,N'C1',N'“Nuance” có nghĩa là gì?',N'["sắc thái / khác biệt tinh tế","xin chào","lịch hẹn","trách nhiệm"]',0),
(6,N'C1',N'Er tat so, als ___ er von nichts.',N'["weiß","wüsste","wissen","gewusst"]',1),
(6,N'C1',N'Der Autor begrüßt die Flexibilität der Heimarbeit, sofern Privatsphäre und ein gleichberechtigter Zugang zu Informationen gewährleistet sind.

Quan điểm của tác giả về làm việc từ xa là gì?',N'["Phản đối hoàn toàn","Ủng hộ bất kể quyền riêng tư","Ủng hộ có điều kiện về riêng tư và tiếp cận thông tin","Chỉ đề cập lương thưởng"]',2),
(6,N'C2',N'“Paradox” có nghĩa là gì?',N'["trách nhiệm","xin chào","lịch hẹn","nghịch lý"]',3),
(6,N'C2',N'Hätte ich davon gewusst, ___ ich früher gekommen.',N'["wäre","werde","bin","habe"]',0),
(6,N'C2',N'Das Fehlen von Belegen für eine Behauptung ist nicht zwangsläufig ein Beleg für deren Unrichtigkeit, sondern kann auch die Grenzen der Untersuchung widerspiegeln.

Có thể rút ra nhận định nào?',N'["Không có bằng chứng thì chắc chắn sai","Thiếu bằng chứng chưa đủ chứng minh nhận định sai","Mọi nhận định đều đúng","Không cần xem xét phương pháp nghiên cứu"]',1),
(7,N'A1',N'“ciao” có nghĩa là gì?',N'["xin chào","lịch hẹn","trách nhiệm","bền vững"]',0),
(7,N'A1',N'Io ___ studente.',N'["sei","sono","è","siamo"]',1),
(7,N'A1',N'Linh va in biblioteca per prendere in prestito un libro.

Mục đích đến thư viện là gì?',N'["Tìm việc","Mua vé","Mượn sách","Tham dự cuộc họp"]',2),
(7,N'A2',N'“appuntamento” có nghĩa là gì?',N'["bền vững","xin chào","trách nhiệm","lịch hẹn"]',3),
(7,N'A2',N'Ieri noi ___ al museo.',N'["siamo andati","andiamo","andremo","andate"]',0),
(7,N'A2',N'Il picnic previsto per sabato è stato rinviato a domenica a causa della forte pioggia.

Buổi dã ngoại được chuyển sang ngày nào?',N'["Thứ Bảy","Chủ nhật","Thứ Hai","Thứ Sáu"]',1),
(7,N'B1',N'“responsabilità” có nghĩa là gì?',N'["lịch hẹn","xin chào","trách nhiệm","bền vững"]',2),
(7,N'B1',N'Se avessi tempo, ___ di più.',N'["leggevo","leggerò","leggo","leggerei"]',3),
(7,N'B1',N'Il corso comprendeva dieci lezioni. Mai ne ha saltate due e ha frequentato tutte le altre.

Mai đã tham gia bao nhiêu buổi học?',N'["8 buổi","2 buổi","10 buổi","12 buổi"]',0),
(7,N'B2',N'“sostenibile” có nghĩa là gì?',N'["xin chào","bền vững","lịch hẹn","trách nhiệm"]',1),
(7,N'B2',N'Spero che tu ___ bene.',N'["starai","stai","stia","stavi"]',2),
(7,N'B2',N'Nonostante i numerosi partecipanti, lo studio riguarda una sola città: i risultati non sono quindi automaticamente generalizzabili.

Hạn chế chính của nghiên cứu là gì?',N'["Kết quả luôn áp dụng toàn cầu","Không có người tham gia","Đã khảo sát mọi nơi","Mẫu chỉ ở một thành phố, khó khái quát cho mọi nơi"]',3),
(7,N'C1',N'“sfumatura” có nghĩa là gì?',N'["sắc thái / khác biệt tinh tế","xin chào","lịch hẹn","trách nhiệm"]',0),
(7,N'C1',N'Benché ___ tardi, continuarono a discutere.',N'["era","fosse","sarà","è"]',1),
(7,N'C1',N'L''autore apprezza la flessibilità del lavoro a distanza, purché siano garantiti la riservatezza e un accesso equo alle informazioni.

Quan điểm của tác giả về làm việc từ xa là gì?',N'["Phản đối hoàn toàn","Ủng hộ bất kể quyền riêng tư","Ủng hộ có điều kiện về riêng tư và tiếp cận thông tin","Chỉ đề cập lương thưởng"]',2),
(7,N'C2',N'“paradosso” có nghĩa là gì?',N'["trách nhiệm","xin chào","lịch hẹn","nghịch lý"]',3),
(7,N'C2',N'Se lo avessi saputo, ___ prima.',N'["sarei partito","partirò","parto","partivo"]',0),
(7,N'C2',N'L''assenza di prove a favore di un''affermazione non dimostra necessariamente che sia falsa; può invece rivelare i limiti dell''indagine.

Có thể rút ra nhận định nào?',N'["Không có bằng chứng thì chắc chắn sai","Thiếu bằng chứng chưa đủ chứng minh nhận định sai","Mọi nhận định đều đúng","Không cần xem xét phương pháp nghiên cứu"]',1),
(8,N'A1',N'“hola” có nghĩa là gì?',N'["xin chào","lịch hẹn","trách nhiệm","bền vững"]',0),
(8,N'A1',N'Yo ___ estudiante.',N'["eres","soy","es","somos"]',1),
(8,N'A1',N'Linh va a la biblioteca para pedir prestado un libro.

Mục đích đến thư viện là gì?',N'["Tìm việc","Mua vé","Mượn sách","Tham dự cuộc họp"]',2),
(8,N'A2',N'“cita” có nghĩa là gì?',N'["bền vững","xin chào","trách nhiệm","lịch hẹn"]',3),
(8,N'A2',N'Ayer nosotros ___ al museo.',N'["fuimos","vamos","iremos","vais"]',0),
(8,N'A2',N'El picnic previsto para el sábado se ha aplazado al domingo por las fuertes lluvias.

Buổi dã ngoại được chuyển sang ngày nào?',N'["Thứ Bảy","Chủ nhật","Thứ Hai","Thứ Sáu"]',1),
(8,N'B1',N'“responsabilidad” có nghĩa là gì?',N'["lịch hẹn","xin chào","trách nhiệm","bền vững"]',2),
(8,N'B1',N'Si tuviera tiempo, ___ más.',N'["viajaba","viajaré","viajo","viajaría"]',3),
(8,N'B1',N'El curso tenía diez sesiones. Mai faltó a dos y asistió a todas las demás.

Mai đã tham gia bao nhiêu buổi học?',N'["8 buổi","2 buổi","10 buổi","12 buổi"]',0),
(8,N'B2',N'“sostenible” có nghĩa là gì?',N'["xin chào","bền vững","lịch hẹn","trách nhiệm"]',1),
(8,N'B2',N'Espero que tú ___ bien.',N'["estarás","estás","estés","estabas"]',2),
(8,N'B2',N'Aunque participaron muchas personas, todas procedían de una sola ciudad; los resultados no se pueden generalizar automáticamente.

Hạn chế chính của nghiên cứu là gì?',N'["Kết quả luôn áp dụng toàn cầu","Không có người tham gia","Đã khảo sát mọi nơi","Mẫu chỉ ở một thành phố, khó khái quát cho mọi nơi"]',3),
(8,N'C1',N'“matiz” có nghĩa là gì?',N'["sắc thái / khác biệt tinh tế","xin chào","lịch hẹn","trách nhiệm"]',0),
(8,N'C1',N'Aunque ___ difícil, lo intentaremos. (Tình huống giả định)',N'["es","sea","será","fue"]',1),
(8,N'C1',N'El autor valora la flexibilidad del teletrabajo siempre que se proteja la privacidad y se garantice un acceso equitativo a la información.

Quan điểm của tác giả về làm việc từ xa là gì?',N'["Phản đối hoàn toàn","Ủng hộ bất kể quyền riêng tư","Ủng hộ có điều kiện về riêng tư và tiếp cận thông tin","Chỉ đề cập lương thưởng"]',2),
(8,N'C2',N'“paradoja” có nghĩa là gì?',N'["trách nhiệm","xin chào","lịch hẹn","nghịch lý"]',3),
(8,N'C2',N'Si lo hubiera sabido, ___ antes.',N'["habría salido","saldré","salgo","salía"]',0),
(8,N'C2',N'La ausencia de pruebas que respalden una afirmación no demuestra necesariamente su falsedad; puede revelar las limitaciones de la investigación.

Có thể rút ra nhận định nào?',N'["Không có bằng chứng thì chắc chắn sai","Thiếu bằng chứng chưa đủ chứng minh nhận định sai","Mọi nhận định đều đúng","Không cần xem xét phương pháp nghiên cứu"]',1),
(9,N'A1',N'“olá” có nghĩa là gì?',N'["xin chào","lịch hẹn","trách nhiệm","bền vững"]',0),
(9,N'A1',N'Eu ___ estudante.',N'["és","sou","é","somos"]',1),
(9,N'A1',N'Linh vai à biblioteca para pegar um livro emprestado.

Mục đích đến thư viện là gì?',N'["Tìm việc","Mua vé","Mượn sách","Tham dự cuộc họp"]',2),
(9,N'A2',N'“agendamento” có nghĩa là gì?',N'["bền vững","xin chào","trách nhiệm","lịch hẹn"]',3),
(9,N'A2',N'Ontem nós ___ ao museu.',N'["fomos","vamos","iremos","vão"]',0),
(9,N'A2',N'O piquenique previsto para sábado foi adiado para domingo por causa da chuva forte.

Buổi dã ngoại được chuyển sang ngày nào?',N'["Thứ Bảy","Chủ nhật","Thứ Hai","Thứ Sáu"]',1),
(9,N'B1',N'“responsabilidade” có nghĩa là gì?',N'["lịch hẹn","xin chào","trách nhiệm","bền vững"]',2),
(9,N'B1',N'Se eu tivesse tempo, ___ mais.',N'["viajava","viajarei","viajo","viajaria"]',3),
(9,N'B1',N'O curso teve dez aulas. Mai faltou a duas e participou de todas as outras.

Mai đã tham gia bao nhiêu buổi học?',N'["8 buổi","2 buổi","10 buổi","12 buổi"]',0),
(9,N'B2',N'“sustentável” có nghĩa là gì?',N'["xin chào","bền vững","lịch hẹn","trách nhiệm"]',1),
(9,N'B2',N'Espero que você ___ bem.',N'["estará","está","esteja","estava"]',2),
(9,N'B2',N'Apesar do grande número de participantes, todos vieram de uma única cidade; os resultados não podem ser generalizados automaticamente.

Hạn chế chính của nghiên cứu là gì?',N'["Kết quả luôn áp dụng toàn cầu","Không có người tham gia","Đã khảo sát mọi nơi","Mẫu chỉ ở một thành phố, khó khái quát cho mọi nơi"]',3),
(9,N'C1',N'“nuance” có nghĩa là gì?',N'["sắc thái / khác biệt tinh tế","xin chào","lịch hẹn","trách nhiệm"]',0),
(9,N'C1',N'Embora ___ tarde, continuaram a discussão.',N'["era","fosse","será","é"]',1),
(9,N'C1',N'O autor valoriza a flexibilidade do trabalho remoto, desde que a privacidade e o acesso equitativo às informações sejam garantidos.

Quan điểm của tác giả về làm việc từ xa là gì?',N'["Phản đối hoàn toàn","Ủng hộ bất kể quyền riêng tư","Ủng hộ có điều kiện về riêng tư và tiếp cận thông tin","Chỉ đề cập lương thưởng"]',2),
(9,N'C2',N'“paradoxo” có nghĩa là gì?',N'["trách nhiệm","xin chào","lịch hẹn","nghịch lý"]',3),
(9,N'C2',N'Se eu soubesse, ___ antes.',N'["teria saído","sairei","saio","saía"]',0),
(9,N'C2',N'A ausência de provas a favor de uma afirmação não demonstra necessariamente que ela seja falsa; pode refletir as limitações da investigação.

Có thể rút ra nhận định nào?',N'["Không có bằng chứng thì chắc chắn sai","Thiếu bằng chứng chưa đủ chứng minh nhận định sai","Mọi nhận định đều đúng","Không cần xem xét phương pháp nghiên cứu"]',1),
(10,N'A1',N'“здравствуйте” có nghĩa là gì?',N'["xin chào","lịch hẹn","trách nhiệm","bền vững"]',0),
(10,N'A1',N'Это ___ книга.',N'["мой","моя","моё","мои"]',1),
(10,N'A1',N'Линь идёт в библиотеку, чтобы взять книгу.

Mục đích đến thư viện là gì?',N'["Tìm việc","Mua vé","Mượn sách","Tham dự cuộc họp"]',2),
(10,N'A2',N'“запись на приём” có nghĩa là gì?',N'["bền vững","xin chào","trách nhiệm","lịch hẹn"]',3),
(10,N'A2',N'Вчера я ___ в музее.',N'["был","буду","быть","будешь"]',0),
(10,N'A2',N'Пикник, запланированный на субботу, перенесли на воскресенье из-за сильного дождя.

Buổi dã ngoại được chuyển sang ngày nào?',N'["Thứ Bảy","Chủ nhật","Thứ Hai","Thứ Sáu"]',1),
(10,N'B1',N'“ответственность” có nghĩa là gì?',N'["lịch hẹn","xin chào","trách nhiệm","bền vững"]',2),
(10,N'B1',N'Если бы у меня было время, я ___ больше.',N'["читай","читаю","буду читать","читал бы"]',3),
(10,N'B1',N'В курсе было десять занятий. Май пропустила два, а все остальные посетила.

Mai đã tham gia bao nhiêu buổi học?',N'["8 buổi","2 buổi","10 buổi","12 buổi"]',0),
(10,N'B2',N'“устойчивый” có nghĩa là gì?',N'["xin chào","bền vững","lịch hẹn","trách nhiệm"]',1),
(10,N'B2',N'___ дождь, мы продолжили путь.',N'["Из-за","Благодаря","Несмотря на","Вследствие"]',2),
(10,N'B2',N'Хотя участников было много, все они представляли один город, поэтому результаты нельзя автоматически распространять на другие регионы.

Hạn chế chính của nghiên cứu là gì?',N'["Kết quả luôn áp dụng toàn cầu","Không có người tham gia","Đã khảo sát mọi nơi","Mẫu chỉ ở một thành phố, khó khái quát cho mọi nơi"]',3),
(10,N'C1',N'“нюанс” có nghĩa là gì?',N'["sắc thái / khác biệt tinh tế","xin chào","lịch hẹn","trách nhiệm"]',0),
(10,N'C1',N'Он говорил так, ___ всё уже знал.',N'["потому что","как будто","для того чтобы","если бы не"]',1),
(10,N'C1',N'Автор ценит гибкость удалённой работы при условии защиты частной жизни и равного доступа сотрудников к информации.

Quan điểm của tác giả về làm việc từ xa là gì?',N'["Phản đối hoàn toàn","Ủng hộ bất kể quyền riêng tư","Ủng hộ có điều kiện về riêng tư và tiếp cận thông tin","Chỉ đề cập lương thưởng"]',2),
(10,N'C2',N'“парадокс” có nghĩa là gì?',N'["trách nhiệm","xin chào","lịch hẹn","nghịch lý"]',3),
(10,N'C2',N'Будь у нас больше данных, выводы ___ точнее.',N'["были бы","будут","есть","быть"]',0),
(10,N'C2',N'Отсутствие доказательств в пользу утверждения не обязательно доказывает его ложность: оно может отражать ограничения проведённого исследования.

Có thể rút ra nhận định nào?',N'["Không có bằng chứng thì chắc chắn sai","Thiếu bằng chứng chưa đủ chứng minh nhận định sai","Mọi nhận định đều đúng","Không cần xem xét phương pháp nghiên cứu"]',1),
(11,N'A1',N'“مرحبا” có nghĩa là gì?',N'["xin chào","lịch hẹn","trách nhiệm","bền vững"]',0),
(11,N'A1',N'أنا ___. (Tôi là học sinh)',N'["كتاب","طالب","بيت","قلم"]',1),
(11,N'A1',N'تذهب لين إلى المكتبة لاستعارة كتاب.

Mục đích đến thư viện là gì?',N'["Tìm việc","Mua vé","Mượn sách","Tham dự cuộc họp"]',2),
(11,N'A2',N'“موعد” có nghĩa là gì?',N'["bền vững","xin chào","trách nhiệm","lịch hẹn"]',3),
(11,N'A2',N'أمس ___ إلى المتحف.',N'["ذهبتُ","أذهبُ","سأذهبُ","اذهبْ"]',0),
(11,N'A2',N'تأجلت النزهة المقررة يوم السبت إلى يوم الأحد بسبب الأمطار الغزيرة.

Buổi dã ngoại được chuyển sang ngày nào?',N'["Thứ Bảy","Chủ nhật","Thứ Hai","Thứ Sáu"]',1),
(11,N'B1',N'“مسؤولية” có nghĩa là gì?',N'["lịch hẹn","xin chào","trách nhiệm","bền vững"]',2),
(11,N'B1',N'لو كان عندي وقت، ___ أكثر.',N'["لن أقرأَ","سأقرأُ","اقرأْ","لقرأتُ"]',3),
(11,N'B1',N'تضمنت الدورة عشرة دروس. غابت ماي عن درسين وحضرت بقية الدروس كلها.

Mai đã tham gia bao nhiêu buổi học?',N'["8 buổi","2 buổi","10 buổi","12 buổi"]',0),
(11,N'B2',N'“مستدام” có nghĩa là gì?',N'["xin chào","bền vững","lịch hẹn","trách nhiệm"]',1),
(11,N'B2',N'لن ___ الطالبُ عن الدرس.',N'["يتأخرْ","يتأخرُ","يتأخرَ","تأخّرَ"]',2),
(11,N'B2',N'على الرغم من كثرة المشاركين، فإنهم جميعاً من مدينة واحدة، ولذلك لا يمكن تعميم النتائج تلقائياً على جميع المناطق.

Hạn chế chính của nghiên cứu là gì?',N'["Kết quả luôn áp dụng toàn cầu","Không có người tham gia","Đã khảo sát mọi nơi","Mẫu chỉ ở một thành phố, khó khái quát cho mọi nơi"]',3),
(11,N'C1',N'“فارق دقيق” có nghĩa là gì?',N'["sắc thái / khác biệt tinh tế","xin chào","lịch hẹn","trách nhiệm"]',0),
(11,N'C1',N'لم ___ الباحثُ من عمله بعدُ.',N'["ينتهي","ينتهِ","انتهى","سينتهي"]',1),
(11,N'C1',N'يرى الكاتب أن مرونة العمل عن بُعد مفيدة، شريطة حماية الخصوصية وضمان وصول العاملين إلى المعلومات على قدم المساواة.

Quan điểm của tác giả về làm việc từ xa là gì?',N'["Phản đối hoàn toàn","Ủng hộ bất kể quyền riêng tư","Ủng hộ có điều kiện về riêng tư và tiếp cận thông tin","Chỉ đề cập lương thưởng"]',2),
(11,N'C2',N'“مفارقة” có nghĩa là gì?',N'["trách nhiệm","xin chào","lịch hẹn","nghịch lý"]',3),
(11,N'C2',N'___ تنوّعت الآراء، فإن الحوار يظل ضرورياً. (Dù quan điểm đa dạng)',N'["مهما","لأن","كي","حتى"]',0),
(11,N'C2',N'إن غياب الدليل المؤيد لادعاء ما لا يثبت بالضرورة بطلانه، فقد يعكس حدود البحث المتاح بدلاً من ذلك.

Có thể rút ra nhận định nào?',N'["Không có bằng chứng thì chắc chắn sai","Thiếu bằng chứng chưa đủ chứng minh nhận định sai","Mọi nhận định đều đúng","Không cần xem xét phương pháp nghiên cứu"]',1),
(12,N'A1',N'“नमस्ते” có nghĩa là gì?',N'["xin chào","lịch hẹn","trách nhiệm","bền vững"]',0),
(12,N'A1',N'मैं विद्यार्थी ___.',N'["है","हूँ","हो","हैं"]',1),
(12,N'A1',N'लिन किताब उधार लेने के लिए पुस्तकालय जाती है।

Mục đích đến thư viện là gì?',N'["Tìm việc","Mua vé","Mượn sách","Tham dự cuộc họp"]',2),
(12,N'A2',N'“मुलाकात का समय” có nghĩa là gì?',N'["bền vững","xin chào","trách nhiệm","lịch hẹn"]',3),
(12,N'A2',N'कल राम संग्रहालय ___.',N'["गया था","जाएगा","जाता है","जाओ"]',0),
(12,N'A2',N'भारी बारिश के कारण शनिवार की पिकनिक रविवार तक टाल दी गई है।

Buổi dã ngoại được chuyển sang ngày nào?',N'["Thứ Bảy","Chủ nhật","Thứ Hai","Thứ Sáu"]',1),
(12,N'B1',N'“ज़िम्मेदारी” có nghĩa là gì?',N'["lịch hẹn","xin chào","trách nhiệm","bền vững"]',2),
(12,N'B1',N'अगर मेरे पास समय होता, तो मैं और ___.',N'["पढ़ना","पढ़ूँगा","पढ़ो","पढ़ता"]',3),
(12,N'B1',N'पाठ्यक्रम में दस कक्षाएँ थीं। माई दो कक्षाओं में अनुपस्थित रही और बाकी सभी में उपस्थित थी।

Mai đã tham gia bao nhiêu buổi học?',N'["8 buổi","2 buổi","10 buổi","12 buổi"]',0),
(12,N'B2',N'“टिकाऊ” có nghĩa là gì?',N'["xin chào","bền vững","lịch hẹn","trách nhiệm"]',1),
(12,N'B2',N'बारिश होने के ___ हम बाहर गए।',N'["लिए","कारण","बावजूद","पहले"]',2),
(12,N'B2',N'अध्ययन में बहुत से लोग शामिल थे, लेकिन वे सभी एक ही शहर से थे; इसलिए परिणाम हर क्षेत्र पर अपने आप लागू नहीं होते।

Hạn chế chính của nghiên cứu là gì?',N'["Kết quả luôn áp dụng toàn cầu","Không có người tham gia","Đã khảo sát mọi nơi","Mẫu chỉ ở một thành phố, khó khái quát cho mọi nơi"]',3),
(12,N'C1',N'“सूक्ष्म अंतर” có nghĩa là gì?',N'["sắc thái / khác biệt tinh tế","xin chào","lịch hẹn","trách nhiệm"]',0),
(12,N'C1',N'उसने ऐसे कहा ___ उसे सब पता हो।',N'["क्योंकि","मानो","इसलिए","ताकि"]',1),
(12,N'C1',N'लेखक घर से काम करने की सुविधा का समर्थन करता है, बशर्ते निजता की रक्षा हो और सभी कर्मचारियों को सूचना तक समान पहुँच मिले।

Quan điểm của tác giả về làm việc từ xa là gì?',N'["Phản đối hoàn toàn","Ủng hộ bất kể quyền riêng tư","Ủng hộ có điều kiện về riêng tư và tiếp cận thông tin","Chỉ đề cập lương thưởng"]',2),
(12,N'C2',N'“विरोधाभास” có nghĩa là gì?',N'["trách nhiệm","xin chào","lịch hẹn","nghịch lý"]',3),
(12,N'C2',N'यदि पर्याप्त प्रमाण उपलब्ध होते, तो निष्कर्ष अधिक स्पष्ट ___.',N'["होते","होगा","है","होना"]',0),
(12,N'C2',N'किसी दावे के पक्ष में प्रमाण न मिलना आवश्यक रूप से उसके असत्य होने का प्रमाण नहीं है; यह उपलब्ध जाँच की सीमाओं को भी दर्शा सकता है।

Có thể rút ra nhận định nào?',N'["Không có bằng chứng thì chắc chắn sai","Thiếu bằng chứng chưa đủ chứng minh nhận định sai","Mọi nhận định đều đúng","Không cần xem xét phương pháp nghiên cứu"]',1),
(13,N'A1',N'“สวัสดี” có nghĩa là gì?',N'["xin chào","lịch hẹn","trách nhiệm","bền vững"]',0),
(13,N'A1',N'ฉัน___นักเรียน (Tôi là học sinh)',N'["กิน","เป็น","ไป","อ่าน"]',1),
(13,N'A1',N'ลินไปห้องสมุดเพื่อยืมหนังสือ

Mục đích đến thư viện là gì?',N'["Tìm việc","Mua vé","Mượn sách","Tham dự cuộc họp"]',2),
(13,N'A2',N'“การนัดหมาย” có nghĩa là gì?',N'["bền vững","xin chào","trách nhiệm","lịch hẹn"]',3),
(13,N'A2',N'เมื่อวานฉัน___พิพิธภัณฑ์มา',N'["ไป","จะไป","กำลังไป","อย่าไป"]',0),
(13,N'A2',N'การปิกนิกที่กำหนดไว้วันเสาร์เลื่อนไปเป็นวันอาทิตย์เพราะฝนตกหนัก

Buổi dã ngoại được chuyển sang ngày nào?',N'["Thứ Bảy","Chủ nhật","Thứ Hai","Thứ Sáu"]',1),
(13,N'B1',N'“ความรับผิดชอบ” có nghĩa là gì?',N'["lịch hẹn","xin chào","trách nhiệm","bền vững"]',2),
(13,N'B1',N'___มีเวลา ฉันจะอ่านหนังสือเพิ่ม (Nếu có thời gian)',N'["หรือ","เพราะ","แต่","ถ้า"]',3),
(13,N'B1',N'หลักสูตรมีทั้งหมดสิบครั้ง มายขาดเรียนสองครั้งและเข้าเรียนครั้งอื่นทั้งหมด

Mai đã tham gia bao nhiêu buổi học?',N'["8 buổi","2 buổi","10 buổi","12 buổi"]',0),
(13,N'B2',N'“ยั่งยืน” có nghĩa là gì?',N'["xin chào","bền vững","lịch hẹn","trách nhiệm"]',1),
(13,N'B2',N'___ฝนจะตก เราก็ยังออกเดินทาง (Mặc dù)',N'["ดังนั้น","เพราะว่า","แม้ว่า","หรือว่า"]',2),
(13,N'B2',N'แม้ว่าจะมีผู้เข้าร่วมวิจัยจำนวนมาก แต่ทุกคนมาจากเมืองเดียวกัน จึงไม่อาจสรุปว่าผลวิจัยใช้ได้กับทุกพื้นที่โดยอัตโนมัติ

Hạn chế chính của nghiên cứu là gì?',N'["Kết quả luôn áp dụng toàn cầu","Không có người tham gia","Đã khảo sát mọi nơi","Mẫu chỉ ở một thành phố, khó khái quát cho mọi nơi"]',3),
(13,N'C1',N'“ความแตกต่างเล็กน้อย” có nghĩa là gì?',N'["sắc thái / khác biệt tinh tế","xin chào","lịch hẹn","trách nhiệm"]',0),
(13,N'C1',N'เขาพูด___รู้เรื่องทั้งหมด (Như thể biết mọi chuyện)',N'["เพราะว่า","ราวกับว่า","เพื่อให้","ดังนั้น"]',1),
(13,N'C1',N'ผู้เขียนเห็นข้อดีของความยืดหยุ่นในการทำงานทางไกล โดยมีเงื่อนไขว่าต้องคุ้มครองความเป็นส่วนตัวและให้ทุกคนเข้าถึงข้อมูลอย่างเท่าเทียม

Quan điểm của tác giả về làm việc từ xa là gì?',N'["Phản đối hoàn toàn","Ủng hộ bất kể quyền riêng tư","Ủng hộ có điều kiện về riêng tư và tiếp cận thông tin","Chỉ đề cập lương thưởng"]',2),
(13,N'C2',N'“ปฏิทรรศน์” có nghĩa là gì?',N'["trách nhiệm","xin chào","lịch hẹn","nghịch lý"]',3),
(13,N'C2',N'___ผลวิจัยนี้จะมีประโยชน์ ก็ไม่ควรนำไปใช้โดยไม่พิจารณาบริบท (Mặc dù)',N'["ถึงแม้ว่า","เนื่องจาก","เพื่อที่","เพราะฉะนั้น"]',0),
(13,N'C2',N'การไม่พบหลักฐานสนับสนุนข้อกล่าวอ้างไม่ได้พิสูจน์เสมอไปว่าข้อกล่าวอ้างนั้นเป็นเท็จ แต่อาจสะท้อนข้อจำกัดของการศึกษาที่มีอยู่

Có thể rút ra nhận định nào?',N'["Không có bằng chứng thì chắc chắn sai","Thiếu bằng chứng chưa đủ chứng minh nhận định sai","Mọi nhận định đều đúng","Không cần xem xét phương pháp nghiên cứu"]',1),
(14,N'A1',N'“halo” có nghĩa là gì?',N'["xin chào","lịch hẹn","trách nhiệm","bền vững"]',0),
(14,N'A1',N'Saya ___ mahasiswa. (Tôi là sinh viên)',N'["makan","adalah","pergi","membaca"]',1),
(14,N'A1',N'Linh pergi ke perpustakaan untuk meminjam buku.

Mục đích đến thư viện là gì?',N'["Tìm việc","Mua vé","Mượn sách","Tham dự cuộc họp"]',2),
(14,N'A2',N'“janji temu” có nghĩa là gì?',N'["bền vững","xin chào","trách nhiệm","lịch hẹn"]',3),
(14,N'A2',N'Kemarin saya ___ pergi ke museum.',N'["sudah","akan","sedang","jangan"]',0),
(14,N'A2',N'Piknik yang dijadwalkan pada hari Sabtu ditunda hingga Minggu karena hujan lebat.

Buổi dã ngoại được chuyển sang ngày nào?',N'["Thứ Bảy","Chủ nhật","Thứ Hai","Thứ Sáu"]',1),
(14,N'B1',N'“tanggung jawab” có nghĩa là gì?',N'["lịch hẹn","xin chào","trách nhiệm","bền vững"]',2),
(14,N'B1',N'___ ada waktu, saya akan membaca lebih banyak.',N'["Atau","Karena","Tetapi","Jika"]',3),
(14,N'B1',N'Kursus itu terdiri atas sepuluh pertemuan. Mai tidak hadir dua kali dan mengikuti semua pertemuan lainnya.

Mai đã tham gia bao nhiêu buổi học?',N'["8 buổi","2 buổi","10 buổi","12 buổi"]',0),
(14,N'B2',N'“berkelanjutan” có nghĩa là gì?',N'["xin chào","bền vững","lịch hẹn","trách nhiệm"]',1),
(14,N'B2',N'___ hujan turun, kami tetap berangkat.',N'["Sehingga","Karena","Meskipun","Agar"]',2),
(14,N'B2',N'Walaupun pesertanya banyak, semuanya berasal dari satu kota sehingga hasil penelitian tidak dapat langsung digeneralisasi ke semua daerah.

Hạn chế chính của nghiên cứu là gì?',N'["Kết quả luôn áp dụng toàn cầu","Không có người tham gia","Đã khảo sát mọi nơi","Mẫu chỉ ở một thành phố, khó khái quát cho mọi nơi"]',3),
(14,N'C1',N'“nuansa” có nghĩa là gì?',N'["sắc thái / khác biệt tinh tế","xin chào","lịch hẹn","trách nhiệm"]',0),
(14,N'C1',N'Ia berbicara ___ mengetahui semuanya.',N'["supaya","seolah-olah","karena","akibatnya"]',1),
(14,N'C1',N'Penulis mendukung fleksibilitas kerja jarak jauh asalkan privasi dilindungi dan akses terhadap informasi diberikan secara adil.

Quan điểm của tác giả về làm việc từ xa là gì?',N'["Phản đối hoàn toàn","Ủng hộ bất kể quyền riêng tư","Ủng hộ có điều kiện về riêng tư và tiếp cận thông tin","Chỉ đề cập lương thưởng"]',2),
(14,N'C2',N'“paradoks” có nghĩa là gì?',N'["trách nhiệm","xin chào","lịch hẹn","nghịch lý"]',3),
(14,N'C2',N'___ data diperiksa, semakin jelas keterbatasan kesimpulannya.',N'["Semakin teliti","Walaupun teliti","Karena teliti","Agar teliti"]',0),
(14,N'C2',N'Tidak ditemukannya bukti yang mendukung suatu pernyataan belum tentu membuktikan bahwa pernyataan itu salah; hal tersebut dapat mencerminkan keterbatasan penelitian.

Có thể rút ra nhận định nào?',N'["Không có bằng chứng thì chắc chắn sai","Thiếu bằng chứng chưa đủ chứng minh nhận định sai","Mọi nhận định đều đúng","Không cần xem xét phương pháp nghiên cứu"]',1),
(15,N'A1',N'“xin chào” có nghĩa là gì trong tiếng Anh?',N'["hello","appointment","responsibility","sustainable"]',0),
(15,N'A1',N'Tôi ___ sinh viên.',N'["ở","là","đi","ăn"]',1),
(15,N'A1',N'Linh đến thư viện để mượn một cuốn sách.

Mục đích đến thư viện là gì?',N'["Tìm việc","Mua vé","Mượn sách","Tham dự cuộc họp"]',2),
(15,N'A2',N'“lịch hẹn” có nghĩa là gì trong tiếng Anh?',N'["sustainable","hello","responsibility","appointment"]',3),
(15,N'A2',N'Hôm qua, tôi ___ đến bảo tàng.',N'["đã","sẽ","sắp","hãy"]',0),
(15,N'A2',N'Buổi dã ngoại dự kiến vào thứ Bảy được chuyển sang Chủ nhật vì mưa lớn.

Buổi dã ngoại được chuyển sang ngày nào?',N'["Thứ Bảy","Chủ nhật","Thứ Hai","Thứ Sáu"]',1),
(15,N'B1',N'“trách nhiệm” có nghĩa là gì trong tiếng Anh?',N'["appointment","hello","responsibility","sustainable"]',2),
(15,N'B1',N'___ có thêm thời gian, tôi sẽ đọc nhiều hơn.',N'["Hoặc","Vì","Nhưng","Nếu"]',3),
(15,N'B1',N'Khóa học có mười buổi. Mai nghỉ hai buổi và tham dự tất cả các buổi còn lại.

Mai đã tham gia bao nhiêu buổi học?',N'["8 buổi","2 buổi","10 buổi","12 buổi"]',0),
(15,N'B2',N'“bền vững” có nghĩa là gì trong tiếng Anh?',N'["hello","sustainable","appointment","responsibility"]',1),
(15,N'B2',N'___ trời mưa, chúng tôi vẫn khởi hành.',N'["Do đó","Bởi vì","Mặc dù","Để mà"]',2),
(15,N'B2',N'Dù có nhiều người tham gia, nghiên cứu chỉ khảo sát một thành phố; kết quả vì vậy không thể tự động áp dụng cho mọi địa phương.

Hạn chế chính của nghiên cứu là gì?',N'["Kết quả luôn áp dụng toàn cầu","Không có người tham gia","Đã khảo sát mọi nơi","Mẫu chỉ ở một thành phố, khó khái quát cho mọi nơi"]',3),
(15,N'C1',N'“sắc thái” có nghĩa là gì trong tiếng Anh?',N'["nuance","hello","appointment","responsibility"]',0),
(15,N'C1',N'Anh ấy nói ___ đã biết hết mọi chuyện.',N'["bởi vì","như thể","cho nên","nhằm để"]',1),
(15,N'C1',N'Tác giả ủng hộ sự linh hoạt của làm việc từ xa, với điều kiện quyền riêng tư và khả năng tiếp cận thông tin bình đẳng được bảo đảm.

Quan điểm của tác giả về làm việc từ xa là gì?',N'["Phản đối hoàn toàn","Ủng hộ bất kể quyền riêng tư","Ủng hộ có điều kiện về riêng tư và tiếp cận thông tin","Chỉ đề cập lương thưởng"]',2),
(15,N'C2',N'“nghịch lý” có nghĩa là gì trong tiếng Anh?',N'["responsibility","hello","appointment","paradox"]',3),
(15,N'C2',N'___ số liệu được thu thập kỹ lưỡng, kết luận vẫn cần được kiểm chứng độc lập.',N'["Dẫu","Bởi vì","Để","Do đó"]',0),
(15,N'C2',N'Không tìm thấy bằng chứng ủng hộ một nhận định chưa đủ để chứng minh nhận định ấy sai; điều đó cũng có thể phản ánh giới hạn của quá trình khảo sát.

Có thể rút ra nhận định nào?',N'["Không có bằng chứng thì chắc chắn sai","Thiếu bằng chứng chưa đủ chứng minh nhận định sai","Mọi nhận định đều đúng","Không cần xem xét phương pháp nghiên cứu"]',1),
(16,N'A1',N'“merhaba” có nghĩa là gì?',N'["xin chào","lịch hẹn","trách nhiệm","bền vững"]',0),
(16,N'A1',N'Ben bir ___. (Tôi là sinh viên)',N'["öğrencisin","öğrenciyim","öğrenciye","öğrencinin"]',1),
(16,N'A1',N'Linh kitap ödünç almak için kütüphaneye gidiyor.

Mục đích đến thư viện là gì?',N'["Tìm việc","Mua vé","Mượn sách","Tham dự cuộc họp"]',2),
(16,N'A2',N'“randevu” có nghĩa là gì?',N'["bền vững","xin chào","trách nhiệm","lịch hẹn"]',3),
(16,N'A2',N'Dün müzeye ___.',N'["gittim","gideceğim","gidiyorum","git"]',0),
(16,N'A2',N'Cumartesi yapılması planlanan piknik, şiddetli yağmur nedeniyle pazar gününe ertelendi.

Buổi dã ngoại được chuyển sang ngày nào?',N'["Thứ Bảy","Chủ nhật","Thứ Hai","Thứ Sáu"]',1),
(16,N'B1',N'“sorumluluk” có nghĩa là gì?',N'["lịch hẹn","xin chào","trách nhiệm","bền vững"]',2),
(16,N'B1',N'Zamanım olsaydı daha çok ___.',N'["oku","okuyacağım","okuyorum","okurdum"]',3),
(16,N'B1',N'Kursta on ders vardı. Mai iki derse katılmadı ve diğer derslerin hepsine katıldı.

Mai đã tham gia bao nhiêu buổi học?',N'["8 buổi","2 buổi","10 buổi","12 buổi"]',0),
(16,N'B2',N'“sürdürülebilir” có nghĩa là gì?',N'["xin chào","bền vững","lịch hẹn","trách nhiệm"]',1),
(16,N'B2',N'Yağmur yağmasına ___ yola çıktık.',N'["için","çünkü","rağmen","dolayı"]',2),
(16,N'B2',N'Katılımcı sayısı yüksek olsa da hepsi aynı şehirden seçildiği için sonuçlar tüm bölgelere kendiliğinden genellenemez.

Hạn chế chính của nghiên cứu là gì?',N'["Kết quả luôn áp dụng toàn cầu","Không có người tham gia","Đã khảo sát mọi nơi","Mẫu chỉ ở một thành phố, khó khái quát cho mọi nơi"]',3),
(16,N'C1',N'“nüans” có nghĩa là gì?',N'["sắc thái / khác biệt tinh tế","xin chào","lịch hẹn","trách nhiệm"]',0),
(16,N'C1',N'Her şeyi biliyor___ konuştu.',N'["mak için","muş gibi","duğu için","dıktan sonra"]',1),
(16,N'C1',N'Yazar, mahremiyetin korunması ve bilgiye eşit erişimin sağlanması koşuluyla uzaktan çalışmanın esnekliğini destekliyor.

Quan điểm của tác giả về làm việc từ xa là gì?',N'["Phản đối hoàn toàn","Ủng hộ bất kể quyền riêng tư","Ủng hộ có điều kiện về riêng tư và tiếp cận thông tin","Chỉ đề cập lương thưởng"]',2),
(16,N'C2',N'“paradoks” có nghĩa là gì?',N'["trách nhiệm","xin chào","lịch hẹn","nghịch lý"]',3),
(16,N'C2',N'Veriler ne kadar ayrıntılı ___ olsun, sonuçlar bağımsız olarak sınanmalıdır.',N'["olursa","olacak","oldu","olmak"]',0),
(16,N'C2',N'Bir iddiayı destekleyen kanıtın bulunmaması, o iddianın yanlış olduğunu zorunlu olarak göstermez; mevcut araştırmanın sınırlarını da yansıtabilir.

Có thể rút ra nhận định nào?',N'["Không có bằng chứng thì chắc chắn sai","Thiếu bằng chứng chưa đủ chứng minh nhận định sai","Mọi nhận định đều đúng","Không cần xem xét phương pháp nghiên cứu"]',1);
