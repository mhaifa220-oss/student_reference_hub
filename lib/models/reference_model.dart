class ReferenceModel {
  int? id; String title; String author; String link;
  ReferenceModel({this.id, required this.title, required this.author, required this.link});

  Map<String, dynamic> toMap() => {'id': id, 'title': title, 'author': author, 'link': link};
  factory ReferenceModel.fromMap(Map<String, dynamic> m) => ReferenceModel(
      id: m['id'], title: m['title'], author: m['author'], link: m['link']);
}