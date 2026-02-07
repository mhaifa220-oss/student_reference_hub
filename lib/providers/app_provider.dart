import 'dart:io';
import 'package:flutter/material.dart';
import '../models/task_model.dart';
import '../models/note_model.dart';
import '../models/reference_model.dart';

class AppProvider extends ChangeNotifier {
  bool isArabic = true;
  bool isDark = false;
  File? profileImage;
  String userName = "مستخدم جديد";

  List<TaskModel> tasks = [];
  List<NoteModel> notes = [];
  List<ReferenceModel> refs = [];

  void toggleLanguage() { isArabic = !isArabic; notifyListeners(); }
  void toggleTheme() { isDark = !isDark; notifyListeners(); }

  // إدارة المهام
  void addTask(String t) {
    tasks.add(TaskModel(id: DateTime.now().millisecondsSinceEpoch, title: t));
    notifyListeners();
  }

  void toggleTaskStatus(int id) {
    final i = tasks.indexWhere((t) => t.id == id);
    if (i != -1) {
      tasks[i].isDone = !tasks[i].isDone;
      notifyListeners();
    }
  }

  // إدارة الملاحظات والمراجع
  void addNote(String c) {
    notes.add(NoteModel(id: DateTime.now().millisecondsSinceEpoch, content: c, date: DateTime.now()));
    notifyListeners();
  }

  void addReference(String title, String author, String link) {
    refs.add(ReferenceModel(id: DateTime.now().millisecondsSinceEpoch, title: title, author: author, link: link));
    notifyListeners();
  }

  void deleteItem(String type, int id) {
    if (type == 'tasks') tasks.removeWhere((e) => e.id == id);
    if (type == 'notes') notes.removeWhere((e) => e.id == id);
    if (type == 'refs') refs.removeWhere((e) => e.id == id);
    notifyListeners();
  }
}