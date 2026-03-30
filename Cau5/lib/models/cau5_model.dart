class ResumeModel {
  String ten;
  String email;
  String? tenFile;
  String? duongDanFile;
  bool xacNhanThongTin;

  ResumeModel({
    this.ten = '',
    this.email = '',
    this.tenFile,
    this.duongDanFile,
    this.xacNhanThongTin = false,
  });

  bool get daUploadFile => tenFile != null && tenFile!.isNotEmpty;
}