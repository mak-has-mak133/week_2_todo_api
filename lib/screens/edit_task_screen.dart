import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../providers/task_provider.dart';
import '../widget/loading_button.dart';

class EditTaskScreen extends StatefulWidget {
  final int taskId;
  final String currentTitle;

  const EditTaskScreen({
    super.key,
    required this.taskId,
    required this.currentTitle,
  });

  @override
  State<EditTaskScreen> createState() => _EditTaskScreenState();
}

class _EditTaskScreenState extends State<EditTaskScreen> {
  late final TextEditingController _titleController;
  bool _isLoading = false;
  String? _errorMessage;

  @override
  void initState() {
    super.initState();
    // Pre-fill with the current title
    _titleController = TextEditingController(text: widget.currentTitle);
  }

  void _submit() async {
    final title = _titleController.text.trim();

    if (title.isEmpty) {
      setState(() => _errorMessage = 'Task title cannot be empty');
      return;
    }

    // Nothing changed — just go back
    if (title == widget.currentTitle) {
      context.pop();
      return;
    }

    setState(() => _isLoading = true);

    await context.read<TaskProvider>().editTask(widget.taskId, title);

    if (mounted) context.pop();
  }

  @override
  void dispose() {
    _titleController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Edit Task')),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Update your task title.',
              style: TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _titleController,
              autofocus: true,
              decoration: const InputDecoration(labelText: 'Task title'),
              onSubmitted: (_) => _submit(),
            ),
            if (_errorMessage != null) ...[
              const SizedBox(height: 8),
              Text(_errorMessage!, style: const TextStyle(color: Colors.red)),
            ],
            const SizedBox(height: 20),
            LoadingButton(
              isLoading: _isLoading,
              onPressed: _submit,
              label: 'Save Changes',
            ),
          ],
        ),
      ),
    );
  }
}
