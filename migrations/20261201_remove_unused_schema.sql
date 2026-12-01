-- Back up the database before running this one-time migration.
ALTER TABLE nguoidung
  DROP COLUMN DoiTuong;

ALTER TABLE danhmuc_hoso_nganh
  DROP COLUMN PhienBan;

ALTER TABLE danhgia_phien
  DROP COLUMN PhanHoiTinTuong;

DROP TABLE IF EXISTS danhmuc_phienban_cham;
