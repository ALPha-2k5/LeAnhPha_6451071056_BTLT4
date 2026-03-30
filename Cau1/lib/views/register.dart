import 'package:flutter/material.dart';
import '../models/model.dart';
import '../widgets/widget.dart';
import '../utils/validate.dart';

class Register extends StatefulWidget {
  const Register({super.key});

  @override
  State<Register> createState() => _RegisterState();
}

class _RegisterState extends State<Register> {
  final _formKey = GlobalKey<FormState>();
  String _name = '';
  String _email = '';
  String _password = '';
  bool _isAgreed = false;

  void _submit() {
    if (_formKey.currentState!.validate()) {
      _formKey.currentState!.save();
      User newUser = User(name: _name, email: _email, password: _password, isAgreed: _isAgreed);
      print(newUser);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Register')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              const Text(
                'MSSV:6451071056',
                style: TextStyle(fontSize: 20),
              ),
              const SizedBox(height: 16),
              CustomTextField(
                label: 'Name',
                validator: Validate.validateName,
                onSaved: (value) => _name = value!,
              ),
              const SizedBox(height: 16),
              CustomTextField(
                label: 'Email',
                validator: Validate.validateEmail,
                onSaved: (value) => _email = value!,
              ),
              const SizedBox(height: 16),
              CustomTextField(
                label: 'Password',
                isPassword: true,
                validator: Validate.validatePassword,
                onSaved: (value) => _password = value!,
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Checkbox(
                    value: _isAgreed,
                    onChanged: (value) {
                      setState(() {
                        _isAgreed = value!;
                      });
                    },
                  ),
                  const Text('I agree to the terms and conditions'),
                ],
              ),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: _submit,
                child: const Text('Register'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}