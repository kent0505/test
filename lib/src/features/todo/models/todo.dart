final class Todo {
  Todo({
    this.id = 0,
    required this.title,
  });

  int id;
  String title;

  Map<String, dynamic> toMap() {
    return {
      'title': title,
    };
  }

  factory Todo.fromMap(Map<String, dynamic> map) {
    return Todo(
      id: map['id'],
      title: map['title'],
    );
  }

  static const table = 'Todo';
  static const create = '''
    CREATE TABLE IF NOT EXISTS $table (
      id INTEGER PRIMARY KEY AUTOINCREMENT,
      title TEXT
    )
    ''';
}

enum TodoEnum {
  sms(asset: 'aaa'),
  phone(asset: 'bbb'),
  email(asset: 'ccc');

  const TodoEnum({
    required this.asset,
  });

  final String asset;
}
