import 'package:flutter/material.dart';

import '../models/book.dart';
import '../validators.dart';

class AddScreen extends StatefulWidget {
  const AddScreen({super.key});

  @override
  State<AddScreen> createState() => _AddScreenState();
}

class _AddScreenState extends State<AddScreen> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _pagesController = TextEditingController();

  void _saveBook() {
    if (!_formKey.currentState!.validate()) return;

    final book = Book(
      _titleController.text.trim(),
      int.parse(_pagesController.text.trim(), radix: 10),
    );
    Navigator.pop(context, book);
  }

  @override
  void dispose() {
    _titleController.dispose();
    _pagesController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('เพิ่มหนังสือ')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              TextFormField(
                controller: _titleController,
                decoration: const InputDecoration(labelText: 'ชื่อหนังสือ'),
                validator: validateTitle,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _pagesController,
                decoration: const InputDecoration(labelText: 'จำนวนหน้า'),
                keyboardType: TextInputType.number,
                validator: validatePages,
              ),
              const SizedBox(height: 24),
              FilledButton(onPressed: _saveBook, child: const Text('บันทึก')),
            ],
          ),
        ),
      ),
    );
  }
}
