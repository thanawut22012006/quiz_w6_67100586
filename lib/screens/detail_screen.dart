import 'package:flutter/material.dart';

import '../models/book.dart';

class DetailScreen extends StatelessWidget {
  const DetailScreen({super.key, required this.book});

  final Book book;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('รายละเอียด')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(book.title, style: Theme.of(context).textTheme.headlineSmall),
            const SizedBox(height: 12),
            Text('จำนวนหน้า: ${book.pages}'),
            const SizedBox(height: 8),
            Text(book.finished ? 'อ่านจบแล้ว' : 'กำลังอ่าน'),
            const SizedBox(height: 24),
            FilledButton(
              onPressed: book.finished
                  ? null
                  : () => Navigator.pop(context, true),
              child: const Text('อ่านจบแล้ว'),
            ),
          ],
        ),
      ),
    );
  }
}
