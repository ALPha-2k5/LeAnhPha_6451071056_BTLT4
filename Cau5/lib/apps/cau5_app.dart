import 'package:flutter/material.dart';
import '../views/form_upload.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Form Upload',
      home: const FormUpload(),
    );
  }
}