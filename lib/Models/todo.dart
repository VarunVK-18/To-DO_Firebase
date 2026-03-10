class Todo {
  String? id;
  String title;
  String? description;
  bool isDone;
  String uid;

  Todo({
    this.id,
    required this.title,
    this.description,
    this.isDone = false,
    required this.uid,
  });

  Map<String, dynamic> toMap() {
    return {
      'title': title,
      'description': description ?? '',
      'isDone': isDone,
      'uid': uid,
    };
  }

  factory Todo.fromMap(String id, Map<dynamic, dynamic> map, {required String uid}) {
    return Todo(
      id: id,
      title: map['title'] ?? '',
      description: map['description'] ?? '',
      isDone: map['isDone'] ?? false,
      uid: uid,
    );
  }
}