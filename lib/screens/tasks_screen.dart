import 'package:flutter/material.dart';
import '../models/task_item.dart';
import '../theme/app_palette.dart';
import '../widgets/task_card.dart';
import 'profile_screen.dart';
import '../widgets/add_task_sheet.dart';
import '../widgets/filter_pill.dart';
import '../widgets/progress_card.dart';
import '../models/user_data.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class TasksScreen extends StatefulWidget {
  const TasksScreen({super.key});

  @override
  State<TasksScreen> createState() => _TasksScreenState();
}

class _TasksScreenState extends State<TasksScreen> {
  List<TaskItem> tasks = []; // starts empty, filled from Firestore
  bool isLoading = true; // true while we wait for the tasks

  // The place where THIS user's tasks are stored: users / <uid> / tasks
  CollectionReference<Map<String, dynamic>> get _tasksRef {
    final uid = FirebaseAuth.instance.currentUser!.uid;
    return FirebaseFirestore.instance
        .collection('users')
        .doc(uid)
        .collection('tasks');
  }

  // Runs once, when the screen opens
  @override
  void initState() {
    super.initState();
    _loadTasks();
  }

  // Reads the saved tasks from Firestore
  Future<void> _loadTasks() async {
    try {
      final snapshot = await _tasksRef
          .orderBy('createdAt')
          .get()
          .timeout(const Duration(seconds: 10));

      final loaded =
          snapshot.docs.map((doc) => taskFromMap(doc.id, doc.data())).toList();

      if (!mounted) return;
      setState(() {
        tasks = loaded;
        isLoading = false;
      });
    } catch (e) {
      debugPrint('LOAD ERROR: $e');
      if (!mounted) return;
      setState(() => isLoading = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Could not load: $e')),
      );
    }
  }

  // Which filter is selected: 'All', 'Active' or 'Completed'
  String filter = 'All';

  // The list we actually show, depending on the filter
  List<TaskItem> get filteredTasks {
    if (filter == 'Active') {
      return tasks.where((task) => !task.isCompleted).toList();
    } else if (filter == 'Completed') {
      return tasks.where((task) => task.isCompleted).toList();
    } else {
      return tasks;
    }
  }

