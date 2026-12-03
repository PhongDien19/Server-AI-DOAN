const { DataTypes } = require('sequelize');
const sequelize = require('../config/database');

const Prompt = sequelize.define('Prompt', {
  id: { type: DataTypes.INTEGER, autoIncrement: true, primaryKey: true, field: 'MaPrompt' },
  code: { type: DataTypes.STRING(50), allowNull: false, unique: true, field: 'Code' },
  title: { type: DataTypes.STRING(255), allowNull: false, field: 'TieuDe' },
  content: { type: DataTypes.TEXT, allowNull: false, field: 'NoiDung' },
  description: { type: DataTypes.TEXT, allowNull: true, field: 'MoTa' },
  version: { type: DataTypes.STRING(20), defaultValue: '1.0', field: 'PhienBan' },
  inputVariables: { type: DataTypes.STRING(255), allowNull: true, field: 'BienDauVao' },
  status: { type: DataTypes.STRING(20), defaultValue: 'active', field: 'TrangThai' },
  createdAt: { type: DataTypes.DATE, defaultValue: DataTypes.NOW, field: 'NgayTao' }
}, { tableName: 'prompt', timestamps: false });

module.exports = Prompt;