const { Op } = require('sequelize');
const {
  TaiKhoan,
  PhienDanhGia,
  TruyVan
} = require('../../models/danhSachModel');
const sequelize = require('../../config/database');

/** Tong hop nguoi dung, bai danh gia va xu huong tra cuu 30 ngay gan nhat. */
const layBaoCaoSuDung = async (req, res) => {
  try {
    const since = new Date();
    since.setDate(since.getDate() - 30);
    const [
      totalUsers,
      activeUsers,
      totalAssessments,
      completedAssessments,
      searchTotal,
      daily,
      byCategory,
      topKeywords
    ] = await Promise.all([
      TaiKhoan.count(),
      TaiKhoan.count({ where: { isActive: true } }),
      PhienDanhGia.count({ where: { createdAt: { [Op.gte]: since } } }),
      PhienDanhGia.count({
        where: { createdAt: { [Op.gte]: since }, status: 'completed' }
      }),
      TruyVan.count({ where: { searchedAt: { [Op.gte]: since } } }),
      TruyVan.findAll({
        where: { searchedAt: { [Op.gte]: since } },
        attributes: [
          [sequelize.fn('DATE', sequelize.col('TruyVan.ThoiGianTraCuu')), 'date'],
          [sequelize.fn('COUNT', sequelize.col('TruyVan.MaTruyVan')), 'count']
        ],
        group: [sequelize.fn('DATE', sequelize.col('TruyVan.ThoiGianTraCuu'))],
        order: [[sequelize.fn('DATE', sequelize.col('TruyVan.ThoiGianTraCuu')), 'ASC']],
        raw: true
      }),
      TruyVan.findAll({
        where: { searchedAt: { [Op.gte]: since } },
        attributes: [
          'category',
          [sequelize.fn('COUNT', sequelize.col('TruyVan.MaTruyVan')), 'count']
        ],
        group: [sequelize.col('TruyVan.LoaiTraCuu')],
        raw: true
      }),
      TruyVan.findAll({
        where: { searchedAt: { [Op.gte]: since } },
        attributes: [
          'keyword',
          [sequelize.fn('COUNT', sequelize.col('TruyVan.MaTruyVan')), 'count']
        ],
        group: [sequelize.col('TruyVan.TuKhoa')],
        order: [[sequelize.fn('COUNT', sequelize.col('TruyVan.MaTruyVan')), 'DESC']],
        limit: 10,
        raw: true
      })
    ]);

    return res.status(200).json({
      success: true,
      periodDays: 30,
      users: { total: totalUsers, active: activeUsers },
      assessments: {
        total: totalAssessments,
        completed: completedAssessments,
        completionRate: totalAssessments
          ? Math.round((completedAssessments / totalAssessments) * 100)
          : 0
      },
      searches: {
        total: searchTotal,
        daily,
        byCategory,
        topKeywords
      }
    });
  } catch (error) {
    console.error('Lỗi getUsageReport:', error);
    return res.status(500).json({
      success: false,
      message: 'Lỗi khi tạo báo cáo hoạt động: ' + error.message
    });
  }
};

module.exports = layBaoCaoSuDung;
