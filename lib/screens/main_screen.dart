import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/app_provider.dart';
import 'tasks_screen.dart';
import 'notes_screen.dart';
import 'tools_screen.dart';
import 'dashboard_screen.dart';
import 'settings_screen.dart';
import 'reference_screen.dart';
class MainScreen extends StatelessWidget {
  const MainScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<AppProvider>(context);
    return Scaffold(
      appBar: AppBar(
        title: const Text("Student Hub"),
        centerTitle: false,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.translate),
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text("تم تغيير اللغة (قيد التطوير)")),
              );
            },
          ),
          IconButton(
            icon: Icon(provider.isDark ? Icons.light_mode : Icons.dark_mode),
            onPressed: () {
              provider.toggleTheme();
            },
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: GridView.count(
        crossAxisCount: 2,
        padding: const EdgeInsets.all(20),
        crossAxisSpacing: 15,
        mainAxisSpacing: 15,
        children: [
          _menuItem(context, "المهام", Icons.task_alt, Colors.blue, TasksScreen()),
          _menuItem(context, "الملاحظات", Icons.edit_note, Colors.orange, NotesScreen()),
          _menuItem(context, "الأدوات", Icons.calculate, Colors.green, ToolsScreen()),
          _menuItem(context, "الإحصائيات", Icons.analytics, Colors.purple, DashboardScreen()),
          _menuItem(context, "المراجع", Icons.library_books, Colors.red, ReferenceScreen()),
          _menuItem(context, "الإعدادات", Icons.settings, Colors.grey, SettingScreen()),
        ],
      ),
    );
  }
  Widget _menuItem(BuildContext context, String title, IconData icon, Color color, Widget page) {
    return InkWell(
      onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => page)),
      borderRadius: BorderRadius.circular(20),
      child: Card(
        elevation: 4,
        shadowColor: color.withOpacity(0.2),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 50, color: color),
            const SizedBox(height: 10),
            Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
          ],
        ),
      ),
    );
  }
}