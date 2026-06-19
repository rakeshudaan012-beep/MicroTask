import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:todo_proivider/data/data_base.dart';
import 'package:todo_proivider/screen/home_page.dart';
import 'package:todo_proivider/provider/todo_provider.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (context) => TodoProvider(dbHelper: DBHelper.getInstance()),
      child: MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: Homepage());
  }
}
