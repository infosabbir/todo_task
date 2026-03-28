import 'package:hive_ce/hive.dart';

part 'todo.g.dart';

@HiveType(typeId: 0)
class Todo extends HiveObject {
  @HiveField(0)
  String title;

  @HiveField(1)
  bool isCompleted;

  @HiveField(2)
  DateTime createdAt;

  Todo({
    required this.title,
    this.isCompleted = false,
    required this.createdAt,
  });
}
