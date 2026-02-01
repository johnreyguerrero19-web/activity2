import 'package:flutter/material.dart';
import '../models/student_model.dart';
import 'student_form_page.dart';

class StudentListPage extends StatefulWidget {
  const StudentListPage({super.key});

  @override
  State<StudentListPage> createState() => _StudentListPageState();
}

class _StudentListPageState extends State<StudentListPage> {
  final List<StudentModel> _records = [];

  void _addRecord(StudentModel student) {
    setState(() {
      _records.add(student);
    });
  }

  void _removeRecord(String id) {
    setState(() {
      _records.removeWhere((s) => s.id == id);
    });
  }

  void _updateRecord(StudentModel updatedStudent) {
    final index =
        _records.indexWhere((s) => s.id == updatedStudent.id);

    setState(() {
      _records[index] = updatedStudent;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Student Information'),
        centerTitle: true,
      ),
      body: _records.isEmpty
          ? const Center(
              child: Text(
                'No records available',
                style: TextStyle(fontSize: 16),
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(10),
              itemCount: _records.length,
              itemBuilder: (context, index) {
                final student = _records[index];
                return Card(
                  elevation: 3,
                  margin: const EdgeInsets.symmetric(vertical: 6),
                  child: ListTile(
                    title: Text(
                      student.fullName,
                      style: const TextStyle(fontWeight: FontWeight.w600),
                    ),
                    subtitle: Text(student.program),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          icon: const Icon(Icons.edit, color: Colors.blue),
                          onPressed: () async {
                            final result = await Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) =>
                                    StudentFormPage(student: student),
                              ),
                            );
                            if (result != null) {
                              _updateRecord(result);
                            }
                          },
                        ),
                        IconButton(
                          icon: const Icon(Icons.delete, color: Colors.red),
                          onPressed: () =>
                              _removeRecord(student.id),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          final result = await Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => const StudentFormPage(),
            ),
          );
          if (result != null) {
            _addRecord(result);
          }
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
