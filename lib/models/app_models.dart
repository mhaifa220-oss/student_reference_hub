class TaskModel {
  int? id; String title; bool isCompleted;
  TaskModel({this.id, required this.title, this.isCompleted = false});
  Map<String, dynamic> toMap() => {'id': id, 'title': title, 'isCompleted': isCompleted ? 1 : 0};
  factory TaskModel.fromMap(Map<String, dynamic> m) => TaskModel(
      id: m['id'], title: m['title'], isCompleted: m['isCompleted'] == 1);
}
class NoteModel {
  int? id; String title; String content; String date;
  NoteModel({this.id, required this.title, required this.content, required this.date});
  Map<String, dynamic> toMap() => {'id': id, 'title': title, 'content': content, 'date': date};
  factory NoteModel.fromMap(Map<String, dynamic> m) => NoteModel(
      id: m['id'], title: m['title'], content: m['content'], date: m['date']);
}