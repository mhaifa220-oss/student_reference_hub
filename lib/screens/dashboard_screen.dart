import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/app_provider.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key}); // إضافة الـ Key لتحسين الأداء وتجنب الـ Warnings

  @override
  Widget build(BuildContext context) {
    // استخدام context.watch أفضل لتحديث الواجهة تلقائياً
    final p = context.watch<AppProvider>();

    int total = p.tasks.length;
    // تم تغيير isCompleted إلى isDone لتطابق الموديل الموحد
    int done = p.tasks.where((t) => t.isDone).length;
    double percent = total == 0 ? 0 : done / total;

    return Directionality(
      textDirection: p.isArabic ? TextDirection.rtl : TextDirection.ltr,
      child: Scaffold(
        appBar: AppBar(
          title: Text(p.isArabic ? "لوحة الإنجاز" : "Achievement Board"),
          centerTitle: true,
        ),
        body: SingleChildScrollView( // لتجنب مشاكل الشاشات الصغيرة
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const SizedBox(height: 20),
                Stack(
                    alignment: Alignment.center,
                    children: [
                      SizedBox(
                          width: 200,
                          height: 200,
                          child: CircularProgressIndicator(
                            value: percent,
                            strokeWidth: 15,
                            backgroundColor: Colors.grey[200],
                          )
                      ),
                      Text(
                          "${(percent * 100).toInt()}%",
                          style: const TextStyle(fontSize: 40, fontWeight: FontWeight.bold)
                      ),
                    ]
                ),
                const SizedBox(height: 40),
                _statTile(p.isArabic ? "إجمالي المهام" : "Total Tasks", total.toString(), Colors.blue),
                _statTile(p.isArabic ? "المهام المنجزة" : "Completed Tasks", done.toString(), Colors.green),
                _statTile(p.isArabic ? "الملاحظات" : "Notes", p.notes.length.toString(), Colors.orange),
                _statTile(p.isArabic ? "المراجع" : "References", p.refs.length.toString(), Colors.red),
                const SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _statTile(String t, String v, Color c) => Card(
    margin: const EdgeInsets.symmetric(horizontal: 40, vertical: 5),
    child: ListTile(
        title: Text(t),
        trailing: Text(
            v,
            style: TextStyle(fontSize: 20, color: c, fontWeight: FontWeight.bold)
        )
    ),
  );
}