import 'package:flutter/material.dart';
import '../views/appointment.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Cau4 App',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const AppointmentView(),
    );
  }
}