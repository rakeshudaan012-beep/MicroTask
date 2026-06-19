import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:todo_proivider/data/model/todo_model.dart';
import 'package:todo_proivider/screen/add_todo_page.dart';
import 'package:todo_proivider/data/data_base.dart';
import 'package:todo_proivider/provider/todo_provider.dart';

class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {
  DBHelper? dbHelper;
  TextEditingController titleController = TextEditingController();
  List<TodoModel> allTodo = [];
  /*List<Map<String, dynamic>> allTodo = [];*/

  @override
  void initState() {
    super.initState();
    context.read<TodoProvider>().fetchTodo();
    //getTodo();
  }

  /*getTodo() async {
    dbHelper = DBHelper.getInstance();
    allTodo = await dbHelper!.fetchTodo();
    setState(() {});
  }*/

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Todo App'),
        centerTitle: true,
        foregroundColor: Colors.white,
        backgroundColor: Colors.amber,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
          child: Consumer<TodoProvider>(
            builder: (_, provider, child) {
              allTodo = provider.allTodo;
              return Stack(
                children: [
                  allTodo.isNotEmpty
                      ? ListView.builder(
                          itemCount: allTodo.length,
                          itemBuilder: (_, index) {
                            return Card(
                              child: ListTile(
                                leading: Checkbox(
                                  value:
                                      allTodo[index].isCompleted,
                                  onChanged: (value) async {
                                    context.read<TodoProvider>().completedTodo(
                                      completed: value!,
                                      id: allTodo[index].id!,
                                    );
                                    /*bool checkUpdate = await dbHelper!
                                    .completedTodo(
                                      completed: value!,
                                      id: allTodo[index][DBHelper.todoTableId],
                                    );
                                if (checkUpdate) {
                                  getTodo();
                                } else {
                                  print('Something went wrong!');
                                }*/
                                  },
                                ),
                                title: Text(
                                  allTodo[index].title,
                                  style: TextStyle(
                                    decoration:
                                        allTodo[index].isCompleted!
                                        ? TextDecoration.lineThrough
                                        : TextDecoration.none,
                                    decorationThickness: 2,
                                  ),
                                ),
                                subtitle: Text(
                                  allTodo[index].desc,
                                  style: TextStyle(
                                    decoration:
                                        allTodo[index].isCompleted!
                                        ? TextDecoration.lineThrough
                                        : TextDecoration.none,
                                    decorationThickness: 2,
                                  ),
                                ),
                                trailing: IconButton(
                                  onPressed: () async {
                                    context.read<TodoProvider>().deletedTodo(
                                      id: allTodo[index].id!
                                      //id: allTodo[index][DBHelper.todoTableId],
                                    );
                                    /*bool todoDeleted = await dbHelper!.deletedTodo(
                                  id: allTodo[index][DBHelper.todoTableId],
                                );
                                if (todoDeleted) {
                                  getTodo();
                                }*/
                                  },
                                  icon: Icon(
                                    Icons.delete,
                                    color: Colors.red,
                                    size: 25,
                                  ),
                                ),
                              ),
                            );
                          },
                        )
                      : Center(child: Text('No todo Fount!!')),

                  SizedBox(height: 11),

                  Align(
                    alignment: Alignment.bottomCenter,
                    child: Padding(
                      padding: const EdgeInsets.only(
                        right: 11,
                        left: 11,
                        bottom: 40,
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: TextField(
                              controller: titleController,
                              decoration: InputDecoration(
                                hintText: 'Enter your todo',
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(11),
                                ),
                              ),
                            ),
                          ),
                          SizedBox(width: 11),
                          FloatingActionButton(
                            foregroundColor: Colors.white,
                            backgroundColor: Colors.amber,
                            shape: CircleBorder(),
                            onPressed: () async {
                              /*
                          bool addedTodo = await dbHelper!.addTodo(
                            title: titleController.text,
                            desc: 'Desc',
                          );
                          if (addedTodo) {
                            titleController.clear();
                            getTodo();
                            print('added todo');
                          } else {
                            print('todo not added');
                          }*/

                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => AddTodoPage(),
                                ),
                              );
                            },
                            child: Icon(Icons.add),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
