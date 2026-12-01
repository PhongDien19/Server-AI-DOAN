const bcrypt = require('bcrypt');
const {
  TaiKhoan,
  NguoiDung,
  CauHoi
} = require('../models/danhSachModel');
const { SEED_QUESTIONS } = require('../data/duLieuMau');

// Các hàm tạo dữ liệu mẫu ban đầu nếu cơ sở dữ liệu chưa có dữ liệu.
const SeedService = {
  /**
   * Khởi tạo tài khoản quản trị viên và người dùng mặc định
   */
  async seedDefaultAdmin() {
    try {
      const defaultEmail = 'phongdien1905@gmail.com';
      const existing = await TaiKhoan.findOne({ where: { email: defaultEmail } });

      if (!existing) {
        const passwordHash = await bcrypt.hash('123456', 10);
        const admin = await TaiKhoan.create({
          email: defaultEmail,
          passwordHash,
          fullName: 'Phong Điền (Admin)',
          role: 'admin',
          isActive: true,
          tokenCount: 100,
          tokenTest: 100,
          createdAt: new Date()
        });

        await NguoiDung.create({
          userId: admin.id,
          fullName: 'Phong Điền (Admin)',
          educationLevel: 'Đại học',
          interests: 'Quản trị hệ thống, Hướng nghiệp AI'
        });

        console.log(`✓ [Seed] Khởi tạo tài khoản Admin mặc định: ${defaultEmail} / 123456`);
      }
    } catch (e) {
      console.warn('[Seed] Lỗi tạo tài khoản admin:', e.message);
    }
  },

  /**
   * Khởi tạo Ngân hàng câu hỏi chuẩn hóa
   */
  async seedQuestions() {
    try {
      const count = await CauHoi.count();
      if (count === 0) {
        console.log(`[Seed] Đang nạp ${SEED_QUESTIONS.length} câu hỏi chuẩn hóa vào CSDL...`);
        for (const q of SEED_QUESTIONS) {
          await CauHoi.create(q);
        }
        console.log(`✓ [Seed] Đã nạp thành công ${SEED_QUESTIONS.length} câu hỏi (Personality 24 câu, Holland 18 câu, Language, Career, Profile)!`);
      }
    } catch (e) {
      console.warn('[Seed] Lỗi nạp câu hỏi:', e.message);
    }
  },

  /**
   * Chạy toàn bộ quá trình Seed dữ liệu khởi tạo
   */
  async runAll() {
    await SeedService.seedDefaultAdmin();
    await SeedService.seedQuestions();
  }
};

module.exports = SeedService;
