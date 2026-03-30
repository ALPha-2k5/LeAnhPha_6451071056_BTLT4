class SurveyValidator {
  static String? validateSoThich(Map<String, bool> soThich) {
    if (!soThich.values.any((v) => v)) {
      return 'Vui lòng chọn ít nhất một sở thích';
    }
    return null;
  }
  static String? validateMucDoHaiLong(String? value) {
    if (value == null || value.isEmpty) {
      return 'Vui lòng chọn mức độ hài lòng';
    }
    return null;
  }
}