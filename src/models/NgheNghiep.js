const { DataTypes } = require('sequelize');
const sequelize = require('../config/database');

const NgheNghiep = sequelize.define('NgheNghiep', {
  id: { type: DataTypes.INTEGER, autoIncrement: true, primaryKey: true, field: 'MaNghe' },
  tenNghe: { type: DataTypes.STRING(150), allowNull: false, field: 'TenNghe' },
  moTa: { type: DataTypes.TEXT, allowNull: true, field: 'MoTa' },
  kyNangCanThiet: { type: DataTypes.TEXT, allowNull: true, field: 'KyNangCanThiet' },
  trangThai: { type: DataTypes.INTEGER, defaultValue: 1, field: 'TrangThai' },
  ngayTao: { type: DataTypes.DATE, defaultValue: DataTypes.NOW, field: 'NgayTao' }
}, { tableName: 'nghe_nghiep', timestamps: false });

module.exports = NgheNghiep;