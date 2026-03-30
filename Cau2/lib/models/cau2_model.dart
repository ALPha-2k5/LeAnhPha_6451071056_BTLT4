class UserModel {
  String ten;
  int tuoi;
  String gioiTinh;
  String tinhTrangHonNhan;
  double mucThuNhap;

  UserModel({
    this.ten = '',
    this.tuoi = 0,
    this.gioiTinh = 'Nam',
    this.tinhTrangHonNhan = 'Độc thân',
    this.mucThuNhap = 0,
  });

  @override
  String toString() {
    return 'UserModel{ten: $ten, tuoi: $tuoi, gioiTinh: $gioiTinh, tinhTrangHonNhan: $tinhTrangHonNhan, mucThuNhap: $mucThuNhap}';
  }
}