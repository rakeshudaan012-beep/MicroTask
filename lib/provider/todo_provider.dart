import 'package:flutter/material.dart';
import 'package:todo_proivider/data/data_base.dart';
import 'package:todo_proivider/data/model/todo_model.dart';

class TodoProvider extends ChangeNotifier{
  DBHelper dbHelper;
  TodoProvider({required this.dbHelper});

  List<TodoModel> allTodo=[];

  List<TodoModel> getAllTodo()=>allTodo;

  addTodo({required TodoModel newTodo})async{
    bool isAdded =await dbHelper.addTodo(newTodo: newTodo);
    print('Provider Added $isAdded');

    if(isAdded){
      allTodo=await dbHelper.fetchTodo();
      notifyListeners();
      print('provider fetch ${allTodo.length}');
    }
  }

  fetchTodo()async{
    allTodo=await dbHelper.fetchTodo();
    notifyListeners();
  }

  completedTodo({required bool completed,required int id})async{
   bool isAdded =await dbHelper.completedTodo(completed: completed, id: id);
   if(isAdded){
     allTodo=await dbHelper.fetchTodo();
     notifyListeners();
   }
  }

  deletedTodo({required int id})async{
    bool isAdded=await dbHelper.deletedTodo(id: id);
    if(isAdded){
      allTodo=await dbHelper.fetchTodo();
      notifyListeners();
    }
  }
}