  // Opens the "New Task" sheet from the bottom
  void openAddSheet() {
    const p = oceanSkyLight;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true, // lets the sheet move up with the keyboard
      backgroundColor: p.screenBg,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      builder: (context) => AddTaskSheet(
        palette: p,
        onAdd: (task) async {
          try {
            // Save to Firestore, with the time it was created
            final data = taskToMap(task);
            data['createdAt'] = FieldValue.serverTimestamp();
            final doc =
                await _tasksRef.add(data).timeout(const Duration(seconds: 10));

            task.id = doc.id; // use the id Firestore gave it

            if (!mounted) return;
            setState(() {
              tasks.add(task);
            });
          } catch (e) {
            debugPrint('SAVE ERROR: $e');
            if (!mounted) return;
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text('Could not save: $e')),
            );
          }
        },
      ),
    );
  }

  // Returns today's date as text, e.g. "Monday, Nov 23"
  String _todayText() {
    final now = DateTime.now();

    const days = [
      'Monday',
      'Tuesday',
      'Wednesday',
      'Thursday',
      'Friday',
      'Saturday',
      'Sunday',
    ];
    const months = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec',
    ];

    // weekday goes 1 (Monday) to 7 (Sunday), month goes 1 to 12.
    // Lists start at 0, so we subtract 1.
    return '${days[now.weekday - 1]}, ${months[now.month - 1]} ${now.day}';
  }

  @override
  Widget build(BuildContext context) {
    const p = oceanSkyLight;

    // Count the tasks
    final completedCount = tasks.where((task) => task.isCompleted).length;
    final activeCount = tasks.length - completedCount;

    // Progress: 0.0 (nothing done) to 1.0 (everything done)
    final progress = tasks.isEmpty ? 0.0 : completedCount / tasks.length;

    // The tasks to show in the list
    final visibleTasks = filteredTasks;

    return Scaffold(
      backgroundColor: p.screenBg,
      // NEW: the round + button
      floatingActionButton: FloatingActionButton(
        onPressed: openAddSheet,
        backgroundColor: p.primary,
        foregroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
        child: const Icon(Icons.add_rounded, size: 30),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ---------- Header ----------
              Row(
                children: [
                  Container(
                    width: 46,
                    height: 46,
                    decoration: BoxDecoration(
                      color: p.primary,
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Icon(
                      Icons.check_box_outlined,
                      color: p.textMain,
                      size: 24,
                    ),
                  ),
                  const SizedBox(width: 12),

                  // Expanded = take all the free space, so the avatar goes right
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Text(
                              'TO ',
                              style: TextStyle(
                                fontSize: 22,
                                fontWeight: FontWeight.w800,
                                color: p.textMain,
                              ),
                            ),
                            Text(
                              'DO',
                              style: TextStyle(
                                fontSize: 22,
                                fontWeight: FontWeight.w800,
                                color: p.primary,
                              ),
                            ),
                          ],
                        ),
                        Text(
                          _todayText(),
                          style: TextStyle(fontSize: 12, color: p.textMuted),
                        ),
                      ],
                    ),
                  ),

                  // NEW: profile avatar button
                  GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const ProfileScreen(),
                        ),
                      );
                    },
                    child: Container(
                      width: 38,
                      height: 38,
                      decoration: BoxDecoration(
                        color: p.primary,
                        shape: BoxShape.circle,
                        border: Border.all(color: p.textMain, width: 1.5),
                      ),
                      child: Center(
                        child: Text(
                          userInitials,
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w800,
                            color: p.textMain,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 18),

              // ---------- NEW: Progress card ----------

              ProgressCard(progress: progress, palette: p),

              const SizedBox(height: 16),

              // ---------- NEW: Filter buttons ----------
              Row(
                children: [
                  FilterPill(
                    label: 'All (${tasks.length})',
                    isSelected: filter == 'All',
                    palette: p,
                    onTap: () => setState(() => filter = 'All'),
                  ),
                  const SizedBox(width: 8),
                  FilterPill(
                    label: 'Active ($activeCount)',
                    isSelected: filter == 'Active',
                    palette: p,
                    onTap: () => setState(() => filter = 'Active'),
                  ),
                  const SizedBox(width: 8),
                  FilterPill(
                    label: 'Completed ($completedCount)',
                    isSelected: filter == 'Completed',
                    palette: p,
                    onTap: () => setState(() => filter = 'Completed'),
                  ),
                ],
              ),

              const SizedBox(height: 16),

              // ---------- The list of task cards ----------
              Expanded(
                child: isLoading
                    ? const Center(child: CircularProgressIndicator())
                    : visibleTasks.isEmpty
                        ? Center(
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(Icons.inbox_outlined,
                                    size: 48, color: p.textMuted),
                                const SizedBox(height: 12),
                                Text(
                                  tasks.isEmpty
                                      ? 'No tasks yet'
                                      : 'No ${filter.toLowerCase()} tasks',
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w700,
                                    color: p.textMain,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  tasks.isEmpty
                                      ? 'Tap + to add your first task'
                                      : 'Try another filter',
                                  style: TextStyle(
                                      fontSize: 12, color: p.textMuted),
                                ),
                              ],
                            ),
                          )
                        // ----- your existing list, unchanged -----
                        : ListView.builder(
                            padding: const EdgeInsets.only(bottom: 84),
                            itemCount: visibleTasks.length,
                            itemBuilder: (context, index) {
                              final task = visibleTasks[index];
                              return Padding(
                                padding: const EdgeInsets.only(bottom: 12),
                                child: TaskCard(
                                  task: task,
                                  palette: p,
                                  // tick / untick
                                  onToggle: () async {
                                    final newValue = !task.isCompleted;

                                    // 1. change the screen right away
                                    setState(() => task.isCompleted = newValue);

                                    // 2. save it in Firestore
                                    try {
                                      await _tasksRef
                                          .doc(task.id)
                                          .update({'isCompleted': newValue});
                                    } catch (e) {
                                      // saving failed: put it back and tell the user
                                      if (!mounted) return;
                                      setState(
                                          () => task.isCompleted = !newValue);
                                      ScaffoldMessenger.of(context)
                                          .showSnackBar(
                                        const SnackBar(
                                            content: Text(
                                                'Could not update the task')),
                                      );
                                    }
                                  },

                                  // delete
                                  onDelete: () async {
                                    // 1. remove it from the screen right away
                                    setState(() => tasks.remove(task));

                                    // 2. delete it from Firestore
                                    try {
                                      await _tasksRef.doc(task.id).delete();
                                    } catch (e) {
                                      // deleting failed: bring it back and tell the user
                                      if (!mounted) return;
                                      setState(() => tasks.add(task));
                                      ScaffoldMessenger.of(context)
                                          .showSnackBar(
                                        const SnackBar(
                                            content: Text(
                                                'Could not delete the task')),
                                      );
                                    }
                                  },
                                ),
                              );
                            },
                          ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
