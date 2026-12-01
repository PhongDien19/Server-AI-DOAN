const { DataTypes } = require('sequelize');
const sequelize = require('../config/database');

const TruyVan = sequelize.define('TruyVan', {
  id: {
    type: DataTypes.INTEGER,
    autoIncrement: true,
    primaryKey: true,
    field: 'MaTruyVan'
  },
  category: {
    type: DataTypes.STRING(20),
    allowNull: false,
    field: 'LoaiTraCuu'
  },
  keyword: {
    type: DataTypes.STRING(100),
    allowNull: false,
    field: 'TuKhoa'
  },
  searchedAt: {
    type: DataTypes.DATE,
    allowNull: false,
    defaultValue: DataTypes.NOW,
    field: 'ThoiGianTraCuu'
  }
}, {
  tableName: 'thongke_tracuu',
  timestamps: false
});

module.exports = TruyVan;
