const { KetQuaDanhGia } = require('../../models/danhSachModel');
const AIService = require('../../services/dichVuAI');

/** Tra loi cau hoi huong nghiep dua tren ket qua danh gia gan nhat. */
const hoiDapHuongNghiep = async (req, res) => {
  const question =
    typeof req.body?.question === 'string' ? req.body.question.trim() : '';
  if (!question || question.length > 2000) {
    return res.status(400).json({
      success: false,
      message: 'Câu hỏi phải có nội dung và không vượt quá 2000 ký tự'
    });
  }

  const { provider, apiKey } = AIService.getConfig();
  if (!apiKey || provider !== 'deepseek') {
    return res.status(503).json({
      success: false,
      message: 'Tính năng hỏi đáp AI hiện chưa được cấu hình'
    });
  }

  let latestResult;
  try {
    latestResult = await KetQuaDanhGia.findOne({
      where: { userId: req.userId },
      order: [['createdAt', 'DESC']]
    });
  } catch (error) {
    console.error('Lỗi lấy hồ sơ tư vấn AI:', error);
    return res.status(500).json({
      success: false,
      message: 'Không thể lấy kết quả đánh giá để tư vấn'
    });
  }

  const context = latestResult
    ? {
        hollandCode: latestResult.hollandScores?.topCode || null,
        personalityType: latestResult.personalityScores?.mbtiType || null,
        recommendedMajors: (latestResult.recommendedMajors || [])
          .slice(0, 3)
          .map(major => ({
            name: major.majorName,
            fitScore: major.fitScore
          }))
      }
    : null;
  try {
    const answer = await AIService.answerCareerQuestion({ question, context });

    return res.status(200).json({
      success: true,
      answer,
      contextUsed: Boolean(context)
    });
  } catch (error) {
    console.error('Lỗi careerQuestion:', error);
    return res.status(502).json({
      success: false,
      message: 'Không thể nhận câu trả lời từ dịch vụ AI'
    });
  }
};

module.exports = hoiDapHuongNghiep;
