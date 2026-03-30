import 'package:flutter/material.dart';
import '../models/cau4_model.dart';
import '../utils/cau4_validate.dart';
import '../widgets/cau4_widget.dart';

class AppointmentView extends StatefulWidget {
  const AppointmentView({super.key});

  @override
  State<AppointmentView> createState() => _AppointmentViewState();
}

class _AppointmentViewState extends State<AppointmentView> {
  final _model = AppointmentModel();
  String? _ngayError;
  String? _gioError;

  final List<String> _dsDichVu = [
    'Kiểm tra tổng quát',
    'Dịch vụ 2',
    'Dịch vụ 3',
  ];

  Future<void> _chonNgay() async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: now,
      firstDate: now,
      lastDate: DateTime(now.year + 2),
    );
    if (picked != null) {
      setState(() {
        _model.ngay = picked;
        _ngayError = AppointmentValidator.validateNgay(picked);
      });
    }
  }

  Future<void> _chonGio() async {
    final picked = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );
    if (picked != null) {
      setState(() {
        _model.gio = picked;
        _gioError = AppointmentValidator.validateGio(picked);
      });
    }
  }

  void _submit() {
    setState(() {
      _ngayError = AppointmentValidator.validateNgay(_model.ngay);
      _gioError = AppointmentValidator.validateGio(_model.gio);
    });

    if (_ngayError != null || _gioError != null) return;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'Đặt lịch thành công!\nDịch vụ: ${_model.dichVu}',
        ),
        backgroundColor: Colors.green,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('ĐẶT LỊCH HẸN')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'MSSV:6451071056',
              style: TextStyle(fontSize: 20),
            ),
            const SizedBox(height: 12),
            // Chọn ngày
            const Text('Chọn ngày',
                style: TextStyle(fontWeight: FontWeight.w500)),
            const SizedBox(height: 6),
            DatePickerField(
              selectedDate: _model.ngay,
              errorText: _ngayError,
              onTap: _chonNgay,
            ),
            const SizedBox(height: 16),

            // Chọn giờ
            const Text('Chọn giờ',
                style: TextStyle(fontWeight: FontWeight.w500)),
            const SizedBox(height: 6),
            TimePickerField(
              selectedTime: _model.gio,
              errorText: _gioError,
              onTap: _chonGio,
            ),
            const SizedBox(height: 16),

            // Chọn dịch vụ
            const Text('Chọn dịch vụ',
                style: TextStyle(fontWeight: FontWeight.w500)),
            const SizedBox(height: 6),
            DropdownButtonFormField<String>(
              value: _model.dichVu,
              decoration: const InputDecoration(border: OutlineInputBorder()),
              items: _dsDichVu
                  .map((dv) => DropdownMenuItem(value: dv, child: Text(dv)))
                  .toList(),
              onChanged: (v) => setState(() => _model.dichVu = v!),
            ),
            const SizedBox(height: 28),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _submit,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.orange,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                ),
                child: const Text(
                  'Xác nhận Đặt lịch',
                  style: TextStyle(color: Colors.white, fontSize: 16),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}