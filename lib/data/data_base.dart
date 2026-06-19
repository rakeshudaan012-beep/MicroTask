import 'dart:io';

import 'package:path/path.dart';
import 'package:path_provider/path_provider.dart';
import 'package:sqflite/sqflite.dart';
import 'package:todo_proivider/data/model/todo_model.dart';

class DBHelper {
  DBHelper._();

  static DBHelper getInstance() => DBHelper._();

  Database? mDb;

  static const String todoTableName = 'todo';
  static const String todoTableId = 'todo_id';
  static const String todoTableTitle = 'todo_title';
  static const String todoTableDesc = 'todo_desc';
  static const String todoTableCreatedAt = 'todo_created_at';
  static const String todoTablePriority = 'todo_priority';
  static const String todoTableCompleted = 'todo_completed';

  Future<Database> initDb() async {
    mDb ??= await openDb();
    return mDb!;
  }

  Future<Database> openDb() async {
    Directory docDir = await getApplicationDocumentsDirectory();

    String dbPath = join(docDir.path, 'todoDB,db');

    return await openDatabase(
      dbPath,
      version: 1,
      onCreate: (db, version) async {
        await db.execute(
          "CREATE TABLE $todoTableName ($todoTableId integer primary key autoincrement,  $todoTableTitle text, $todoTableDesc text, $todoTableCreatedAt text, $todoTablePriority integer ,$todoTableCompleted integer)",
        );
      },
    );
  }

  Future<bool> addTodo({
    required TodoModel newTodo,
    /*required String title,
    required String desc,
    int? priority,*/
  }) async {
    var db = await initDb();

    int rowEffected = await db.insert(todoTableName, newTodo.toMap());
    print('Data Base Added ${newTodo.toMap()}');

    return rowEffected > 0;
    /*int rowEffected = await db.insert(todoTableName, {
      todoTableTitle: title,
      todoTableDesc: desc,
      todoTableCratedAt: DateTime.now().millisecondsSinceEpoch,
      todoTableCompleted: todoTableCompleted,
      todoTablePriority: priority ?? 3,
    });
    return rowEffected > 0;*/
  }

  Future<List<TodoModel>> fetchTodo() async {
    var db = await initDb();

    List<TodoModel> mTodos = [];
    List<Map<String, dynamic>> allTodo = await db.query(todoTableName);
    print(allTodo);
    for (int i = 0; i <= allTodo.length - 1; i++) {
      TodoModel eachTodo = TodoModel.fromMap(allTodo[i]);
      mTodos.add(eachTodo);
    }
    return mTodos;
  }

  Future<bool> completedTodo({required bool completed, required int id}) async {
    var db = await initDb();

    int rowEffected = await db.update(
      todoTableName,
      {todoTableCompleted: completed ? 1 : 0},
      where: "$todoTableId = ?",
      whereArgs: ['$id'],
    );

    return rowEffected > 0;
  }

  Future<bool> deletedTodo({required int id}) async {
    var db = await initDb();
    int rowEffected = await db.delete(
      todoTableName,
      where: '$todoTableId = ?',
      whereArgs: ['$id'],
    );

    return rowEffected > 0;
  }
}
