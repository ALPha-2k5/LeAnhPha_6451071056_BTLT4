import 'package:flutter/material.dart';
import '../models/cau2_model.dart';
import '../utils/cau2_validate.dart';
import '../widgets/cau2_widget.dart';

class Profile extends StatefulWidget {
  const Profile({super.key});

  @override
  State<Profile> createState() => _ProfileViewState();
}

class _ProfileViewState extends State<Profile> {
  final _formKey = GlobalKey<FormState>();
  final _tenCtrl = TextEditingController();
  final _tuoiCtrl = TextEditingController();

  final _model = UserModel();

  final List<String> _dsGioiTinh = ['Nam', 'Nữ', 'Khác'];
  final List<String> _dsTinhTrang = ['Độc thân', 'Kết hôn', 'Ly hôn'];

  void _submit() {
    if (_formKey.currentState!.validate()) {
      _model.ten = _tenCtrl.text;
      _model.tuoi = int.parse(_tuoiCtrl.text);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
              'Lưu thành công!\nTên: ${_model.ten} | Tuổi: ${_model.tuoi} | Thu nhập: ${_model.mucThuNhap.toStringAsFixed(0)} tr'),
          backgroundColor: Colors.green,
        ),
      );
    }
  }

  @override
  void dispose() {
    _tenCtrl.dispose();
    _tuoiCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: const BackButton(),
        title: const Text('FORM THÔNG TIN CÁ NHÂN'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'MSSV:6451071056',
                style: TextStyle(fontSize: 20),
              ),
              const SizedBox(height: 12),
              // Họ và tên
              const Text('Họ và tên'),
              TextFormField(
                controller: _tenCtrl,
                decoration: const InputDecoration(hintText: 'Nhập tên của bạn'),
                validator: Validate.validateName,
              ),
              const SizedBox(height: 12),

              // Tuổi
              const Text('Tuổi'),
              TextFormField(
                controller: _tuoiCtrl,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(hintText: 'Nhập tuổi của bạn'),
                validator: Validate.validateAge,
              ),
              const SizedBox(height: 12),

              // Giới tính Dropdown
              const Text('Giới tính'),
              DropdownButtonFormField<String>(
                value: _model.gioiTinh,
                items: _dsGioiTinh
                    .map((g) => DropdownMenuItem(value: g, child: Text(g)))
                    .toList(),
                onChanged: (v) => setState(() => _model.gioiTinh = v!),
                decoration: const InputDecoration(border: UnderlineInputBorder()),
              ),
              const SizedBox(height: 12),

              // Tình trạng hôn nhân - Radio
              const Text('Tình trạng hôn nhân'),
              ..._dsTinhTrang.map(
                (tt) => RadioListTile<String>(
                  title: Text(tt),
                  value: tt,
                  groupValue: _model.tinhTrangHonNhan,
                  onChanged: (v) => setState(() => _model.tinhTrangHonNhan = v!),
                  contentPadding: EdgeInsets.zero,
                ),
              ),
              const SizedBox(height: 8),

              // Mức thu nhập - Slider
              IncomeSlider(
                value: _model.mucThuNhap,
                validate: null,
                onChanged: (v) => setState(() => _model.mucThuNhap = v),
              ),
              const SizedBox(height: 24),

              // Nút lưu
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _submit,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                  ),
                  child: const Text(
                    'Lưu thông tin',
                    style: TextStyle(color: Colors.white, fontSize: 16),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}