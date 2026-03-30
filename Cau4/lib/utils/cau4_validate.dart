import 'package:flutter/material.dart';

class AppointmentValidator {
  static String? validateNgay(DateTime? ngay) {
    if (ngay == null) return 'Vui lòng chọn ngày';
    final today = DateTime.now();
    final todayOnly = DateTime(today.year, today.month, today.day);
    final ngayOnly = DateTime(ngay.year, ngay.month, ngay.day);
    if (ngayOnly.isBefore(todayOnly)) {
      return 'Ngày không hợp lệ (trong quá khứ)';
    }
    return null;
  }

  static String? validateGio(TimeOfDay? gio) {
    if (gio == null) return 'Vui lòng chọn giờ';
    return null;
  }
}