const { Nganh } = require('../../models/danhSachModel');

const fields = ['name', 'category', 'description'];

const validateData = (data, creating) => {
  if (!data || typeof data !== 'object' || Array.isArray(data)) {
    return 'Dữ liệu ngành không hợp lệ';
  }
  const unsupportedField = Object.keys(data).find(
    field => !fields.includes(field) && !(creating && field === 'id')
  );
  if (unsupportedField) return `Trường dữ liệu không được hỗ trợ: ${unsupportedField}`;
  if (creating && (typeof data.id !== 'string' || !data.id.trim())) {
    return 'Vui lòng cung cấp mã ngành id';
  }
  if (creating && (typeof data.name !== 'string' || !data.name.trim())) {
    return 'Vui lòng cung cấp tên ngành name';
  }
  if (creating && (typeof data.category !== 'string' || !data.category.trim())) {
    return 'Vui lòng cung cấp nhóm ngành category';
  }
  if (
    data.id !== undefined &&
    (typeof data.id !== 'string' || data.id.length > 50)
  ) {
    return 'Mã ngành phải là chuỗi không quá 50 ký tự';
  }
  if (
    data.name !== undefined &&
    (typeof data.name !== 'string' || !data.name.trim() || data.name.length > 150)
  ) {
    return 'Tên ngành phải có nội dung và không quá 150 ký tự';
  }
  if (
    data.category !== undefined &&
    (typeof data.category !== 'string' || !data.category.trim() || data.category.length > 100)
  ) {
    return 'Nhóm ngành phải có nội dung và không quá 100 ký tự';
  }
  if (
    data.description !== undefined &&
    data.description !== null &&
    typeof data.description !== 'string'
  ) {
    return 'Mô tả ngành phải là chuỗi hoặc null';
  }
  return null;
};

const taoNganh = async (req, res) => {
  const errorMessage = validateData(req.body, true);
  if (errorMessage) {
    return res.status(400).json({ success: false, message: errorMessage });
  }

  try {
    const data = req.body;
    const id = data.id.trim();
    if (await Nganh.findByPk(id)) {
      return res.status(409).json({
        success: false,
        message: 'Mã ngành đã tồn tại'
      });
    }

    const major = await Nganh.create({
      id,
      name: data.name.trim(),
      category: data.category.trim(),
      description: data.description ?? null
    });
    return res.status(201).json({
      success: true,
      message: 'Tạo ngành đào tạo thành công',
      major
    });
  } catch (error) {
    console.error('Lỗi createMajor:', error);
    return res.status(500).json({
      success: false,
      message: 'Lỗi khi tạo ngành đào tạo: ' + error.message
    });
  }
};

const capNhatNganh = async (req, res) => {
  const errorMessage = validateData(req.body, false);
  if (errorMessage) {
    return res.status(400).json({ success: false, message: errorMessage });
  }
  const data = req.body;
  const updates = {};
  for (const field of fields) {
    if (data[field] !== undefined) {
      updates[field] = typeof data[field] === 'string' ? data[field].trim() : data[field];
    }
  }
  if (Object.keys(updates).length === 0) {
    return res.status(400).json({
      success: false,
      message: 'Cần cung cấp ít nhất một trường name, category hoặc description để cập nhật'
    });
  }

  try {
    const major = await Nganh.findByPk(req.params.id);
    if (!major) {
      return res.status(404).json({
        success: false,
        message: 'Không tìm thấy ngành đào tạo'
      });
    }
    await major.update(updates);
    return res.status(200).json({
      success: true,
      message: 'Cập nhật ngành đào tạo thành công',
      major
    });
  } catch (error) {
    console.error('Lỗi updateMajor:', error);
    return res.status(500).json({
      success: false,
      message: 'Lỗi khi cập nhật ngành đào tạo: ' + error.message
    });
  }
};

module.exports = { taoNganh, capNhatNganh };
