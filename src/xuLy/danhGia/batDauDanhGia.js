const AssessmentService = require('../../services/dichVuDanhGia');

/** Tao phien danh gia moi. */
const batDauDanhGia = async (req, res) => {
  try {
    const userId = req.user ? req.user.id : (req.body.userId || null);
    const {
      flow,
      audience,
      targetMajorId,
      certaintyLevel,
      targetReason,
      preferredRegion
    } = req.body;

    if (
      preferredRegion != null &&
      !['Bac', 'Trung', 'Nam'].includes(preferredRegion)
    ) {
      return res.status(400).json({
        success: false,
        message: 'Khu vực mong muốn phải là Bắc, Trung hoặc Nam.'
      });
    }

    const result = await AssessmentService.startAssessment({
      userId,
      flow: flow || 'main',
      audience: audience || 'student',
      targetMajorId,
      certaintyLevel,
      targetReason,
      preferredRegion
    });

    return res.status(201).json(result);
  } catch (error) {
    console.error('Lỗi startAssessment:', error);
    return res.status(500).json({
      success: false,
      message: 'Lỗi hệ thống khi khởi tạo phiên đánh giá: ' + error.message
    });
  }
};

module.exports = batDauDanhGia;
