import 'package:todo_proivider/data/data_base.dart';

class TodoModel{
  int? id;
  String title;
  String desc;
  String? createdAt;
  int priority;
  bool? isCompleted;

  TodoModel({
   this.id,
    required this.priority,
    required this.desc,
    required this.title,
    this.createdAt,
    this.isCompleted
  });


  //Model from Map Database se nikalne ke liye
  factory TodoModel.fromMap(Map<String,dynamic> map){
    return TodoModel(
      id: map[DBHelper.todoTableId],
        priority: map[DBHelper.todoTablePriority],
        desc: map[DBHelper.todoTableDesc],
        title: map[DBHelper.todoTableTitle],
        createdAt:map[DBHelper.todoTableCreatedAt],
        isCompleted: map[DBHelper.todoTableCompleted]==1
    );
  }
  // Map to Model Database me bejne ke liye
  Map<String,dynamic> toMap(){
    return {
      DBHelper.todoTableTitle:title,
      DBHelper.todoTableDesc:desc,
      DBHelper.todoTableCreatedAt:createdAt,
      DBHelper.todoTablePriority:priority,
      DBHelper.todoTableCompleted:isCompleted,


    };
  }
}