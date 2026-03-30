import 'package:flutter/material.dart';
import '../models/cau3_model.dart';
import '../utils/cau3_validate.dart';
import '../widgets/cau3_widget.dart';

class Survey extends StatefulWidget {
  const Survey({super.key});

  @override
  State<Survey> createState() => _SurveyViewState();
}

class _SurveyViewState extends State<Survey> {
  final _ghiChuCtrl = TextEditingController();
  final _model = SurveyModel();
  String? _soThichError;

  final List<String> _dsMucDo = [
    'Hài lòng (Satisfied)',
    'Bình thường (Neutral)',
    'Chưa hài lòng (Unsatisfied)',
  ];

  final List<IconData> _icons = [
    Icons.movie,
    Icons.sports_soccer,
    Icons.music_note,
    Icons.travel_explore,
  ];

  void _submit() {
    setState(() {
      _soThichError = SurveyValidator.validateSoThich(_model.soThich);
    });

    final mucDoError = SurveyValidator.validateMucDoHaiLong(_model.mucDoHaiLong);

    if (_soThichError != null || mucDoError != null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(_soThichError ?? mucDoError!),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    _model.ghiChu = _ghiChuCtrl.text;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Gửi khảo sát thành công!'),
        backgroundColor: Colors.green,
      ),
    );
  }

  @override
  void dispose() {
    _ghiChuCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Survey')),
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
            // Sở thích
            const Text(
              'SỞ THÍCH (INTERESTS)',
              style: TextStyle(fontWeight: FontWeight.bold, letterSpacing: 1),
            ),
            SoThichCheckboxList(
              soThich: _model.soThich,
              onChanged: (key, val) {
                setState(() {
                  _model.soThich[key] = val;
                  _soThichError = null;
                });
              },
              icons: _icons,
            ),
            if (_soThichError != null)
              Padding(
                padding: const EdgeInsets.only(left: 12),
                child: Text(
                  _soThichError!,
                  style: const TextStyle(color: Colors.red, fontSize: 12),
                ),
              ),
            const SizedBox(height: 12),

            // Mức độ hài lòng
            const Text(
              'MỨC ĐỘ HÀI LÒNG (SATISFACTION LEVEL)',
              style: TextStyle(fontWeight: FontWeight.bold, letterSpacing: 1),
            ),
            ..._dsMucDo.map(
              (md) => RadioListTile<String>(
                title: Text(md),
                value: md,
                groupValue: _model.mucDoHaiLong,
                onChanged: (v) => setState(() => _model.mucDoHaiLong = v!),
                contentPadding: EdgeInsets.zero,
              ),
            ),
            const SizedBox(height: 12),

            // Ghi chú
            const Text(
              'GHI CHÚ THÊM (ADDITIONAL NOTES)',
              style: TextStyle(fontWeight: FontWeight.bold, letterSpacing: 1),
            ),
            const SizedBox(height: 6),
            TextField(
              controller: _ghiChuCtrl,
              decoration: const InputDecoration(
                hintText: 'Ghi chú thêm...',
                border: OutlineInputBorder(),
              ),
              maxLines: 3,
            ),
            const SizedBox(height: 20),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _submit,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.teal,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                ),
                child: const Text(
                  'Gửi Khảo Sát',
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