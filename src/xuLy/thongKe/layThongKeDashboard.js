const { TaiKhoan, CauTraLoiDanhGia } = require('../../models/danhSachModel');

module.exports = async (req, res) => {
  try {
    const totalUsers = await TaiKhoan.count();
    const activeUsers = await TaiKhoan.count({ where: { isActive: true } });
    
    let completedSurveys = 0;
    try {
      completedSurveys = await CauTraLoiDanhGia.count({ distinct: true, col: 'assessmentId' });
    } catch (e) {
      completedSurveys = 0;
    }

    const recentUsers = await TaiKhoan.findAll({
      limit: 5,
      order: [['createdAt', 'DESC']],
    });

    const recentActivities = recentUsers.map((u) => ({
      user: u.fullName || u.email,
      action: 'đã đăng ký tài khoản vào hệ thống',
      time: u.createdAt ? new Date(u.createdAt).toLocaleString('vi-VN') : 'Vừa xong',
    }));

    return res.json({
      success: true,
      stats: [
        { title: 'Tổng người dùng', value: totalUsers, change: '+100%' },
        { title: 'Tài khoản hoạt động', value: activeUsers, change: '+100%' },
        { title: 'Prompts', value: 4, change: '0%' },
        { title: 'Khảo sát hoàn thành', value: completedSurveys, change: '+100%' },
        { title: 'Độ phù hợp TB', value: '92%', change: '+2%' },
      ],
      surveyData: [
        { name: 'Tuần 1', completed: Math.max(1, Math.floor(completedSurveys * 0.2)), aborted: 1 },
        { name: 'Tuần 2', completed: Math.max(2, Math.floor(completedSurveys * 0.3)), aborted: 0 },
        { name: 'Tuần 3', completed: Math.max(1, Math.floor(completedSurveys * 0.2)), aborted: 1 },
        { name: 'Tuần 4', completed: Math.max(3, Math.floor(completedSurveys * 0.3)), aborted: 0 },
      ],
      careerTrendData: [
        { career: 'Công nghệ thông tin', count: Math.max(5, totalUsers * 2) },
        { career: 'Kinh tế & Quản trị', count: Math.max(3, totalUsers) },
        { career: 'Ngôn ngữ & Truyền thông', count: Math.max(2, totalUsers) },
      ],
      personalityData: [
        { name: 'Investigative (Nghiên cứu)', value: 35 },
        { name: 'Social (Xã hội)', value: 25 },
        { name: 'Enterprising (Quản lý)', value: 22 },
        { name: 'Artistic (Nghệ thuật)', value: 18 },
      ],
      recentActivities,
    });
  } catch (error) {
    console.error('Lỗi thống kê dashboard:', error);
    return res.status(500).json({ success: false, message: 'Lỗi lấy dữ liệu thống kê' });
  }
};