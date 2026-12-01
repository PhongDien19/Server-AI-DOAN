CREATE DATABASE IF NOT EXISTS huong_nghiep_db
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;

USE huong_nghiep_db;
SET NAMES utf8mb4;

CREATE TABLE IF NOT EXISTS danhmuc_nganh (
  MaNganh VARCHAR(50) NOT NULL,
  TenNganh VARCHAR(150) NOT NULL,
  KhoiNganh VARCHAR(100) NOT NULL,
  MoTaNganh TEXT NULL,
  PRIMARY KEY (MaNganh)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS danhmuc_hoso_nganh (
  MaHoSo INT NOT NULL AUTO_INCREMENT,
  MaNganh VARCHAR(50) NOT NULL,
  HoSoHolland TEXT NOT NULL,
  TinhCachPhuHop TEXT NULL,
  KyNangCanThiet TEXT NULL,
  MonHocNenTang TEXT NULL,
  YeuCauNgoaiNgu TEXT NULL,
  HuongNgheNghiep TEXT NULL,
  NganhLienQuan TEXT NULL,
  TrienVongViecLam TEXT NULL,
  PRIMARY KEY (MaHoSo),
  UNIQUE KEY uq_danhmuc_hoso_nganh_MaNganh (MaNganh),
  CONSTRAINT fk_hoso_nganh_nganh
    FOREIGN KEY (MaNganh) REFERENCES danhmuc_nganh (MaNganh)
    ON UPDATE CASCADE ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS danhmuc_truong (
  MaTruong VARCHAR(50) NOT NULL,
  TenTruong VARCHAR(150) NOT NULL,
  MaTuyenSinh VARCHAR(20) NOT NULL,
  Mien VARCHAR(20) NOT NULL,
  TinhThanh VARCHAR(100) NOT NULL,
  LoaiHinh VARCHAR(50) NOT NULL DEFAULT 'Công lập',
  TrangWeb VARCHAR(255) NULL,
  HocPhi VARCHAR(100) NULL,
  TyLeViecLam FLOAT NULL,
  PRIMARY KEY (MaTruong),
  KEY idx_danhmuc_truong_Mien (Mien),
  KEY idx_danhmuc_truong_TinhThanh (TinhThanh),
  KEY idx_danhmuc_truong_MaTuyenSinh (MaTuyenSinh)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS danhmuc_diemchuan (
  MaDiemChuan INT NOT NULL AUTO_INCREMENT,
  MaTruong VARCHAR(50) NOT NULL,
  MaNganh VARCHAR(50) NOT NULL,
  TenNganhTaiTruong VARCHAR(150) NULL,
  NamTuyenSinh INT NOT NULL DEFAULT 2024,
  PhuongThucXetTuyen VARCHAR(100) NOT NULL DEFAULT 'Điểm thi tốt nghiệp THPT',
  DiemChuan FLOAT NOT NULL,
  ThangDiem VARCHAR(20) NOT NULL DEFAULT '30',
  NguonXacMinh VARCHAR(255) NULL,
  PRIMARY KEY (MaDiemChuan),
  KEY idx_danhmuc_diemchuan_MaTruong (MaTruong),
  KEY idx_danhmuc_diemchuan_MaNganh (MaNganh),
  KEY idx_danhmuc_diemchuan_NamTuyenSinh (NamTuyenSinh),
  CONSTRAINT fk_diemchuan_truong
    FOREIGN KEY (MaTruong) REFERENCES danhmuc_truong (MaTruong)
    ON UPDATE CASCADE ON DELETE CASCADE,
  CONSTRAINT fk_diemchuan_nganh
    FOREIGN KEY (MaNganh) REFERENCES danhmuc_nganh (MaNganh)
    ON UPDATE CASCADE ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS taikhoan (
  MaTK INT NOT NULL AUTO_INCREMENT,
  MatKhau VARCHAR(100) NULL,
  HoTen VARCHAR(100) NULL,
  Email VARCHAR(50) NULL,
  VaiTro VARCHAR(20) NOT NULL DEFAULT 'user',
  TrangThai TINYINT(1) NOT NULL DEFAULT 1,
  NgayTao DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  SoLuongTokenTracNghiem INT NULL DEFAULT 3,
  SoLuongTokenChat INT NULL DEFAULT 3,
  LanDangNhapCuoi DATETIME NULL,
  PRIMARY KEY (MaTK),
  UNIQUE KEY uq_taikhoan_Email (Email)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS nguoidung (
  MaND INT NOT NULL AUTO_INCREMENT,
  MaTK INT NOT NULL,
  HoTen VARCHAR(100) NOT NULL,
  Tuoi INT NULL,
  TrinhDoHocVan VARCHAR(100) NULL,
  KhuVucHT VARCHAR(100) NULL,
  SoThich TEXT NULL,
  NganhMucTieu VARCHAR(100) NULL,
  PRIMARY KEY (MaND),
  UNIQUE KEY uq_nguoidung_MaTK (MaTK),
  CONSTRAINT fk_nguoidung_taikhoan
    FOREIGN KEY (MaTK) REFERENCES taikhoan (MaTK)
    ON UPDATE CASCADE ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS nganhang_cauhoi (
  MaCauHoi VARCHAR(50) NOT NULL,
  PhanMuc VARCHAR(30) NOT NULL,
  DoiTuong VARCHAR(20) NOT NULL DEFAULT 'all',
  LoaiCauHoi VARCHAR(30) NOT NULL,
  NoiDung TEXT NOT NULL,
  DanhSachLuaChon TEXT NULL,
  QuyTacTinhDiem TEXT NULL,
  LuatChuyenBai TEXT NULL,
  PhienBan VARCHAR(20) NOT NULL DEFAULT '1.0.0',
  ThuTuHienThi INT NOT NULL DEFAULT 1,
  DangSuDung TINYINT(1) NOT NULL DEFAULT 1,
  PRIMARY KEY (MaCauHoi),
  KEY idx_nganhang_cauhoi_PhanMuc (PhanMuc),
  KEY idx_nganhang_cauhoi_DoiTuong (DoiTuong),
  KEY idx_nganhang_cauhoi_DangSuDung (DangSuDung)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS danhgia_phien (
  MaPhien VARCHAR(50) NOT NULL,
  MaTK INT NULL,
  LuongTracNghiem VARCHAR(20) NOT NULL DEFAULT 'main',
  DoiTuong VARCHAR(20) NOT NULL DEFAULT 'student',
  KhuVucMongMuon VARCHAR(20) NULL,
  MaNganhMucTieu VARCHAR(50) NULL,
  MucDoChacChan INT NULL,
  LyDoChonNganh TEXT NULL,
  PhanHienTai VARCHAR(30) NOT NULL DEFAULT 'profile',
  CacPhanDaXong TEXT NULL,
  TrangThai VARCHAR(20) NOT NULL DEFAULT 'in_progress',
  DiemTinTuong INT NULL,
  NgayTao DATETIME NOT NULL,
  NgayCapNhat DATETIME NOT NULL,
  PRIMARY KEY (MaPhien),
  KEY idx_danhgia_phien_MaTK (MaTK),
  KEY idx_danhgia_phien_TrangThai (TrangThai),
  CONSTRAINT fk_danhgia_phien_taikhoan
    FOREIGN KEY (MaTK) REFERENCES taikhoan (MaTK)
    ON UPDATE CASCADE ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS danhgia_thanhphan (
  MaThanhPhan INT NOT NULL AUTO_INCREMENT,
  MaPhien VARCHAR(50) NOT NULL,
  LoaiThanhPhan VARCHAR(30) NOT NULL,
  DiemChuanHoa FLOAT NULL,
  ChiTietDiem TEXT NULL,
  ThoiGianHoanThanh DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (MaThanhPhan),
  KEY idx_danhgia_thanhphan_MaPhien (MaPhien),
  CONSTRAINT fk_danhgia_thanhphan_phien
    FOREIGN KEY (MaPhien) REFERENCES danhgia_phien (MaPhien)
    ON UPDATE CASCADE ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS danhgia_cautraloi (
  MaTL INT NOT NULL AUTO_INCREMENT,
  MaPhien VARCHAR(50) NOT NULL,
  MaCauHoi VARCHAR(50) NOT NULL,
  PhanTracNghiem VARCHAR(30) NOT NULL,
  CauTraLoi TEXT NULL,
  DongGopDiem TEXT NULL,
  NgayTao DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (MaTL),
  KEY idx_danhgia_cautraloi_MaPhien (MaPhien),
  KEY idx_danhgia_cautraloi_MaCauHoi (MaCauHoi),
  CONSTRAINT fk_danhgia_cautraloi_phien
    FOREIGN KEY (MaPhien) REFERENCES danhgia_phien (MaPhien)
    ON UPDATE CASCADE ON DELETE CASCADE,
  CONSTRAINT fk_danhgia_cautraloi_cauhoi
    FOREIGN KEY (MaCauHoi) REFERENCES nganhang_cauhoi (MaCauHoi)
    ON UPDATE CASCADE ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS danhgia_ketqua (
  MaKetQua INT NOT NULL AUTO_INCREMENT,
  MaPhien VARCHAR(50) NOT NULL,
  MaTK INT NULL,
  MaNganhMucTieu VARCHAR(50) NULL,
  DiemPhuHop FLOAT NOT NULL DEFAULT 0,
  MucPhuHop VARCHAR(50) NOT NULL DEFAULT 'Chưa đánh giá',
  KhuyenNghiHanhDong TEXT NULL,
  DiemHolland TEXT NULL,
  DiemTinhCach TEXT NULL,
  DiemNgoaiNgu FLOAT NULL,
  DiemHocTap FLOAT NULL,
  DiemViecLam FLOAT NULL,
  NganhGoiY TEXT NULL,
  DiemManh TEXT NULL,
  CanCaiThien TEXT NULL,
  PhienBanCham VARCHAR(20) NOT NULL DEFAULT 'v1.0.0',
  NgayTao DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (MaKetQua),
  UNIQUE KEY uq_danhgia_ketqua_MaPhien (MaPhien),
  KEY idx_danhgia_ketqua_MaTK (MaTK),
  CONSTRAINT fk_danhgia_ketqua_phien
    FOREIGN KEY (MaPhien) REFERENCES danhgia_phien (MaPhien)
    ON UPDATE CASCADE ON DELETE CASCADE,
  CONSTRAINT fk_danhgia_ketqua_taikhoan
    FOREIGN KEY (MaTK) REFERENCES taikhoan (MaTK)
    ON UPDATE CASCADE ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS danhgia_trustcheck (
  MaKiemTraTinCay INT NOT NULL AUTO_INCREMENT,
  MaPhien VARCHAR(50) NOT NULL,
  MaTK INT NULL,
  PhanDanhGia VARCHAR(30) NOT NULL DEFAULT 'overall',
  DiemTinTuong INT NOT NULL,
  DongYKetQua TINYINT(1) NOT NULL DEFAULT 1,
  LyDoKhongDongY TEXT NULL,
  GopYChiTiet TEXT NULL,
  HuongXuLyTiep VARCHAR(100) NULL,
  NgayTao DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (MaKiemTraTinCay),
  KEY idx_danhgia_trustcheck_MaPhien (MaPhien),
  CONSTRAINT fk_danhgia_trustcheck_phien
    FOREIGN KEY (MaPhien) REFERENCES danhgia_phien (MaPhien)
    ON UPDATE CASCADE ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Import dữ liệu mẫu ban đầu; thông tin các ngành và trường được quản lý tại đây.
-- SEED DATA START
INSERT INTO danhmuc_nganh (MaNganh, TenNganh, KhoiNganh, MoTaNganh) VALUES
  ('CNTT', 'Công nghệ thông tin', 'Công nghệ', 'Nghiên cứu, phát triển và ứng dụng phần mềm, hệ thống mạng, trí tuệ nhân tạo và dữ liệu.'),
  ('KTPM', 'Kỹ thuật phần mềm', 'Công nghệ', 'Chuyên sâu về quy trình phát triển, thiết kế kiến trúc, kiểm thử và bảo trì hệ thống phần mềm quy mô lớn.'),
  ('QTKD', 'Quản trị kinh doanh', 'Kinh tế - Quản lý', 'Đào tạo kiến thức quản trị, chiến lược vận hành doanh nghiệp, đàm phán thương mại và lãnh đạo.'),
  ('MKT', 'Marketing', 'Kinh tế - Quản lý', 'Nghiên cứu thị trường, xây dựng chiến lược thương hiệu, quảng cáo kỹ thuật số và trải nghiệm khách hàng.'),
  ('TCNH', 'Tài chính - Ngân hàng', 'Kinh tế - Quản lý', 'Quản trị dòng tiền, đầu tư tài chính, thị trường chứng khoán, định giá và ngân hàng thương mại.'),
  ('KETOAN', 'Kế toán - Kiểm toán', 'Kinh tế - Quản lý', 'Thu thập, xử lý và kiểm tra thông tin tài chính, lập báo cáo thuế và đảm bảo tuân thủ chuẩn mực kế toán.'),
  ('NNA', 'Ngôn ngữ Anh', 'Ngôn ngữ', 'Nghiên cứu văn hóa, ngôn ngữ học, biên phiên dịch và ứng dụng tiếng Anh trong thương mại quốc tế.'),
  ('TKDH', 'Thiết kế đồ họa', 'Nghệ thuật - Thiết kế', 'Kết hợp mỹ thuật và công nghệ để truyền tải thông điệp thị giác qua hình ảnh, UI/UX, ấn phẩm và hoạt họa.'),
  ('YDK', 'Y đa khoa', 'Y tế', 'Chẩn đoán, điều trị, phục hồi chức năng và bảo vệ sức khỏe cho bệnh nhân tại các cơ sở y tế.'),
  ('LOGISTICS', 'Logistics và Quản lý chuỗi cung ứng', 'Kinh tế - Quản lý', 'Quản lý dòng chảy hàng hóa, kho bãi, vận tải quốc tế và chuỗi cung ứng từ nhà sản xuất tới người tiêu dùng.');

INSERT INTO danhmuc_hoso_nganh (MaNganh, HoSoHolland, TinhCachPhuHop, KyNangCanThiet, MonHocNenTang, YeuCauNgoaiNgu, HuongNgheNghiep, NganhLienQuan, TrienVongViecLam) VALUES
  ('CNTT', '{"R":6,"I":10,"A":4,"S":3,"E":5,"C":7}', '["INTJ","INTP","ISTJ","ENTP","ISTP"]', '["Tư duy logic","Khả năng tự học công nghệ mới","Lập trình căn bản","Giải quyết vấn đề"]', '["Toán","Tin học","Tiếng Anh"]', '{"level":"B1","ielts":5.5,"toeic":550,"isRequired":true}', '["Kỹ sư phần mềm","Chuyên viên trí tuệ nhân tạo","Quản trị hệ thống Cloud","Kỹ sư an toàn thông tin"]', '["KTPM","KHMT","HTTT","ATTT"]', '{"demand":"Rất cao","avgSalary":"15 - 35 triệu VNĐ","growthRate":"15%/năm"}'),
  ('KTPM', '{"R":5,"I":9,"A":5,"S":4,"E":6,"C":8}', '["INTJ","INTP","ISTJ","INFJ"]', '["Lập trình ứng dụng Web/App","Kiểm thử phần mềm (QA/QC)","Làm việc nhóm Agile/Scrum"]', '["Toán","Tin học","Tiếng Anh"]', '{"level":"B1","ielts":5.5,"toeic":600,"isRequired":true}', '["Full-stack Developer","Mobile App Developer","Software Architect","Product Owner"]', '["CNTT","KHMT","HTTT"]', '{"demand":"Rất cao","avgSalary":"16 - 38 triệu VNĐ","growthRate":"16%/năm"}'),
  ('QTKD', '{"R":2,"I":5,"A":4,"S":7,"E":10,"C":6}', '["ENTJ","ESTJ","ENFJ","ESTP","ESFJ"]', '["Giao tiếp thuyết phục","Quản lý thời gian","Lập kế hoạch chiến lược","Giải quyết xung đột"]', '["Toán","Tiếng Anh","Ngữ văn"]', '{"level":"B1","ielts":5.5,"toeic":600,"isRequired":false}', '["Chuyên viên phát triển kinh doanh","Quản lý dự án","Chuyên viên vận hành","Khởi nghiệp"]', '["MKT","TCNH","LOGISTICS"]', '{"demand":"Cao","avgSalary":"12 - 25 triệu VNĐ","growthRate":"10%/năm"}'),
  ('MKT', '{"R":2,"I":6,"A":9,"S":7,"E":9,"C":4}', '["ENFP","ENTP","ESFP","ENFJ"]', '["Sáng tạo nội dung","Phân tích dữ liệu người dùng","Quản lý mạng xã hội","Bắt trend thị trường"]', '["Tiếng Anh","Ngữ văn","Toán"]', '{"level":"B1","ielts":6,"toeic":650,"isRequired":true}', '["Digital Marketing Specialist","Content Creator","Brand Manager","Media Planner"]', '["QTKD","TKDH","TRUYENTHONG"]', '{"demand":"Rất cao","avgSalary":"12 - 28 triệu VNĐ","growthRate":"14%/năm"}'),
  ('TCNH', '{"R":2,"I":8,"A":2,"S":5,"E":8,"C":9}', '["ISTJ","ESTJ","INTJ","ENTJ"]', '["Phân tích báo cáo tài chính","Mô hình hóa tài chính","Tính toán cẩn thận","Quản trị rủi ro"]', '["Toán","Tiếng Anh"]', '{"level":"B1","ielts":5.5,"toeic":600,"isRequired":true}', '["Chuyên viên phân tích đầu tư","Chuyên viên tín dụng ngân hàng","Quản lý quỹ","Môi giới chứng khoán"]', '["KETOAN","QTKD"]', '{"demand":"Khá cao","avgSalary":"14 - 30 triệu VNĐ","growthRate":"9%/năm"}'),
  ('KETOAN', '{"R":3,"I":7,"A":1,"S":4,"E":5,"C":10}', '["ISTJ","ISFJ","ESTJ"]', '["Thành thạo Excel","Nắm vững luật thuế","Tính trung thực và tỉ mỉ","Chịu áp lực số liệu"]', '["Toán","Tiếng Anh"]', '{"level":"A2","ielts":5,"toeic":500,"isRequired":false}', '["Kế toán tổng hợp","Kiểm toán viên độc lập","Chuyên viên tư vấn thuế","Kế toán trưởng"]', '["TCNH","QTKD"]', '{"demand":"Rất ổn định","avgSalary":"10 - 22 triệu VNĐ","growthRate":"8%/năm"}'),
  ('NNA', '{"R":1,"I":6,"A":8,"S":8,"E":6,"C":5}', '["ENFP","INFJ","INFP","ISFJ","ESFJ"]', '["Ngoại ngữ xuất sắc (4 kỹ năng)","Biên phiên dịch","Giao tiếp liên văn hóa","Soạn thảo văn bản"]', '["Tiếng Anh","Ngữ văn"]', '{"level":"B2","ielts":6.5,"toeic":750,"isRequired":true}', '["Biên phiên dịch viên","Giảng viên tiếng Anh","Chuyên viên đối ngoại","Điều phối viên quốc tế"]', '["MKT","QTKD","QUANHEXAHOI"]', '{"demand":"Cao","avgSalary":"12 - 26 triệu VNĐ","growthRate":"11%/năm"}'),
  ('TKDH', '{"R":4,"I":5,"A":10,"S":4,"E":5,"C":3}', '["ISFP","INFP","INTP","ENFP"]', '["Sử dụng công cụ Adobe (Photoshop, AI)","Tư duy thẩm mỹ & màu sắc","Thiết kế giao diện UI/UX"]', '["Mỹ thuật","Tin học","Ngữ văn"]', '{"level":"A2","ielts":5,"toeic":500,"isRequired":false}', '["Graphic Designer","UI/UX Designer","Motion Graphic Artist","Art Director"]', '["MKT","CNTT"]', '{"demand":"Rất cao","avgSalary":"12 - 28 triệu VNĐ","growthRate":"15%/năm"}'),
  ('YDK', '{"R":6,"I":10,"A":2,"S":9,"E":4,"C":7}', '["INFJ","ISFJ","INTJ","ISTJ"]', '["Khả năng ghi nhớ kiến thức khổng lồ","Thao tác lâm sàng chính xác","Tinh thần y đức và lòng trắc ẩn","Chịu áp lực ca trực"]', '["Hóa học","Sinh học","Toán"]', '{"level":"B1","ielts":5.5,"toeic":550,"isRequired":true}', '["Bác sĩ điều trị","Bác sĩ nội trú","Bác sĩ nghiên cứu y học","Giảng viên trường y"]', '["DUOCHOC","RHM"]', '{"demand":"Cực kỳ cao","avgSalary":"15 - 40 triệu VNĐ","growthRate":"10%/năm"}'),
  ('LOGISTICS', '{"R":5,"I":7,"A":2,"S":4,"E":8,"C":9}', '["ISTJ","ESTJ","ENTJ","INTJ"]', '["Tối ưu hóa quy trình vận chuyển","Quản lý kho bãi","Ngoại thương & thủ tục hải quan"]', '["Toán","Tiếng Anh","Địa lý"]', '{"level":"B1","ielts":5.5,"toeic":600,"isRequired":true}', '["Chuyên viên xuất nhập khẩu","Quản lý chuỗi cung ứng","Điều phối vận tải kho bãi","Chuyên viên mua hàng (Purchasing)"]', '["QTKD","TCNH"]', '{"demand":"Rất cao","avgSalary":"13 - 30 triệu VNĐ","growthRate":"16%/năm"}');

INSERT INTO danhmuc_truong (MaTruong, TenTruong, MaTuyenSinh, Mien, TinhThanh, LoaiHinh, TrangWeb, HocPhi, TyLeViecLam) VALUES
  ('BKA', 'Đại học Bách Khoa Hà Nội', 'BKA', 'Bac', 'Hà Nội', 'Công lập', 'https://hust.edu.vn', '28 - 45 triệu VNĐ/năm', 98.2),
  ('QHI', 'Trường Đại học Công nghệ - ĐHQGHN', 'QHI', 'Bac', 'Hà Nội', 'Công lập', 'https://uet.vnu.edu.vn', '35 - 40 triệu VNĐ/năm', 97.5),
  ('KHA', 'Trường Đại học Kinh tế Quốc dân', 'KHA', 'Bac', 'Hà Nội', 'Công lập', 'https://neu.edu.vn', '24 - 35 triệu VNĐ/năm', 97.8),
  ('NTH', 'Trường Đại học Ngoại thương (Cơ sở Hà Nội)', 'NTA', 'Bac', 'Hà Nội', 'Công lập', 'https://ftu.edu.vn', '25 - 45 triệu VNĐ/năm', 98.5),
  ('BVH', 'Học viện Công nghệ Bưu chính Viễn thông', 'BVH', 'Bac', 'Hà Nội', 'Công lập', 'https://ptit.edu.vn', '27 - 35 triệu VNĐ/năm', 95.8),
  ('HAN', 'Trường Đại học Hà Nội', 'HAN', 'Bac', 'Hà Nội', 'Công lập', 'https://hanu.edu.vn', '22 - 32 triệu VNĐ/năm', 94.6),
  ('YHB', 'Trường Đại học Y Hà Nội', 'YHB', 'Bac', 'Hà Nội', 'Công lập', 'https://hmu.edu.vn', '20 - 55 triệu VNĐ/năm', 99),
  ('GHA', 'Trường Đại học Giao thông Vận tải', 'GHA', 'Bac', 'Hà Nội', 'Công lập', 'https://utc.edu.vn', '16 - 24 triệu VNĐ/năm', 92.5),
  ('FPT_HN', 'Trường Đại học FPT Hà Nội', 'FPT', 'Bac', 'Hà Nội', 'Tư thục', 'https://hanoi.fpt.edu.vn', '60 - 80 triệu VNĐ/năm', 96),
  ('PKA', 'Trường Đại học Phenikaa', 'PKA', 'Bac', 'Hà Nội', 'Tư thục', 'https://phenikaa-uni.edu.vn', '30 - 45 triệu VNĐ/năm', 93.8),
  ('DDK', 'Trường Đại học Bách Khoa - ĐH Đà Nẵng', 'DDK', 'Trung', 'Đà Nẵng', 'Công lập', 'https://dut.udn.vn', '24 - 32 triệu VNĐ/năm', 96.5),
  ('DDQ', 'Trường Đại học Kinh tế - ĐH Đà Nẵng', 'DDQ', 'Trung', 'Đà Nẵng', 'Công lập', 'https://due.udn.vn', '22 - 30 triệu VNĐ/năm', 95.8),
  ('DDF', 'Trường Đại học Ngoại ngữ - ĐH Đà Nẵng', 'DDF', 'Trung', 'Đà Nẵng', 'Công lập', 'https://ufl.udn.vn', '18 - 25 triệu VNĐ/năm', 94),
  ('DSK', 'Trường Đại học Sư phạm Kỹ thuật - ĐH Đà Nẵng', 'DSK', 'Trung', 'Đà Nẵng', 'Công lập', 'https://ute.udn.vn', '20 - 26 triệu VNĐ/năm', 94.2),
  ('DDT', 'Trường Đại học Duy Tân', 'DDT', 'Trung', 'Đà Nẵng', 'Tư thục', 'https://duytan.edu.vn', '30 - 55 triệu VNĐ/năm', 95),
  ('FPT_DN', 'Trường Đại học FPT Đà Nẵng', 'FPT', 'Trung', 'Đà Nẵng', 'Tư thục', 'https://dnuni.fpt.edu.vn', '60 - 80 triệu VNĐ/năm', 96.2),
  ('DHK', 'Trường Đại học Khoa học - ĐH Huế', 'DHK', 'Trung', 'Thừa Thiên Huế', 'Công lập', 'https://husc.edu.vn', '16 - 22 triệu VNĐ/năm', 91.5),
  ('DHE', 'Trường Đại học Kinh tế - ĐH Huế', 'DHE', 'Trung', 'Thừa Thiên Huế', 'Công lập', 'https://hce.edu.vn', '18 - 25 triệu VNĐ/năm', 93),
  ('TSN', 'Trường Đại học Nha Trang', 'TSN', 'Trung', 'Khánh Hòa', 'Công lập', 'https://ntu.edu.vn', '16 - 24 triệu VNĐ/năm', 92),
  ('DQN', 'Trường Đại học Quy Nhơn', 'DQN', 'Trung', 'Bình Định', 'Công lập', 'https://qnu.edu.vn', '15 - 22 triệu VNĐ/năm', 90.8),
  ('QSB', 'Trường Đại học Bách Khoa - ĐHQG TP.HCM', 'QSB', 'Nam', 'TP. Hồ Chí Minh', 'Công lập', 'https://hcmut.edu.vn', '30 - 45 triệu VNĐ/năm', 98.6),
  ('QSC', 'Trường Đại học Công nghệ Thông tin - ĐHQG TP.HCM', 'QSC', 'Nam', 'TP. Hồ Chí Minh', 'Công lập', 'https://uit.edu.vn', '35 - 45 triệu VNĐ/năm', 98.4),
  ('QST', 'Trường Đại học Khoa học Tự nhiên - ĐHQG TP.HCM', 'QST', 'Nam', 'TP. Hồ Chí Minh', 'Công lập', 'https://hcmus.edu.vn', '25 - 40 triệu VNĐ/năm', 96),
  ('KSA', 'Đại học Kinh tế TP. Hồ Chí Minh (UEH)', 'KSA', 'Nam', 'TP. Hồ Chí Minh', 'Công lập', 'https://ueh.edu.vn', '32 - 45 triệu VNĐ/năm', 98),
  ('SPK', 'Trường Đại học Sư phạm Kỹ thuật TP.HCM', 'SPK', 'Nam', 'TP. Hồ Chí Minh', 'Công lập', 'https://hcmute.edu.vn', '28 - 38 triệu VNĐ/năm', 96.8),
  ('DTT', 'Trường Đại học Tôn Đức Thắng', 'DTT', 'Nam', 'TP. Hồ Chí Minh', 'Công lập', 'https://tdtu.edu.vn', '28 - 45 triệu VNĐ/năm', 97.2),
  ('NTS', 'Trường Đại học Ngoại thương (Cơ sở 2 TP.HCM)', 'NTS', 'Nam', 'TP. Hồ Chí Minh', 'Công lập', 'https://cs2.ftu.edu.vn', '26 - 45 triệu VNĐ/năm', 98.8),
  ('YDS', 'Đại học Y Dược TP. Hồ Chí Minh', 'YDS', 'Nam', 'TP. Hồ Chí Minh', 'Công lập', 'https://ump.edu.vn', '45 - 80 triệu VNĐ/năm', 99.2),
  ('TCT', 'Trường Đại học Cần Thơ', 'TCT', 'Nam', 'Cần Thơ', 'Công lập', 'https://ctu.edu.vn', '18 - 26 triệu VNĐ/năm', 94.5),
  ('RMIT', 'Trường Đại học RMIT Việt Nam', 'RMIT', 'Nam', 'TP. Hồ Chí Minh', 'Quốc tế', 'https://rmit.edu.vn', '300 - 350 triệu VNĐ/năm', 97.5);

INSERT INTO danhmuc_diemchuan (MaTruong, MaNganh, TenNganhTaiTruong, NamTuyenSinh, PhuongThucXetTuyen, DiemChuan, ThangDiem, NguonXacMinh) VALUES
  ('BKA', 'CNTT', 'Khoa học máy tính (IT1)', 2024, 'Điểm thi tốt nghiệp THPT', 28.29, '30', 'https://ts.hust.edu.vn'),
  ('BKA', 'KTPM', 'Kỹ thuật phần mềm (IT2)', 2024, 'Điểm thi tốt nghiệp THPT', 27.65, '30', 'https://ts.hust.edu.vn'),
  ('BKA', 'LOGISTICS', 'Logistics và Quản lý chuỗi cung ứng', 2024, 'Điểm thi tốt nghiệp THPT', 26.85, '30', 'https://ts.hust.edu.vn'),
  ('QHI', 'CNTT', 'Công nghệ thông tin', 2024, 'Điểm thi tốt nghiệp THPT', 27.8, '30', 'https://uet.vnu.edu.vn'),
  ('QHI', 'KTPM', 'Kỹ thuật phần mềm', 2024, 'Điểm thi tốt nghiệp THPT', 27.25, '30', 'https://uet.vnu.edu.vn'),
  ('KHA', 'QTKD', 'Quản trị kinh doanh', 2024, 'Điểm thi tốt nghiệp THPT', 27.1, '30', 'https://neu.edu.vn'),
  ('KHA', 'MKT', 'Marketing', 2024, 'Điểm thi tốt nghiệp THPT', 27.8, '30', 'https://neu.edu.vn'),
  ('KHA', 'TCNH', 'Tài chính - Ngân hàng', 2024, 'Điểm thi tốt nghiệp THPT', 26.9, '30', 'https://neu.edu.vn'),
  ('KHA', 'KETOAN', 'Kế toán', 2024, 'Điểm thi tốt nghiệp THPT', 26.65, '30', 'https://neu.edu.vn'),
  ('KHA', 'LOGISTICS', 'Logistics và Quản lý chuỗi cung ứng', 2024, 'Điểm thi tốt nghiệp THPT', 28, '30', 'https://neu.edu.vn'),
  ('NTH', 'QTKD', 'Quản trị kinh doanh quốc tế', 2024, 'Điểm thi tốt nghiệp THPT', 28.05, '30', 'https://ftu.edu.vn'),
  ('NTH', 'TCNH', 'Tài chính quốc tế', 2024, 'Điểm thi tốt nghiệp THPT', 27.8, '30', 'https://ftu.edu.vn'),
  ('NTH', 'LOGISTICS', 'Logistics và Chuỗi cung ứng quốc tế', 2024, 'Điểm thi tốt nghiệp THPT', 28.3, '30', 'https://ftu.edu.vn'),
  ('BVH', 'CNTT', 'Công nghệ thông tin', 2024, 'Điểm thi tốt nghiệp THPT', 26.4, '30', 'https://ptit.edu.vn'),
  ('BVH', 'MKT', 'Marketing (Công nghệ số)', 2024, 'Điểm thi tốt nghiệp THPT', 25.8, '30', 'https://ptit.edu.vn'),
  ('BVH', 'TKDH', 'Thiết kế đa phương tiện', 2024, 'Điểm thi tốt nghiệp THPT', 25.5, '30', 'https://ptit.edu.vn'),
  ('HAN', 'NNA', 'Ngôn ngữ Anh', 2024, 'Điểm thi tốt nghiệp THPT (tiếng Anh nhân 2)', 34.8, '40', 'https://hanu.edu.vn'),
  ('YHB', 'YDK', 'Y khoa', 2024, 'Điểm thi tốt nghiệp THPT', 28.25, '30', 'https://hmu.edu.vn'),
  ('DDK', 'CNTT', 'Công nghệ thông tin', 2024, 'Điểm thi tốt nghiệp THPT', 26.15, '30', 'https://dut.udn.vn'),
  ('DDK', 'KTPM', 'Kỹ thuật phần mềm', 2024, 'Điểm thi tốt nghiệp THPT', 25.75, '30', 'https://dut.udn.vn'),
  ('DDQ', 'QTKD', 'Quản trị kinh doanh', 2024, 'Điểm thi tốt nghiệp THPT', 24.5, '30', 'https://due.udn.vn'),
  ('DDQ', 'MKT', 'Marketing', 2024, 'Điểm thi tốt nghiệp THPT', 25.5, '30', 'https://due.udn.vn'),
  ('DDQ', 'LOGISTICS', 'Kinh doanh quốc tế & Logistics', 2024, 'Điểm thi tốt nghiệp THPT', 26, '30', 'https://due.udn.vn'),
  ('DDF', 'NNA', 'Ngôn ngữ Anh', 2024, 'Điểm thi tốt nghiệp THPT', 24.2, '30', 'https://ufl.udn.vn'),
  ('DDT', 'CNTT', 'Công nghệ phần mềm', 2024, 'Điểm thi tốt nghiệp THPT', 21, '30', 'https://duytan.edu.vn'),
  ('DDT', 'TKDH', 'Thiết kế đồ họa', 2024, 'Điểm thi tốt nghiệp THPT', 19.5, '30', 'https://duytan.edu.vn'),
  ('QSB', 'CNTT', 'Khoa học máy tính', 2024, 'Đánh giá năng lực ĐHQG-HCM', 885, '1200', 'https://hcmut.edu.vn'),
  ('QSB', 'LOGISTICS', 'Logistics và Quản lý chuỗi cung ứng', 2024, 'Đánh giá năng lực ĐHQG-HCM', 840, '1200', 'https://hcmut.edu.vn'),
  ('QSC', 'CNTT', 'Công nghệ thông tin', 2024, 'Điểm thi tốt nghiệp THPT', 27.5, '30', 'https://uit.edu.vn'),
  ('QSC', 'KTPM', 'Kỹ thuật phần mềm', 2024, 'Điểm thi tốt nghiệp THPT', 27.65, '30', 'https://uit.edu.vn'),
  ('KSA', 'QTKD', 'Quản trị kinh doanh', 2024, 'Điểm thi tốt nghiệp THPT', 26.8, '30', 'https://ueh.edu.vn'),
  ('KSA', 'MKT', 'Marketing', 2024, 'Điểm thi tốt nghiệp THPT', 27.5, '30', 'https://ueh.edu.vn'),
  ('KSA', 'TCNH', 'Tài chính - Ngân hàng', 2024, 'Điểm thi tốt nghiệp THPT', 26.4, '30', 'https://ueh.edu.vn'),
  ('KSA', 'LOGISTICS', 'Logistics và Quản lý chuỗi cung ứng', 2024, 'Điểm thi tốt nghiệp THPT', 27.9, '30', 'https://ueh.edu.vn'),
  ('SPK', 'CNTT', 'Công nghệ thông tin', 2024, 'Điểm thi tốt nghiệp THPT', 26.75, '30', 'https://hcmute.edu.vn'),
  ('SPK', 'TKDH', 'Thiết kế đồ họa', 2024, 'Điểm thi tốt nghiệp THPT', 25.1, '30', 'https://hcmute.edu.vn'),
  ('YDS', 'YDK', 'Y khoa', 2024, 'Điểm thi tốt nghiệp THPT', 28.15, '30', 'https://ump.edu.vn'),
  ('DTT', 'TKDH', 'Thiết kế đồ họa', 2024, 'Điểm thi tốt nghiệp THPT', 25, '30', 'https://tdtu.edu.vn'),
  ('DTT', 'KTPM', 'Kỹ thuật phần mềm', 2024, 'Điểm thi tốt nghiệp THPT', 25.5, '30', 'https://tdtu.edu.vn'),
  ('TCT', 'CNTT', 'Công nghệ thông tin', 2024, 'Điểm thi tốt nghiệp THPT', 25, '30', 'https://ctu.edu.vn'),
  ('TCT', 'QTKD', 'Quản trị kinh doanh', 2024, 'Điểm thi tốt nghiệp THPT', 24.25, '30', 'https://ctu.edu.vn'),
  ('RMIT', 'CNTT', 'Công nghệ thông tin', 2024, 'Xét tuyển học bạ + IELTS 6.5', 7, '10', 'https://rmit.edu.vn'),
  ('RMIT', 'TKDH', 'Thiết kế ứng dụng sáng tạo', 2024, 'Xét tuyển học bạ + Portfolio', 7, '10', 'https://rmit.edu.vn');
-- SEED DATA END
