# Hệ Thống Server Trắc Nghiệm Hướng Nghiệp AI

> **Backend API Hướng Nghiệp Toàn Diện** dành cho **Học sinh THPT** và **Sinh viên năm nhất**, xây dựng trên nền tảng **Node.js (Express)**, **Sequelize ORM** (hỗ trợ **MySQL & SQLite**). Endpoint được khai báo tập trung trong `src/routes/danhSachDuongDan.js`; xử lý được chia theo nghiệp vụ trong `src/xuLy/`.
> Hệ thống được hiện thực hóa dựa trên tài liệu đặc tả nghiệp vụ và đề xuất cải tiến kỹ thuật hướng nghiệp.

---

## 📌 Mục lục
1. [Giới thiệu & 4 Trụ cột Cốt lõi](#1-giới-thiệu--4-trụ-cột-cốt-lõi)
2. [Cấu trúc Thư mục Dự án](#2-cấu-trúc-thư-mục-dự-án)
3. [Quy trình Nghiệp vụ & 2 Luồng Đánh giá](#3-quy-trình-nghiệp-vụ--2-luồng-đánh-giá)
4. [Thuật toán Chấm điểm & Quy tắc Trọng số](#4-thuật-toán-chấm-điểm--quy-tắc-trọng-số)
5. [Dữ liệu Nền tảng (Seed Data)](#5-dữ-liệu-nền-tảng-seed-data)
6. [Tài liệu API Endpoints Chi tiết](#6-tài-liệu-api-endpoints-chi-tiết)
7. [Hướng dẫn Cài đặt & Khởi chạy](#7-hướng-dẫn-cài-đặt--khởi-chạy)
8. [Kiểm thử Hệ thống](#8-kiểm-thử-hệ-thống)

---

## 1. Giới thiệu & 4 Trụ cột Cốt lõi

Hệ thống được thiết kế theo 4 trụ cột kỹ thuật nhằm đảm bảo tính **khoa học, tất định (deterministic), minh bạch và có thể kiểm chứng**:

1. **Nghiệp vụ đánh giá thích ứng:**
   - Hỗ trợ 2 luồng: **Luồng chính (Khám phá)** và **Luồng B (Kiểm chứng ngành mục tiêu)**.
   - Gồm 4 bài test: Tính cách 4 chiều (24 câu *forced-choice*), Holland RIASEC (18 câu *likert 1-5*), Ngoại ngữ (8 câu), Cơ hội việc làm (5 câu - chỉ SV năm 1).
   - Cơ chế **Trust Check** tự động đề xuất hướng giải quyết khi người dùng chưa tin kết quả.
2. **Thuật toán tất định & Phiên bản hóa:**
   - Backend cung cấp ngân hàng câu hỏi chuẩn; phiên bản thuật toán được lưu cùng từng kết quả (`PhienBanCham`). DeepSeek chỉ cá nhân hóa cách diễn đạt câu hỏi, không thay đổi ID, lựa chọn hay quy tắc chấm; nếu AI không khả dụng hoặc trả dữ liệu không hợp lệ, server dùng câu hỏi gốc.
   - Chuẩn hóa toàn bộ thành phần về thang 0 – 100 và tự động tái phân bổ trọng số khi thiếu dữ liệu (ví dụ: học sinh THPT không có phần việc làm).
3. **Dữ liệu chuẩn hóa:**
   - 10 ngành đào tạo trọng điểm kèm **Hồ sơ năng lực ngành (`MajorProfiles`)** chi tiết.
   - 30 trường đại học đại diện 3 miền Bắc – Trung – Nam; API dùng trường `name` làm tên hiển thị đầy đủ và `code` riêng cho mã tuyển sinh.
   - Bảng điểm chuẩn riêng biệt (`AdmissionScores`) theo năm và phương thức xét tuyển; dữ liệu mẫu được lưu trong `database.sql`.
4. **Bảo mật & Quản lý người dùng:**
   - Xác thực JWT Token (Bearer), mã hóa mật khẩu Bcrypt.
   - Phân quyền Admin / User, quản lý lịch sử và hồ sơ cá nhân.

---

## 2. Cấu trúc Thư mục Dự án

```
Server-AI-DOAN/
│
├── src/
│   ├── config/                     # Cấu hình hệ thống & cơ sở dữ liệu
│   │   └── database.js             # Kết nối Sequelize (MySQL & SQLite fallback)
│   │
│   ├── data/                       # Dữ liệu hạt giống
│   │   └── duLieuMau.js            # Ngân hàng câu hỏi
│   │
│   ├── models/                     # [MODEL - Sequelize CSDL quan hệ]
│   │   ├── danhSachModel.js        # Khai báo model và thiết lập quan hệ
│   │   ├── TaiKhoanNguoiDung.js    # Tài khoản người dùng (bảng taikhoan)
│   │   ├── NguoiDung.js            # Hồ sơ cá nhân (bảng nguoidung)
│   │   ├── PhienDanhGia.js         # Phiên làm bài đánh giá
│   │   ├── PhanDanhGia.js          # Điểm từng phần đánh giá
│   │   ├── CauTraLoiDanhGia.js     # Câu trả lời của người dùng
│   │   ├── KetQuaDanhGia.js        # Kết quả tổng hợp
│   │   ├── KiemTraDoTinCay.js      # Phản hồi độ tin cậy
│   │   ├── CauHoi.js               # Ngân hàng câu hỏi
│   │   ├── Nganh.js                # Danh mục ngành đào tạo
│   │   ├── HoSoNganh.js            # Hồ sơ năng lực ngành
│   │   ├── TruongDaiHoc.js         # Danh mục trường đại học
│   │   ├── DiemChuan.js            # Điểm chuẩn tuyển sinh
│   │
│   ├── services/                   # Dịch vụ dùng chung
│   │   ├── dichVuChamDiem.js       # Thuật toán chấm điểm
│   │   ├── dichVuDanhGia.js        # Quy trình đánh giá
│   │   ├── dichVuAI.js             # Tích hợp AI
│   │   └── dichVuNapDuLieu.js      # Nạp dữ liệu khởi tạo
│   │
│   ├── routes/
│   │   └── danhSachDuongDan.js     # Tất cả endpoint API
│   │
│   ├── xuLy/                       # Hàm xử lý endpoint, chia theo nghiệp vụ
│   │   ├── taiKhoan/
│   │   ├── xacThuc/
│   │   ├── danhGia/
│   │   ├── hoSo/
│   │   ├── cauHoi/
│   │   ├── nganh/
│   │   └── truong/
│   │
│   ├── middlewares/
│   │   └── xacThuc.js              # Xác thực JWT và phân quyền Admin
│   ├── ungDung.js                  # Cấu hình Express
│   └── server.js                   # Khởi động server
│
└── README.md                       # Tài liệu hướng dẫn sử dụng
```

---

## 3. Quy trình Nghiệp vụ & 2 Luồng Đánh giá

### 3.1. Luồng chính (Khám phá - Main Flow)
Dành cho người dùng chưa xác định rõ ngành học:
```
[Bắt đầu] 
   │
   ▼
[Bước 1: Profile] ──────► Khảo sát môn học thế mạnh, học lực GPA, khu vực ưu tiên
   │
   ▼
[Bước 2: Tính cách 4 chiều] ─► 24 câu hỏi forced-choice (E/I, S/N, T/F, J/P)
   │                           ├─ Cực >= 4 câu: chọn cực đó; Hòa 3-3: đánh dấu chưa rõ (X)
   │                           └─ Có >= 1 chiều chưa rõ ──► Tự động mở bài Holland
   ▼
[Bước 3: Sở thích Holland] ──► 18 câu likert 1-5 (3 câu/nhóm R, I, A, S, E, C)
   │
   ▼
[Bước 4: Ngoại ngữ] ────────► 8 câu (Đọc hiểu, giao tiếp, trắc nghiệm, chứng chỉ)
   │
   ▼
[Bước 5: Việc làm] ─────────► 5 câu cơ hội việc làm (chỉ dành cho Sinh viên năm nhất)
   │
   ▼
[Bước 6: Trust Check] ──────► Đánh giá độ tin cậy 1 - 5 sao
   │                           ├─ Điểm 1-2 sao ──► Đề xuất bài test chưa làm / tư vấn
   │                           └─ Điểm >= 3 sao ─► Chấp nhận kết quả
   ▼
[Bước 7: Kết quả tổng hợp] ─► Gợi ý tất cả ngành trong danh mục theo fitScore kèm:
                               ├─ Điểm mạnh & Điểm cần cải thiện
                               ├─ Lộ trình phát triển & Lời khuyên AI
                               └─ Danh sách trường đại học đào tạo + Điểm chuẩn
```

### 3.2. Luồng B (Đã có ngành mong muốn)
Dành cho người dùng đã nhắm sẵn một ngành cụ thể:
1. Chọn ngành mục tiêu (`targetMajorId`), mức chắc chắn (thang 1 - 10) và lý do.
2. Làm bài rút gọn: Tính cách 24 câu, Holland 18 câu, Ngoại ngữ.
3. Chấm điểm phù hợp $S \in [0, 100]$ và phân loại 4 mức hành động:

| Điểm số ($S$) | Mức đánh giá | Hành động đề xuất |
| :---: | :---: | :--- |
| **75 – 100** | **Rất phù hợp** | Xác nhận ngành, gợi ý trường đào tạo tiêu biểu và lộ trình phát triển. |
| **55 – 74** | **Khá phù hợp** | Xác nhận ngành, chỉ rõ các điểm cần cải thiện (kỹ năng, ngoại ngữ). |
| **40 – 54** | **Phù hợp một phần** | Hiển thị đánh giá chi tiết và các ngành liên quan có trong danh mục. |
| **Dưới 40** | **Chưa phù hợp** | Có thể tham khảo các ngành khác trong danh sách; đây không phải kết luận bắt buộc. |

---

## 4. Thuật toán Chấm điểm & Quy tắc Trọng số

### 4.1. Công thức tổng quát
$$S = \sum_{i=1}^n W_i \times P_i$$
Trong đó:
- $S$: Điểm phù hợp ngành tổng thể ($0 \le S \le 100$).
- $W_i$: Trọng số thành phần thứ $i$ ($\sum W_i = 1$).
- $P_i$: Điểm chuẩn hóa của thành phần thứ $i$ ($0 \le P_i \le 100$).

### 4.2. Bảng phân bổ trọng số
| Thành phần đánh giá | Luồng chính (Đủ dữ liệu) | Luồng chính (Học sinh THPT) | Luồng B (Đủ dữ liệu) | Luồng B (Học sinh THPT) |
| :--- | :---: | :---: | :---: | :---: |
| **Holland RIASEC** | **40%** | **44.44%** | **40%** | **44.44%** |
| **Tính cách 4 chiều** | **30%** | **33.33%** | **20%** | **22.22%** |
| **Năng lực & Môn học** | **10%** | **11.11%** | **15%** | **16.67%** |
| **Ngoại ngữ** | **10%** | **11.11%** | **15%** | **16.67%** |
| **Cơ hội việc làm** | **10%** | *Không áp dụng* | **10%** | *Không áp dụng* |

> 💡 **Quy tắc tái phân bổ:** Khi đối tượng là học sinh THPT (không có bài test Cơ hội việc làm), 10% trọng số của thành phần này được tự động chia đều theo tỷ lệ phần trăm cho 4 thành phần còn lại, bảo đảm tổng trọng số luôn bằng 100%.

### 4.3. Chấm điểm và quy đổi Holland RIASEC

Bài Holland trong hệ thống gồm 18 câu hỏi dạng Likert 1–5, chia đều 3 câu cho mỗi nhóm sở thích: **R** (Realistic – thực tế), **I** (Investigative – nghiên cứu), **A** (Artistic – nghệ thuật), **S** (Social – xã hội), **E** (Enterprising – quản lý/kinh doanh), **C** (Conventional – nghiệp vụ/quy củ). Mỗi câu được gán trước vào một nhóm và có trọng số 1; lựa chọn của người làm bài đóng góp trực tiếp vào nhóm đó.

Với nhóm \(d \in \{R,I,A,S,E,C\}\), điểm thô và điểm quy đổi được tính như sau:

$$
Raw_d = \sum_{j=1}^{3} x_{d,j}, \qquad
Score_d = round\left(\frac{Raw_d}{3 \times 5} \times 100\right)
$$

Trong đó \(x_{d,j}\) là câu trả lời từ 1 đến 5. Ví dụ, nếu ba câu nhóm R có điểm 4, 3, 5 thì \(Raw_R=12\), \(Score_R=80\). Điểm chuẩn hóa của từng nhóm được lưu trong khoảng 0–100 theo công thức của chương trình; với đủ ba câu hợp lệ, điểm thực tế nằm từ 20 đến 100 vì lựa chọn thấp nhất là 1, không phải 0.

Hệ thống sắp xếp sáu nhóm theo điểm giảm dần. Ba nhóm đứng đầu tạo thành mã Holland ba chữ cái (ví dụ `RIA`); cả sáu điểm vẫn được trả về để thể hiện hồ sơ sở thích đa chiều. Mã ba chữ cái chỉ là tóm tắt các xu hướng nổi trội, không phải nhãn loại trừ các nhóm còn lại. Nếu điểm bằng nhau, mã phụ thuộc vào thứ tự nhóm ban đầu trong chương trình (`R, I, A, S, E, C`); hiện chưa có quy tắc xử lý hòa riêng. Điểm thành phần Holland của một phiên là trung bình sáu điểm đã chuẩn hóa:

$$
Average_{RIASEC} = round\left(\frac{Score_R+Score_I+Score_A+Score_S+Score_E+Score_C}{6}\right)
$$

Điểm trung bình này dùng để mô tả phần đánh giá; khi so độ phù hợp với từng ngành, thuật toán tiếp tục so sánh toàn bộ vector sáu chiều với hồ sơ Holland của ngành. Hồ sơ ngành hiện lưu từng chiều theo thang 0–10, được nhân 10 để đưa về thang 0–100. Điểm tương thích Holland được tính bằng khoảng cách tuyệt đối trung bình:

$$
HollandFit = clamp_{[0,100]}\left(round\left(100 - 0.8 \times
\frac{\sum_{d}|Score_d - 10 \times MajorProfile_d|}{6}\right)\right)
$$

Ví dụ, hồ sơ ngành sau quy đổi là `[60,100,40,30,50,70]`, còn người làm bài đạt `[80,80,40,50,60,40]`. Tổng độ lệch tuyệt đối là 100, độ lệch trung bình là 16.67, do đó điểm tương thích Holland là khoảng 87/100. Đây là điểm tương đồng theo quy tắc của ứng dụng, không phải xác suất thành công hay kết luận phù hợp tuyệt đối.

### 4.4. Chấm phần tính cách hiện tại và phân biệt với Big Five

**Phần tính cách đang triển khai không phải Big Five.** Ngân hàng hiện có 24 câu lựa chọn bắt buộc (forced-choice), chia thành 6 câu cho mỗi cặp xu hướng: E/I, S/N, T/F và J/P. Mỗi đáp án đóng góp một phiếu cho một cực. Với từng cặp, hệ thống chọn cực có ít nhất 4 phiếu; nếu không cực nào đạt 4 thì đánh dấu `X` (chưa rõ). Vì vậy, khi bài đủ 6 câu, trường hợp hòa 3–3 được ghi nhận là `X`; nếu thiếu câu trả lời, các trường hợp chưa đủ 4 phiếu cũng có thể thành `X`, không chỉ riêng hòa 3–3.

Bốn ký tự được ghép thành mã xu hướng, chẳng hạn `ISTJ` hoặc `EXTP`. Độ rõ của kết quả được tính riêng, không phải điểm tốt/xấu hay mức độ phù hợp:

$$
Clarity = round\left(
\frac{|E-I|+|S-N|+|T-F|+|J-P|}{24}\times100
\right)
$$

Mỗi hiệu số có tối đa 6 điểm nên tổng tối đa là 24. Khi có ít nhất một chiều chưa rõ, kết quả bật cờ đề xuất/điều hướng sang phần Holland để bổ sung góc nhìn sở thích nghề nghiệp. Trong so khớp hồ sơ ngành, mã bốn chiều được so với danh sách `personalityFit`: khớp chính xác được 95 điểm; nếu không, điểm dựa trên số ký tự trùng tốt nhất (3 chiều: 80, 2 chiều: 65, còn lại: 50). Ký tự `X` không được tính là ký tự trùng. Đây là quy tắc heuristic của hệ thống.

**Big Five (OCEAN) là mô hình năm đặc điểm khác**, gồm Openness (cởi mở với trải nghiệm), Conscientiousness (tận tâm), Extraversion (hướng ngoại), Agreeableness (dễ chịu/hợp tác) và Neuroticism (nhạy cảm cảm xúc). Mã nguồn hiện chưa có bộ câu hỏi, hàm chấm điểm, điểm OCEAN hay hồ sơ ngành Big Five; trường `personalityScores` hiện lưu kết quả của bài bốn chiều nói trên. Do đó báo cáo không xem kết quả hiện tại là điểm Big Five.

Nếu mở rộng sang Big Five, có thể áp dụng quy trình sau sau khi xây dựng/thẩm định bộ câu hỏi riêng: mỗi phát biểu dùng thang Likert thống nhất; câu đảo chiều được quy đổi theo \(x'=(L+1)-x\) (với thang 1–5 là \(6-x\)); mỗi câu được ánh xạ tới đúng một đặc điểm; tính trung bình các câu hợp lệ trong từng đặc điểm. Có thể chuẩn hóa trung bình \(M_t\) về thang 0–100 theo:

$$
BigFive_t = round\left(\frac{M_t-1}{5-1}\times100\right)
$$

Trong đó \(t\) là một trong năm đặc điểm. Phải quy định trước cách xử lý câu bỏ trống, câu đảo chiều và số câu tối thiểu cho từng đặc điểm. Điểm nên được diễn giải như các phổ liên tục, không tự gán ngưỡng “cao/thấp” nếu chưa có chuẩn tham chiếu phù hợp. Công thức trên là **đề xuất cho phiên bản mở rộng**, chưa được triển khai và không thay thế việc chọn/thẩm định công cụ đo lường phù hợp.

### 4.5. Tính điểm phù hợp tổng hợp và vai trò AI

Với mỗi ngành, điểm cuối là tổng có trọng số của Holland Fit, Personality Fit, điểm hồ sơ/năng lực, ngoại ngữ và cơ hội việc làm. Trọng số theo luồng và đối tượng được trình bày ở mục 4.2; nếu thành phần việc làm không áp dụng cho học sinh THPT, trọng số các thành phần còn lại được chuẩn hóa lại để tổng bằng 1. Kết quả được làm tròn về số nguyên và phân thành các mức phù hợp để hỗ trợ tham khảo.

Các phép đếm, chuẩn hóa và so khớp được thực hiện bởi `ScoringService` trên server, không do mô hình AI quyết định. AI chỉ có thể cá nhân hóa cách diễn đạt câu hỏi; mã câu hỏi, lựa chọn và quy tắc tính điểm vẫn lấy từ ngân hàng câu hỏi chuẩn. Cùng câu trả lời, dữ liệu hồ sơ ngành và phiên bản thuật toán sẽ cho cùng kết quả. Kết quả là công cụ hỗ trợ tự khám phá, không phải chẩn đoán tâm lý, kết luận tuyển dụng hay quyết định thay người dùng.

> **Giới hạn chuyên môn:** Các công thức mô tả chính xác logic hiện tại của phần mềm. Điều đó không tự chứng minh bộ câu hỏi đã đạt độ tin cậy/giá trị đo lường tâm lý. Muốn khẳng định mức độ “khoa học” của thang đo, cần dùng bộ câu hỏi có cơ sở phù hợp, thử nghiệm với nhóm người dùng đại diện và đánh giá độ tin cậy, giá trị đo lường; mọi ngưỡng diễn giải cần có căn cứ và được công bố rõ.

---

## 5. Dữ liệu Nền tảng (Seed Data)

Hệ thống tự động nạp dữ liệu câu hỏi và cấu hình chấm điểm khi khởi động:
- **60 câu hỏi chuẩn hóa:**
  - 24 câu Tính cách 4 chiều (E/I: 6, S/N: 6, T/F: 6, J/P: 6 - forced choice, không sao chép MBTI bản quyền).
  - 18 câu Holland (3 câu/nhóm R, I, A, S, E, C - Likert 1-5).
  - 8 câu Ngoại ngữ (Đọc, nói, trắc nghiệm ngữ pháp, chứng chỉ CEFR).
  - 5 câu Cơ hội việc làm (dành riêng SV năm 1).
  - 5 câu Profile (học lực GPA, môn học thế mạnh, tài chính, khu vực).
- **Danh mục trường, ngành, hồ sơ ngành và điểm chuẩn:** được lưu trong [`database.sql`](./database.sql). Import file này bằng phpMyAdmin trên XAMPP (hoặc chọn database `huong_nghiep_db` trước khi import).
- **10 ngành nghề trọng điểm & MajorProfiles:**
  - CNTT, Kỹ thuật phần mềm, Quản trị kinh doanh, Marketing, Tài chính - Ngân hàng, Kế toán - Kiểm toán, Ngôn ngữ Anh, Thiết kế đồ họa, Y đa khoa, Logistics & Quản lý chuỗi cung ứng.
- **30 trường đại học tiêu biểu (Đủ 3 miền Bắc - Trung - Nam):**
  - Miền Bắc (10 trường): Bách Khoa HN, ĐH Công nghệ ĐHQGHN, Kinh tế Quốc dân, Ngoại thương HN, Học viện Bưu chính Viễn thông, ĐH Hà Nội, ĐH Y Hà Nội, ĐH Giao thông Vận tải, FPT HN, Phenikaa.
  - Miền Trung (10 trường): Bách Khoa Đà Nẵng, Kinh tế Đà Nẵng, Ngoại ngữ Đà Nẵng, Sư phạm Kỹ thuật Đà Nẵng, ĐH Duy Tân, FPT Đà Nẵng, ĐH Khoa học Huế, ĐH Kinh tế Huế, ĐH Nha Trang, ĐH Quy Nhơn.
  - Miền Nam (10 trường): Bách Khoa TP.HCM, ĐH Công nghệ Thông tin TP.HCM, ĐH Khoa học Tự nhiên TP.HCM, ĐH Kinh tế TP.HCM (UEH), ĐH Sư phạm Kỹ thuật TP.HCM, ĐH Tôn Đức Thắng, Ngoại thương CS2, ĐH Y Dược TP.HCM, ĐH Cần Thơ, RMIT Việt Nam.
- **Bảng điểm chuẩn tuyển sinh (`AdmissionScores`):** Dữ liệu mẫu theo năm tuyển sinh và phương thức xét tuyển được lưu cùng schema trong `database.sql`.

---

## 6. Tài liệu API Endpoints Chi tiết

### 6.1. Nhóm Đánh giá Hướng nghiệp (`/api/assessment`)

#### • Khởi tạo bài test mới
- **Method:** `POST`
- **URL:** `/api/assessment/start`
- **Body:**
  ```json
  {
    "flow": "main",
    "audience": "student",
    "targetMajorId": null,
    "certaintyLevel": null,
    "targetReason": null
  }
  ```
- **Response:**
  ```json
  {
    "success": true,
    "assessment": {
      "id": "asm_1793692647583_257u50",
      "flow": "main",
      "audience": "student",
      "currentSection": "profile",
      "targetMajorId": null
    }
  }
  ```

#### • Lấy câu hỏi theo section
- **Method:** `GET`
- **URL:** `/api/assessment/:id/section/:sectionType`
- **Params:** `sectionType` $\in$ `['profile', 'personality', 'holland', 'language', 'career_opportunity']`
- Server lấy hồ sơ người dùng và ngành mục tiêu để cá nhân hóa câu hỏi theo từng section. Nội dung câu hỏi kiểm tra đáp án ngoại ngữ được giữ nguyên; các ID, lựa chọn và dữ liệu chấm điểm luôn lấy từ ngân hàng chuẩn.

#### • Nộp câu trả lời một section & Chuyển bài
- **Method:** `POST`
- **URL:** `/api/assessment/:id/submit-section`
- **Body:**
  ```json
  {
    "sectionType": "personality",
    "answers": [
      { "questionId": "P_EI_01", "userAnswer": "I" },
      { "questionId": "P_SN_01", "userAnswer": "N" }
    ]
  }
  ```
- **Response:**
  ```json
  {
    "success": true,
    "assessmentId": "asm_1793692647583_257u50",
    "submittedSection": "personality",
    "sectionScore": 75,
    "nextSection": "holland",
    "isCompleted": false
  }
  ```

#### • Ghi nhận Trust Check
- **Method:** `POST`
- **URL:** `/api/assessment/:id/trust-check`
- **Body:**
  ```json
  {
    "trustScore": 5,
    "isTrusted": true,
    "disagreeReasons": [],
    "feedbackText": "Kết quả rất sát với định hướng của em!"
  }
  ```

#### • Lấy kết quả toàn diện bài test
- **Method:** `GET`
- **URL:** `/api/assessment/:id/result`
- **Response:** Trả về điểm phù hợp, MBTI type, sáu điểm Holland, thông tin chi tiết từng phần đánh giá, điểm mạnh/điểm cần tìm hiểu thêm, cùng danh sách tất cả ngành trong danh mục được xếp theo độ phù hợp và trường đào tạo kèm điểm chuẩn. Số ngành gợi ý phụ thuộc vào dữ liệu ngành có trong database.

#### • So sánh hai bài test
- **Method:** `GET`
- **URL:** `/api/assessment/:id/compare/:otherId`
- Chỉ so sánh hai bài đã hoàn thành của cùng một người dùng; API tự sắp xếp theo thời gian tạo bài.
- Chênh lệch dưới 5 điểm được xem là ổn định. Các trường `direction` (`increase`, `decrease`, `stable`) và `color` (`green`, `red`, `gray`) dùng để hiển thị xu hướng điểm.
- Response gồm mức độ phù hợp, ngoại ngữ, học tập, cơ hội nghề nghiệp, sáu điểm và mã Holland, các chiều MBTI, cùng danh sách ngành mới/mất/giữ lại. Nếu hai bài cách nhau dưới 3 ngày, response có `shortIntervalNote`.
- Các nhận xét chỉ mang tính tham khảo; ngành xuất hiện ở cả hai lần được ưu tiên cân nhắc, ngành mới hoặc không còn chỉ là gợi ý cần tìm hiểu thêm.

#### • Lấy lịch sử làm bài
- **Method:** `GET`
- **URL:** `/api/assessment/history/:userId`

---

### 6.2. Nhóm Ngân hàng Câu hỏi (`/api/questions`)
| Method | URL | Quyền | Mô tả |
| :--- | :--- | :---: | :--- |
| `GET` | `/api/questions` | Public | Lấy danh sách câu hỏi (hỗ trợ lọc `section`, `audience`, `type`) |
| `GET` | `/api/questions/:id` | Public | Xem chi tiết một câu hỏi |
| `POST` | `/api/questions/generate-english` | Admin | Dùng AI tạo và lưu 1-10 câu hỏi trắc nghiệm tiếng Anh |
| `POST` | `/api/questions` | Admin | Thêm câu hỏi mới vào ngân hàng |
| `PUT` | `/api/questions/:id` | Admin | Cập nhật câu hỏi |
| `DELETE` | `/api/questions/:id` | Admin | Xóa câu hỏi |

Request body tùy chọn:
```json
{
  "count": 5,
  "topic": "mixed",
  "difficulty": "intermediate"
}
```
`topic` nhận `grammar`, `vocabulary`, `reading` hoặc `mixed`; `difficulty` nhận `easy`, `intermediate` hoặc `advanced`. Câu hỏi được lưu vào ngân hàng phần `language`, xuất hiện trong bài đánh giá tiếp theo và được chấm đáp án ở phía máy chủ. Cần cấu hình `DEEPSEEK_API_KEY`.

---

### 6.3. Nhóm Ngành học & Hồ sơ Năng lực (`/api/majors`)
| Method | URL | Mô tả |
| :--- | :--- | :--- |
| `GET` | `/api/majors` | Danh sách 10 ngành nghề kèm hồ sơ năng lực (`hollandProfile`, `personalityFit`, `skillsRequired`, `jobOutlook`...) |
| `GET` | `/api/majors/:id` | Chi tiết ngành nghề và danh sách trường ĐH đào tạo kèm điểm chuẩn tuyển sinh |

---

### 6.4. Nhóm Trường Đại học & Điểm chuẩn (`/api/schools`)
| Method | URL | Mô tả |
| :--- | :--- | :--- |
| `GET` | `/api/schools` | Danh sách 30 trường ĐH (hỗ trợ lọc `region`: 'Bac', 'Trung', 'Nam', tìm kiếm theo tên hoặc mã) |
| `GET` | `/api/schools/:id` | Chi tiết trường đại học và danh sách điểm chuẩn các ngành qua các năm |
| `GET` | `/api/schools/admission-scores` | Tra cứu điểm chuẩn tuyển sinh theo ngành, trường, năm (2024, 2025) |

---

### 6.5. Nhóm Xác thực & Quản lý Tài khoản (`/api/auth` & `/api/accounts`)
| Method | URL | Quyền | Mô tả |
| :--- | :--- | :---: | :--- |
| `POST` | `/api/auth/register` | Public | Đăng ký tài khoản mới (`email`, `password`, `fullName`) |
| `POST` | `/api/auth/login` | Public | Đăng nhập hệ thống, nhận JWT Token |
| `GET` | `/api/auth/me` | Bearer Token | Lấy thông tin tài khoản đang đăng nhập |
| `POST` | `/api/auth/change-password` | Bearer Token | Đổi mật khẩu |
| `GET` | `/api/accounts` | Admin | Danh sách tài khoản người dùng (phân trang, tìm kiếm) |
| `GET` | `/api/profile/:userId` | Public / Token | Xem hồ sơ cá nhân |
| `PUT` | `/api/profile/:userId` | Token | Cập nhật hồ sơ cá nhân |

---

### 6.6. Tư vấn AI, dữ liệu nghề nghiệp & báo cáo quản trị
| Method | URL | Quyền | Mô tả |
| :--- | :--- | :---: | :--- |
| `POST` | `/api/ai/ask` | Bearer Token | Hỏi đáp hướng nghiệp; gửi `{ "question": "..." }`, AI dùng tối đa 3 ngành gợi ý gần nhất nếu có |
| `GET` | `/api/careers?search=&category=&page=&limit=` | Public | Tìm nghề theo tên, ngành, kỹ năng, yêu cầu môn học hoặc thông tin triển vọng |
| `POST` | `/api/majors` | Admin | Tạo ngành đào tạo (`id`, `name`, `category`, tùy chọn `description`) |
| `PUT` | `/api/majors/:id` | Admin | Cập nhật tên, nhóm ngành hoặc mô tả |
| `PUT` | `/api/majors/:id/profile` | Admin | Cập nhật hồ sơ Holland/MBTI, kỹ năng, nghề nghiệp, yêu cầu và triển vọng việc làm |
| `GET` | `/api/admin/reports/usage` | Admin | Báo cáo 30 ngày: người dùng, bài đánh giá, lượt tra cứu theo ngày/loại và từ khóa phổ biến |

Từ khóa tra cứu ngành, trường và nghề được lưu không kèm mã người dùng để tổng hợp xu hướng. Q&A yêu cầu cấu hình `DEEPSEEK_API_KEY`; API trả lỗi 503 nếu AI chưa được cấu hình.

Kết quả bài đánh giá cung cấp thêm `personalProfile.hollandInterpretation` để giải nghĩa sáu nhóm RIASEC (Realistic, Investigative, Artistic, Social, Enterprising, Conventional), và `personalProfile.personalityInterpretation` để giải nghĩa bốn chiều E/I, S/N, T/F, J/P. Đây là xu hướng tham khảo, không phải chẩn đoán tâm lý hoặc giới hạn lựa chọn ngành.

---

## 7. Hướng dẫn Cài đặt & Khởi chạy

### 7.1. Yêu cầu môi trường
- **Node.js** >= 18.0.0
- **npm** >= 9.0.0

### 7.2. Cài đặt các thư viện phụ thuộc
```bash
npm install
```

### 7.3. Cấu hình biến môi trường (`.env`)
File `.env` mặc định sử dụng SQLite để có thể chạy ngay lập tức mà không cần cài đặt thêm:
```env
PORT=5000
DB_DIALECT=sqlite

# Khi kết nối sang MySQL (XAMPP / WAMP / Docker), đổi sang DB_DIALECT=mysql:
# DB_DIALECT=mysql
DB_HOST=127.0.0.1
DB_PORT=3306
DB_USER=root
DB_PASS=
DB_NAME=huong_nghiep_db

JWT_SECRET=huong_nghiep_jwt_secret_key_2024

# Nhà cung cấp AI duy nhất
AI_PROVIDER=deepseek
DEEPSEEK_API_KEY=
DEEPSEEK_MODEL=deepseek-chat
```

Khi dùng XAMPP, bật MySQL, import `database.sql` bằng phpMyAdmin, sau đó đặt `DB_DIALECT=mysql` trong `.env` (các biến `DB_HOST`, `DB_PORT`, `DB_USER`, `DB_PASS`, `DB_NAME` ở trên phù hợp cấu hình XAMPP mặc định). File SQL tạo cấu trúc cho toàn bộ các model; khi server khởi động, Sequelize đồng bộ cấu trúc và seed câu hỏi, cấu hình chấm điểm cùng tài khoản quản trị mặc định.

Đặt `AI_PROVIDER=deepseek`, cấu hình `DEEPSEEK_API_KEY` và tùy chọn model qua `DEEPSEEK_MODEL` (mặc định `deepseek-chat`). Câu hỏi kiểm tra đáp án ngoại ngữ được giữ nguyên; nếu DeepSeek lỗi hoặc trả cấu trúc không hợp lệ, server dùng ngân hàng câu hỏi chuẩn. Khi tạo lời khuyên, server thử lại một lần với lỗi tạm thời như HTTP 429/5xx hoặc lỗi kết nối trước khi dùng nhận xét dự phòng. Không commit API key vào Git.

### 7.4. Khởi chạy Server
- **Chế độ phát triển (Tự động tải lại khi sửa code):**
  ```bash
  npm run dev
  ```
- **Chế độ chính thức (Production):**
  ```bash
  npm start
  ```

Server ghi log mỗi request HTTP trong terminal với method, đường dẫn (không gồm query string), mã trạng thái và thời gian xử lý. Request lỗi từ 400 trở lên được ghi bằng `console.warn`.

> 🔑 **Tài khoản Quản trị viên mặc định:**
> - **Email:** `phongdien1905@gmail.com`
> - **Mật khẩu:** `123456`
> - **Vai trò:** `admin`

---

## 8. Kiểm thử Hệ thống

Repository hiện không có script kiểm thử tự động. Danh sách endpoint và quyền truy cập được mô tả tại mục 6; có thể kiểm tra bằng Postman sau khi khởi chạy server.
