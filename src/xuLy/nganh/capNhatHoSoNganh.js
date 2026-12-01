const { Nganh, HoSoNganh } = require('../../models/danhSachModel');

const ARRAY_FIELDS = [
  'personalityFit',
  'skillsRequired',
  'subjectRequirements',
  'careerPaths',
  'relatedMajors'
];
const OBJECT_FIELDS = ['hollandProfile', 'languageMin', 'jobOutlook'];
const PROFILE_FIELDS = [...ARRAY_FIELDS, ...OBJECT_FIELDS];

/** Cap nhat ho so nang luc va du lieu nghe nghiep cua mot nganh. */
const capNhatHoSoNganh = async (req, res) => {
  try {
    const data = req.body;
    if (!data || typeof data !== 'object' || Array.isArray(data)) {
      return res.status(400).json({
        success: false,
        message: 'Dữ liệu hồ sơ ngành không hợp lệ'
      });
    }

    const major = await Nganh.findByPk(req.params.id);
    if (!major) {
      return res.status(404).json({
        success: false,
        message: 'Không tìm thấy ngành đào tạo'
      });
    }

    const unsupportedField = Object.keys(data).find(
      field => !PROFILE_FIELDS.includes(field)
    );
    if (unsupportedField) {
      return res.status(400).json({
        success: false,
        message: `Trường dữ liệu không được hỗ trợ: ${unsupportedField}`
      });
    }

    for (const field of ARRAY_FIELDS) {
      if (data[field] !== undefined && !Array.isArray(data[field])) {
        return res.status(400).json({
          success: false,
          message: `${field} phải là một danh sách`
        });
      }
    }
    for (const field of OBJECT_FIELDS) {
      if (
        data[field] !== undefined &&
        (!data[field] || typeof data[field] !== 'object' || Array.isArray(data[field]))
      ) {
        return res.status(400).json({
          success: false,
          message: `${field} phải là một đối tượng`
        });
      }
    }

    let profile = await HoSoNganh.findOne({ where: { majorId: major.id } });
    if (profile) {
      await profile.update(data);
    } else {
      profile = await HoSoNganh.create({
        majorId: major.id,
        hollandProfile: {},
        ...data
      });
    }

    return res.status(200).json({
      success: true,
      message: 'Cập nhật hồ sơ ngành và dữ liệu nghề nghiệp thành công',
      profile
    });
  } catch (error) {
    console.error('Lỗi updateMajorProfile:', error);
    return res.status(500).json({
      success: false,
      message: 'Lỗi khi cập nhật hồ sơ ngành: ' + error.message
    });
  }
};

module.exports = capNhatHoSoNganh;
