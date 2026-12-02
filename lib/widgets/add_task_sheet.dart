import 'package:flutter/material.dart';
import '../models/task_item.dart';
import '../theme/app_palette.dart';

class AddTaskSheet extends StatefulWidget {
  final AppPalette palette;
  final void Function(TaskItem task) onAdd; // gives the new task to the screen

  const AddTaskSheet({super.key, required this.palette, required this.onAdd});

  @override
  State<AddTaskSheet> createState() => _AddTaskSheetState();
}

class _AddTaskSheetState extends State<AddTaskSheet> {
  final TextEditingController titleController = TextEditingController();
  String selectedCategory = 'Learning';

  @override
  void dispose() {
    titleController.dispose();
    super.dispose();
  }

  void _addTask() {
    final title = titleController.text.trim(); // remove extra spaces

    if (title.isEmpty) return; // do nothing if the box is empty

    widget.onAdd(createTask(title, selectedCategory));
    Navigator.pop(context); // close the sheet
  }

  @override
  Widget build(BuildContext context) {
    final p = widget.palette;

    return Padding(
      // viewInsets.bottom = keyboard height, so the keyboard doesn't cover us
      padding: EdgeInsets.only(
        left: 24,
        right: 24,
        top: 24,
        bottom: MediaQuery.of(context).viewInsets.bottom + 24,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min, // only as tall as needed
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            'New Task',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w800,
              color: p.textMain,
            ),
          ),
          const SizedBox(height: 14),

          // ---------- Text box ----------
          TextField(
            controller: titleController,
            autofocus: true,
            style: TextStyle(color: p.textMain),
            decoration: InputDecoration(
              hintText: 'What do you need to do?',
              hintStyle: TextStyle(color: p.textMuted),
              filled: true,
              fillColor: p.inputBg,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(16),
                borderSide: BorderSide(color: p.cardBorder),
              ),
            ),
          ),
          const SizedBox(height: 14),

          // ---------- Category chips ----------
          Wrap(
            spacing: 8,
            children: taskCategories.map((category) {
              final isSelected = selectedCategory == category;

              return ChoiceChip(
                label: Text(category),
                selected: isSelected,
                selectedColor: p.primary,
                labelStyle: TextStyle(
                  color: isSelected ? Colors.white : p.textMain,
                  fontWeight: FontWeight.w700,
                ),
                onSelected: (_) {
                  setState(() => selectedCategory = category);
                },
              );
            }).toList(),
          ),
          const SizedBox(height: 18),

          // ---------- Add button ----------
          ElevatedButton(
            onPressed: _addTask,
            style: ElevatedButton.styleFrom(
              backgroundColor: p.primary,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(vertical: 14),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
            ),
            child: const Text(
              'Add Task',
              style: TextStyle(fontWeight: FontWeight.w800),
            ),
          ),
        ],
      ),
    );
  }
}
