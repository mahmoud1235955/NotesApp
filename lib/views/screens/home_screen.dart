import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:todo_app/constants/color.dart';
import 'package:todo_app/constants/strings.dart';
import 'package:todo_app/extensions/extensions.dart';
import 'package:todo_app/models/todo_model.dart';
import 'package:todo_app/views/widgets/todo_widget.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // List<TodoModel> todos = [TodoModel(1, title: "title 1", subtitle: "subtitle 1", description: "description 1",status: false),
  List<TodoModel> todos = [
    TodoModel(
      1,
      title: "title 1",
      subtitle: "subtitle 1",
      description: "description 1",
      status: false,
    ),
    TodoModel(
      2,
      title: "title 2",
      subtitle: "subtitle 2",
      description: "description 2",
      status: true,
    ),
    TodoModel(
      3,
      title: "title 3",
      subtitle: "subtitle 3",
      description: "description 3",
      status: false,
    ),
    // Add more TodoModel instances as needed
  ];
  List<String> categories = ["All", "Done", "NotDone"];
  String currentCategory = "All";
  @override
  Widget build(BuildContext context) {
    List<TodoModel> donetodo =
        todos.where((TodoModel todo) => todo.status).toList();
    List<TodoModel> notdonetodo =
        todos.where((TodoModel todo) => !todo.status).toList();
    return Scaffold(
      appBar: AppBar(
        backgroundColor: appColor.darkBlueColor,
        foregroundColor: appColor.whiteColor,
        surfaceTintColor: appColor.darkBlueColor,
        title: Column(
          children: [Text(AppStrings.appName), Text(AppStrings.appSlogan)],
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Row(children: []),
            ListView.separated(
              physics: const NeverScrollableScrollPhysics(),
              shrinkWrap: true,
              itemBuilder: (_, int index) {
                TodoModel todo =
                    currentCategory == categories[0]
                        ? todos[index]
                        : currentCategory == categories[1]
                        ? donetodo[index]
                        : notdonetodo[index];
                return TodoWidget(todo: todo);
              },
              separatorBuilder: (_,_) {
                return 10.gap;
              },
              itemCount:
                  currentCategory == categories[0]
                      ? todos.length
                      : currentCategory == categories[1]
                      ? donetodo.length
                      : notdonetodo.length,
            ),
          ],
        ),
      ),
      floatingActionButton: Container(
        padding: EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: appColor.whiteColor,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Icon(Icons.add),
      ),
    );
  }
}
