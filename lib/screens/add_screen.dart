import 'package:flutter/material.dart';

import '../models/task.dart';

/// S2: type a title, press Enter, pop a new Task back to Home.
/// It never touches Home's list: it only returns a result.
class AddScreen extends StatelessWidget {
  const AddScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Add · 67121368')),
      body: TextField(
        autofocus: true,
        textInputAction: TextInputAction.done,
        onSubmitted: (text) {
          final t = text.trim();
          if (t.isEmpty) return;
          Navigator.pop(context, Task(t));
        },
      ),
    );
  }
}