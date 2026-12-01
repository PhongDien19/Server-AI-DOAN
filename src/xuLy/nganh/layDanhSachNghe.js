const { Nganh, HoSoNganh } = require('../../models/danhSachModel');

/** Tra cuu nghe nghiep, mo ta, yeu cau va trien vong theo nganh. */
const layDanhSachNghe = async (req, res) => {
  try {
    const search = String(req.query.search || req.query.q || '').trim().toLocaleLowerCase('vi');
    const category = String(req.query.category || '').trim();
    const page = Math.max(1, parseInt(req.query.page, 10) || 1);
    const limit = Math.min(100, Math.max(1, parseInt(req.query.limit, 10) || 20));
    const majors = await Nganh.findAll({
      where: category ? { category } : {},
      include: [{ model: HoSoNganh, as: 'Profile' }],
      order: [['name', 'ASC']]
    });

    const careers = majors.flatMap(major => {
      const profile = major.Profile;
      if (!profile || !Array.isArray(profile.careerPaths)) return [];

      return profile.careerPaths
        .filter(name => typeof name === 'string' && name.trim())
        .map(name => ({
          name: name.trim(),
          majorId: major.id,
          majorName: major.name,
          category: major.category,
          description: major.description,
          skillsRequired: profile.skillsRequired || [],
          subjectRequirements: profile.subjectRequirements || [],
          jobOutlook: profile.jobOutlook || {}
        }));
    }).filter(career => {
      if (!search) return true;
      const haystack = [
        career.name,
        career.majorName,
        career.category,
        career.description,
        ...(career.skillsRequired || []),
        ...(career.subjectRequirements || []),
        JSON.stringify(career.jobOutlook)
      ].join(' ').toLocaleLowerCase('vi');
      return haystack.includes(search);
    });

    const offset = (page - 1) * limit;
    return res.status(200).json({
      success: true,
      total: careers.length,
      page,
      totalPages: Math.ceil(careers.length / limit),
      careers: careers.slice(offset, offset + limit)
    });
  } catch (error) {
    console.error('Lỗi getCareers:', error);
    return res.status(500).json({
      success: false,
      message: 'Lỗi khi tra cứu nghề nghiệp: ' + error.message
    });
  }
};

module.exports = layDanhSachNghe;
