import 'package:flutter/material.dart';
import 'package:file_picker/file_picker.dart';
import '../models/cau5_model.dart';
import '../utils/cau5_validate.dart';
import '../widgets/cau5_widget.dart';

class FormUpload extends StatefulWidget {
  const FormUpload({super.key});

  @override
  State<FormUpload> createState() => _FormUploadState();
}

class _FormUploadState extends State<FormUpload> {
  final _formKey = GlobalKey<FormState>();
  final _tenCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();
  final _model = ResumeModel();
  String? _fileError;

  Future<void> _chonFile() async {
    final result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['pdf', 'docx'],
    );
    if (result != null && result.files.isNotEmpty) {
      setState(() {
        _model.tenFile = result.files.first.name;
        _model.duongDanFile = result.files.first.path;
        _fileError = null;
      });
    }
  }

  void _submit() {
    final fileErr = ResumeValidator.validateFile(_model.tenFile);
    setState(() => _fileError = fileErr);

    final formValid = _formKey.currentState!.validate();
    if (!formValid || fileErr != null) return;

    if (!_model.xacNhanThongTin) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Vui lòng xác nhận thông tin'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    _model.ten = _tenCtrl.text;
    _model.email = _emailCtrl.text;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Nộp hồ sơ thành công!\nFile: ${_model.tenFile}'),
        backgroundColor: Colors.green,
      ),
    );
  }

  @override
  void dispose() {
    _tenCtrl.dispose();
    _emailCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: const Icon(Icons.menu),
        title: const Text('Bài 5: Form upload hồ sơ'),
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
                decoration: const InputDecoration(
                  hintText: 'Full Name',
                  border: UnderlineInputBorder(),
                ),
                validator: ResumeValidator.validateTen,
              ),
              const SizedBox(height: 16),

              // Email
              const Text('Email'),
              TextFormField(
                controller: _emailCtrl,
                keyboardType: TextInputType.emailAddress,
                decoration: const InputDecoration(
                  hintText: 'Hint Email',
                  border: UnderlineInputBorder(),
                ),
                validator: ResumeValidator.validateEmail,
              ),
              const SizedBox(height: 20),

              // File Picker
              const Text('File Picker'),
              const Text(
                'CV (Định dạng: PDF, DOCX)',
                style: TextStyle(color: Colors.grey, fontSize: 13),
              ),
              const SizedBox(height: 8),
              FilePickerWidget(
                tenFile: _model.tenFile,
                errorText: _fileError,
                onPick: _chonFile,
              ),
              const SizedBox(height: 20),

              // Checkbox xác nhận
              Row(
                children: [
                  Checkbox(
                    value: _model.xacNhanThongTin,
                    onChanged: (v) =>
                        setState(() => _model.xacNhanThongTin = v ?? false),
                  ),
                  const Expanded(
                    child:
                        Text('Tôi xác nhận thông tin là chính xác.'),
                  ),
                ],
              ),
              const SizedBox(height: 24),

              // Nút nộp
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _submit,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.orange,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                  ),
                  child: const Text(
                    'Nộp Hồ Sơ',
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