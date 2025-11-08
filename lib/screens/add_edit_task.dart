import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/task_model1.dart';
import '../providers/task_provider.dart';

class AddEditTaskScreen extends StatefulWidget {
  final TaskModel? task;
  const AddEditTaskScreen({super.key, this.task});

  @override
  State<AddEditTaskScreen> createState() => _AddEditTaskScreenState();
}

class _AddEditTaskScreenState extends State<AddEditTaskScreen> {
  final _titleController = TextEditingController();
  final _descController = TextEditingController();

  @override
  void initState() {
    super.initState();
    if (widget.task != null) {
      _titleController.text = widget.task!.title;
      _descController.text = widget.task!.description;
    }
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<TaskProvider>(context, listen: false);

    return Scaffold(
      appBar: AppBar(title: Text(widget.task == null ? 'Add Task' : 'Edit Task')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(controller: _titleController, decoration: const InputDecoration(labelText: 'Title')),
            const SizedBox(height: 10),
            TextField(controller: _descController, decoration: const InputDecoration(labelText: 'Description')),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                if (_titleController.text.trim().isEmpty) return;

                if (widget.task == null) {
                  provider.addTask(TaskModel(
                    title: _titleController.text,
                    description: _descController.text,
                    createdAt: DateTime.now(),
                  ));
                } else {
                  widget.task!.title = _titleController.text;
                  widget.task!.description = _descController.text;
                  provider.updateTask(widget.task!);
                }
                Navigator.pop(context);
              },
              child: Text(widget.task == null ? 'Add' : 'Update'),
            )
          ],
        ),
      ),
    );
  }
}
