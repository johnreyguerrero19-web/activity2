import 'package:flutter/material.dart';
import '../models/student_model.dart';
import 'dart:math';

class StudentFormPage extends StatefulWidget {
  final StudentModel? student;

  const StudentFormPage({super.key, this.student});

  @override
  State<StudentFormPage> createState() => _StudentFormPageState();
}

class _StudentFormPageState extends State<StudentFormPage> {
  final _formKey = GlobalKey<FormState>();
  late String _fullName;
  late String _program;

  @override
  void initState() {
    super.initState();
    _fullName = widget.student?.fullName ?? '';
    _program = widget.student?.program ?? '';
  }

  void _submitForm() {
    if (_formKey.currentState!.validate()) {
      _formKey.currentState!.save();

      final student = StudentModel(
        id: widget.student?.id ?? Random().nextInt(999999).toString(),
        fullName: _fullName,
        program: _program,
      );

      Navigator.pop(context, student);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.student == null
              ? 'New Student'
              : 'Update Student',
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                initialValue: _fullName,
                decoration: const InputDecoration(
                  labelText: 'Full Name',
                  border: OutlineInputBorder(),
                ),
                validator: (value) =>
                    value!.isEmpty ? 'Name is required' : null,
                onSaved: (value) => _fullName = value!,
              ),
              const SizedBox(height: 16),
              TextFormField(
                initialValue: _program,
                decoration: const InputDecoration(
                  labelText: 'Program / Course',
                  border: OutlineInputBorder(),
                ),
                validator: (value) =>
                    value!.isEmpty ? 'Program is required' : null,
                onSaved: (value) => _program = value!,
              ),
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _submitForm,
                  child: const Text('Save Record'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
