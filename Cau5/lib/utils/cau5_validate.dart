class ResumeValidator {
  static String? validateTen(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Vui lòng nhập họ và tên';
    }
    return null;
  }

  static String? validateEmail(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Vui lòng nhập email';
    }
    final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
    if (!emailRegex.hasMatch(value)) {
      return 'Email không hợp lệ';
    }
    return null;
  }

  static String? validateFile(String? tenFile) {
    if (tenFile == null || tenFile.isEmpty) {
      return 'Vui lòng upload CV của bạn!';
    }
    return null;
  }

  static String? validateXacNhan(bool value) {
    if (!value) {
      return 'Vui lòng xác nhận thông tin';
    }
    return null;
  }
}