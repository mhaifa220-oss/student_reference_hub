import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/app_provider.dart';

class NotesScreen extends StatelessWidget {
  const NotesScreen({super.key}); // إضافة Key للأداء

  @override
  Widget build(BuildContext context) {
    // استخدام watch لضمان تحديث الواجهة عند الإضافة أو الحذف
    final p = context.watch<AppProvider>();
    final cC = TextEditingController(); // سنستخدم محرر واحد للمحتوى فقط

    return Scaffold(
      appBar: AppBar(title: const Text("ملاحظاتي")),
      body: p.notes.isEmpty
          ? const Center(child: Text("لا توجد ملاحظات حالياً"))
          : ListView.builder(
        padding: const EdgeInsets.all(10),
        itemCount: p.notes.length,
        itemBuilder: (c, i) => Card(
          child: ListTile(
            // تم استبدال title بـ content لأن الموديل يعتمد content
            title: Text(
                p.notes[i].content,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(fontWeight: FontWeight.bold)
            ),
            subtitle: Text(p.notes[i].date.toString().substring(0, 16)), // عرض التاريخ
            trailing: IconButton(
                icon: const Icon(Icons.delete, color: Colors.red),
                onPressed: () => p.deleteItem('notes', p.notes[i].id) // حذف ! لأن id مؤكد الوجود
            ),
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showAddNote(context, p, cC),
        child: const Icon(Icons.note_add),
      ),
    );
  }

  void _showAddNote(BuildContext context, AppProvider p, TextEditingController cC) {
    showDialog(
        context: context,
        builder: (ctx) => AlertDialog(
          title: const Text("ملاحظة جديدة"),
          content: TextField(
              controller: cC,
              decoration: const InputDecoration(hintText: "اكتب ملاحظتك هنا..."),
              maxLines: 3
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(ctx), child: const Text("إلغاء")),
            ElevatedButton(
                onPressed: () {
                  if (cC.text.isNotEmpty) {
                    p.addNote(cC.text); // نرسل النص فقط كما هو معرّف في البروفايدر
                    Navigator.pop(ctx);
                    cC.clear();
                  }
                },
                child: const Text("حفظ")
            )
          ],
        )
    );
  }
}