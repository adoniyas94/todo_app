import 'package:flutter/material.dart';

class TaskItem {
  String id;
  String title;
  String category; // Learning, Health or Personal
  Color dotColor; // small priority dot
  Color tagBg; // category tag background
  Color tagText; // category tag text
  bool isCompleted;

  TaskItem({
    required this.id,
    required this.title,
    required this.category,
    required this.dotColor,
    required this.tagBg,
    required this.tagText,
    this.isCompleted = false,
  });
}

// The tasks the app starts with
List<TaskItem> sampleTasks() {
  return [
    TaskItem(
      id: '1',
      title: 'Make Tutorial',
      category: 'Work / Study',
      dotColor: const Color(0xFFE5484D), // Coral Red
      tagBg: const Color(0xFFF3D8DF), // Soft Rose
      tagText: const Color(0xFF9E3B56), // Deep Berry
      isCompleted: true,
    ),
    TaskItem(
      id: '2',
      title: 'Watch Movie',
      category: 'Entertainment',
      dotColor: const Color(0xFF7C3AED), // Vivid Violet
      tagBg: const Color(0xFFE6DCF9), // Soft Lavender
      tagText: const Color(0xFF5B21B6), // Deep Purple
      isCompleted: true,
    ),
    TaskItem(
      id: '3',
      title: 'Workout',
      category: 'Health & Fitness',
      dotColor: const Color(0xFF16A34A), // Emerald Green
      tagBg: const Color(0xFFD5EED0), // Soft Mint
      tagText: const Color(0xFF2E6F36), // Forest Green
    ),
    TaskItem(
      id: '4',
      title: 'Buy shoes',
      category: 'Shopping',
      dotColor: const Color(0xFFEA580C), // Burnt Orange
      tagBg: const Color(0xFFFCE2CE), // Soft Peach
      tagText: const Color(0xFF9A3412), // Rust Brown
    ),
    TaskItem(
      id: '5',
      title: 'Phone Bill',
      category: 'Finance',
      dotColor: Colors.amber,
      tagBg: const Color.fromARGB(255, 241, 166, 235), // Soft Aqua
      tagText: const Color.fromARGB(255, 163, 14, 138), // Deep Teal
    ),
    TaskItem(
      id: '6',
      title: 'flutter',
      category: 'Personal',
      dotColor: const Color(0xFF2563EB), // Royal Blue
      tagBg: const Color(0xFFD9E8FC), // Soft Sky Blue
      tagText: const Color(0xFF1E40AF), // Navy Blue
    ),
  ];
}

// The categories shown in the Add Task sheet
const taskCategories = [
  'Work / Study',
  'Entertainment',
  'Health & Fitness',
  'Shopping',
  'Finance',
  'Personal',
];

// Makes a brand new task from a title and a category
TaskItem createTask(String title, String category) {
  Color dotColor;
  Color tagBg;
  Color tagText;

  if (category == 'Entertainment') {
    dotColor = const Color(0xFF7C3AED); // violet
    tagBg = const Color(0xFFE6DCF9); // lavender
    tagText = const Color(0xFF5B21B6);
  } else if (category == 'Health & Fitness') {
    dotColor = const Color(0xFF16A34A); // green
    tagBg = const Color(0xFFD5EED0);
    tagText = const Color(0xFF2E6F36);
  } else if (category == 'Shopping') {
    dotColor = const Color(0xFFEA580C); // orange
    tagBg = const Color(0xFFFCE2CE); // peach
    tagText = const Color(0xFF9A3412);
  } else if (category == 'Finance') {
    dotColor = Colors.amber;
    tagBg = const Color.fromARGB(255, 241, 166, 235); // pink
    tagText = const Color.fromARGB(255, 163, 14, 138);
  } else if (category == 'Personal') {
    dotColor = const Color(0xFF2563EB); // blue
    tagBg = const Color(0xFFD9E8FC);
    tagText = const Color(0xFF1E40AF);
  } else {
    dotColor = const Color(0xFFE5484D); // red (Work / Study)
    tagBg = const Color(0xFFF3D8DF); // rose
    tagText = const Color(0xFF9E3B56);
  }

  return TaskItem(
    id: DateTime.now().microsecondsSinceEpoch.toString(), // unique id
    title: title,
    category: category,
    dotColor: dotColor, // changed: was a fixed red before
    tagBg: tagBg,
    tagText: tagText,
  );
}

// Turns a task into plain data that Firestore can store
Map<String, dynamic> taskToMap(TaskItem task) {
  return {
    'title': task.title,
    'category': task.category,
    'isCompleted': task.isCompleted,
  };
}

// Builds a task back from the stored data
TaskItem taskFromMap(String id, Map<String, dynamic> data) {
  // createTask picks the right colors from the category
  final task = createTask(
    data['title'] ?? '',
    data['category'] ?? 'Work / Study',
  );

  task.id = id; // use the id Firestore gave this task
  task.isCompleted = data['isCompleted'] ?? false;
  return task;
}
