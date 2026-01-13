import '../database/database_helper.dart';
import '../models/diary.dart';
import '../models/todo.dart';

class DiaryRepository {
  final DatabaseHelper _dbHelper = DatabaseHelper();

  Future<void> saveDiaryWithTodos(Diary diary, List<String> todoTasks) async {
    final db = await _dbHelper.database;

    await db.transaction((txn) async {
      int diaryId = await txn.insert('diaries', diary.toMap());

      for (String task in todoTasks) {
        Todo todo = Todo(diaryId: diaryId, task: task);
        await txn.insert('todos', todo.toMap());
      }
    });
  }
}