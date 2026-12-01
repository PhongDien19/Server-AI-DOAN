const { Nganh, NgheNghiep, DuLieuThiTruong, Prompt } = require('../../models/danhSachModel');

// --- 1. QUẢN LÝ NGÀNH HỌC (Bổ sung Thêm/Sửa/Xóa cho /api/majors) ---
exports.taoNganh = async (req, res) => {
  try {
    const { tenNganh, truong, link } = req.body;
    const id = 'NG_' + Date.now().toString().slice(-6);
    const major = await Nganh.create({
      id,
      name: tenNganh,
      category: truong || 'Chung',
      description: link || ''
    });
    res.json({ success: true, major });
  } catch (e) { res.status(500).json({ success: false, message: e.message }); }
};

exports.capNhatNganh = async (req, res) => {
  try {
    const { tenNganh, truong, link } = req.body;
    await Nganh.update(
      { name: tenNganh, category: truong, description: link },
      { where: { id: req.params.id } }
    );
    res.json({ success: true });
  } catch (e) { res.status(500).json({ success: false, message: e.message }); }
};

exports.xoaNganh = async (req, res) => {
  try {
    await Nganh.destroy({ where: { id: req.params.id } });
    res.json({ success: true });
  } catch (e) { res.status(500).json({ success: false, message: e.message }); }
};

// --- 2. QUẢN LÝ NGHỀ NGHIỆP (/api/careers) ---
exports.layDanhSachNghe = async (req, res) => {
  try {
    const list = await NgheNghiep.findAll({ order: [['id', 'DESC']] });
    const careers = list.map(c => ({ ...c.toJSON(), id: c.id.toString() }));
    res.json({ success: true, careers });
  } catch (e) { res.status(500).json({ success: false, message: e.message }); }
};

exports.taoNghe = async (req, res) => {
  try {
    const career = await NgheNghiep.create(req.body);
    res.json({ success: true, career });
  } catch (e) { res.status(500).json({ success: false, message: e.message }); }
};

exports.capNhatNghe = async (req, res) => {
  try {
    await NgheNghiep.update(req.body, { where: { id: req.params.id } });
    res.json({ success: true });
  } catch (e) { res.status(500).json({ success: false, message: e.message }); }
};

exports.xoaNghe = async (req, res) => {
  try {
    await NgheNghiep.destroy({ where: { id: req.params.id } });
    res.json({ success: true });
  } catch (e) { res.status(500).json({ success: false, message: e.message }); }
};

// --- 3. DỮ LIỆU THỊ TRƯỜNG (/api/market-data) ---
exports.layDuLieuThiTruong = async (req, res) => {
  try {
    const list = await DuLieuThiTruong.findAll({ order: [['maDL', 'DESC']] });
    const data = list.map(d => ({ ...d.toJSON(), maDL: d.maDL.toString() }));
    res.json({ success: true, data });
  } catch (e) { res.status(500).json({ success: false, message: e.message }); }
};

exports.taoDuLieuThiTruong = async (req, res) => {
  try {
    const item = await DuLieuThiTruong.create({ ...req.body, ngayCapNhat: new Date() });
    res.json({ success: true, item });
  } catch (e) { res.status(500).json({ success: false, message: e.message }); }
};

exports.capNhatDuLieuThiTruong = async (req, res) => {
  try {
    await DuLieuThiTruong.update({ ...req.body, ngayCapNhat: new Date() }, { where: { maDL: req.params.id } });
    res.json({ success: true });
  } catch (e) { res.status(500).json({ success: false, message: e.message }); }
};

exports.xoaDuLieuThiTruong = async (req, res) => {
  try {
    await DuLieuThiTruong.destroy({ where: { maDL: req.params.id } });
    res.json({ success: true });
  } catch (e) { res.status(500).json({ success: false, message: e.message }); }
};

// --- 4. QUẢN LÝ PROMPT (/api/prompts) ---
exports.layDanhSachPrompt = async (req, res) => {
  try {
    const list = await Prompt.findAll({ order: [['id', 'DESC']] });
    const prompts = list.map(p => ({ ...p.toJSON(), id: p.id.toString() }));
    res.json({ success: true, prompts });
  } catch (e) { res.status(500).json({ success: false, message: e.message }); }
};

exports.taoPrompt = async (req, res) => {
  try {
    const prompt = await Prompt.create(req.body);
    res.json({ success: true, prompt });
  } catch (e) { res.status(500).json({ success: false, message: e.message }); }
};

exports.capNhatPrompt = async (req, res) => {
  try {
    await Prompt.update(req.body, { where: { id: req.params.id } });
    res.json({ success: true });
  } catch (e) { res.status(500).json({ success: false, message: e.message }); }
};

exports.xoaPrompt = async (req, res) => {
  try {
    await Prompt.destroy({ where: { id: req.params.id } });
    res.json({ success: true });
  } catch (e) { res.status(500).json({ success: false, message: e.message }); }
};