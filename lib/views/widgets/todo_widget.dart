import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:todo_app/constants/color.dart';
import 'package:todo_app/models/todo_model.dart';

class TodoWidget extends StatelessWidget {
  final TodoModel todo;
  const TodoWidget({super.key, required this.todo});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(10),
      decoration: BoxDecoration(
        border: Border.all(color: appColor.whiteColor),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                flex: 0,
                child: CircleAvatar(
                  radius: 20,
                  child:
                      todo.status
                          ? Icon(Icons.check_circle, color: appColor.whiteColor)
                          : Icon(Icons.cancel, color: appColor.whiteColor),
                  backgroundColor:
                      todo.status ? appColor.greenColor : appColor.redColor,
                ),
              ),
              SizedBox(
                height: 40,
                child: VerticalDivider(
                  color: appColor.whiteColor,
                  thickness: 1,
                  indent: 10,
                  endIndent: 10,
                ),
              ),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,

                  children: [
                    Text(
                      todo.title,
                      style: TextStyle(color: appColor.whiteColor),
                    ),
                    Text(
                      todo.description,
                      style: TextStyle(color: appColor.whiteColor),
                    ),
                  ],
                ),
              ),
              Expanded(
                flex: 0,
                child: Row(
                  children: [
                    IconButton(
                      onPressed: () {},
                      icon: Icon(Icons.edit, color: appColor.whiteColor),
                    ),
                    IconButton(onPressed: () {}, icon: Icon(Icons.delete)),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
