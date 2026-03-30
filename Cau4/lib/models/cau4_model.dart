import 'package:flutter/material.dart';

class AppointmentModel {
  DateTime? ngay;
  TimeOfDay? gio;
  String dichVu;

  AppointmentModel({
    this.ngay,
    this.gio,
    this.dichVu = 'Kiểm tra tổng quát',
  });

  bool get ngayHopLe {
    if (ngay == null) return false;
    final today = DateTime.now();
    final todayOnly = DateTime(today.year, today.month, today.day);
    final ngayOnly = DateTime(ngay!.year, ngay!.month, ngay!.day);
    return !ngayOnly.isBefore(todayOnly);
  }
}