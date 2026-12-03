const { DataTypes } = require('sequelize');
const sequelize = require('../config/database');

const DuLieuThiTruong = sequelize.define('DuLieuThiTruong', {
  maDL: { type: DataTypes.INTEGER, autoIncrement: true, primaryKey: true, field: 'MaDL' },
  maNghe: { type: DataTypes.STRING(50), allowNull: false, field: 'MaNghe' },
  loai: { type: DataTypes.STRING(20), allowNull: false, defaultValue: 'Luong', field: 'Loai' },
  tieuDe: { type: DataTypes.STRING(255), allowNull: false, field: 'TieuDe' },
  giaTri: { type: DataTypes.STRING(100), allowNull: false, field: 'GiaTri' },
  metaData: { type: DataTypes.TEXT, allowNull: true, defaultValue: '{}', field: 'MetaData' },
  ngayCapNhat: { type: DataTypes.DATE, defaultValue: DataTypes.NOW, field: 'NgayCapNhat' }
}, { tableName: 'du_lieu_thi_truong', timestamps: false });

module.exports = DuLieuThiTruong;