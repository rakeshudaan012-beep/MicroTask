import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:todo_proivider/data/model/todo_model.dart';
import 'package:todo_proivider/provider/todo_provider.dart';

class AddTodoPage extends StatefulWidget {
  const AddTodoPage({super.key});

  @override
  State<AddTodoPage> createState() => _AddTodoPageState();
}

class _AddTodoPageState extends State<AddTodoPage> {
  TextEditingController titleController = TextEditingController();
  TextEditingController descController = TextEditingController();

  List<String> priority = ['Low', 'Medium', 'High'];
  String selectedPriority = 'High';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Add Todo'),
        backgroundColor: Colors.amber,
        foregroundColor: Colors.white,
        centerTitle: true,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(11.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'Add New Todo',
                  style: TextStyle(fontSize: 25, color: Colors.grey),
                ),
              ),
              TextField(
                controller: titleController,
                decoration: InputDecoration(
                  hintText: 'Enter your title..',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(50),
                  ),
                ),
              ),
              SizedBox(height: 11),
              TextField(
                controller: descController,
                decoration: InputDecoration(
                  hintText: 'Enter your desc..',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(50),
                  ),
                ),
              ),
              SizedBox(height: 11),
              Text(
                'Select Priority',
                style: TextStyle(fontSize: 20, color: Colors.grey),
              ),
              StatefulBuilder(
                builder: (context, ss) {
                  return Row(
                    children: priority.map((e) {
                      return RadioMenuButton(
                        value: e,
                        groupValue: selectedPriority,
                        onChanged: (value) {
                          selectedPriority = value!;

                          ss(() {});
                        },
                        child: Text(e),
                      );
                    }).toList(),
                  );
                },
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  TextButton(
                    onPressed: () async {
                      //DBHelper dbHelper = DBHelper.getInstance();
                      int priority = 3;
                      if (selectedPriority == 'Low') {
                        priority = 1;
                      } else if (selectedPriority == 'Medium') {
                        priority = 2;
                      }
                      context.read<TodoProvider>().addTodo(newTodo: TodoModel(
                          priority: priority,
                          desc: descController.text,
                          title: titleController.text,
                      ));
                      print(titleController.text);
                      print(descController.text);
                      print(priority);
                      /*context.read<TodoProvider>().addTodo(
                        title: titleController.text,
                        desc: descController.text,
                        priority: priority,
                      );*/
                      Navigator.pop(context);
                      /*bool isAdded =await dbHelper.addTodo(
                        title: titleController.text,
                        priority: priority,
                        desc: descController.text
                    );

                    if(isAdded){
                      Navigator.pop(context);
                    }*/
                    },
                    child: Text('Save'),
                  ),
                  SizedBox(width: 11),
                  TextButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    child: Text('Cancel'),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
