class SurveyModel {
  Map<String, bool> soThich;
  String mucDoHaiLong;
  String ghiChu;

  SurveyModel({
    Map<String, bool>? soThich,
    this.mucDoHaiLong = '',
    this.ghiChu = '',
  }) : soThich = soThich ??
            {
              'Phim ảnh (Movies)': false,
              'Thể thao (Sports)': false,
              'Âm nhạc (Music)': false,
              'Du lịch (Travel)': false,
            };

  bool get coChonSoThich => soThich.values.any((v) => v);
}