import 'dart:convert';

class Task {
  String title;
  bool isDone;
  Task({required this.title, this.isDone = false});

  Map<String, dynamic> tomap() {
    return {'title': title, 'isDone': isDone};
  }

  factory Task.fromMap(Map<String, dynamic> map) {
    return Task(title: map['title'], isDone: map['isDone'] ?? false);
  }
}

void main() {
  Task t = Task(title: 'assignmet', isDone: true);
  var data = jsonEncode(t.tomap());
  Task t2 = Task.fromMap(jsonDecode(data));
  print(data);
  print(t2);
}
