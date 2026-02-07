import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/app_provider.dart';
import '../models/task_model.dart'; // تم تغيير المسار للموديل الموحد

class TasksScreen extends StatelessWidget {
  const TasksScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // استخدمنا watch ليحدث القائمة فوراً عند تغيير حالة أي مهمة
    final p = context.watch<AppProvider>();
    final controller = TextEditingController();

    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          title: const Text("إدارة المهام"),
          centerTitle: true,
          bottom: const TabBar(
            tabs: [
              Tab(text: "الكل"),
              Tab(text: "معلقة"),
              Tab(text: "مكتملة"),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            _buildList(p.tasks, p),
            _buildList(p.tasks.where((t) => !t.isDone).toList(), p), // تغيير لـ isDone
            _buildList(p.tasks.where((t) => t.isDone).toList(), p),  // تغيير لـ isDone
          ],
        ),
        floatingActionButton: FloatingActionButton(
          onPressed: () => _showAddTask(context, p, controller),
          child: const Icon(Icons.add),
        ),
      ),
    );
  }

  Widget _buildList(List<TaskModel> list, AppProvider p) {
    return list.isEmpty
        ? const Center(child: Text("لا توجد مهام حالياً"))
        : ListView.builder(
      itemCount: list.length,
      itemBuilder: (c, i) {
        final task = list[i];
        return ListTile(
          leading: Checkbox(
            value: task.isDone, // تغيير لـ isDone
            onChanged: (v) => p.toggleTaskStatus(task.id), // نرسل الـ id فقط
          ),
          title: Text(
            task.title,
            style: TextStyle(
              decoration: task.isDone ? TextDecoration.lineThrough : null,
            ),
          ),
          trailing: IconButton(
            icon: const Icon(Icons.delete_outline, color: Colors.red),
            onPressed: () => p.deleteItem('tasks', task.id), // حذف علامة ! لأن الـ id مؤكد
          ),
        );
      },
    );
  }

  void _showAddTask(BuildContext context, AppProvider p, TextEditingController controller) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text("مهمة جديدة"),
        content: TextField(
          controller: controller,
          autofocus: true,
          decoration: const InputDecoration(hintText: "اكتب المهمة هنا..."),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text("إلغاء"),
          ),
          ElevatedButton(
            onPressed: () {
              if (controller.text.isNotEmpty) {
                p.addTask(controller.text);
                controller.clear();
                Navigator.pop(ctx);
              }
            },
            child: const Text("إضافة"),
          ),
        ],
      ),
    );
  }
}