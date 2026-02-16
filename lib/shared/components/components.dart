import 'package:flutter/material.dart';
import 'package:todo_app/shared/cubit/app_cubit.dart';

import '../constants/constants.dart';

Widget defaultTextField({
  required TextEditingController controller,
  required TextInputType type,
  Function()? tapped,
  required String? Function(String?) validate,
  required String label,
  required IconData preIcon,
  bool isReadOnly = false,
}) {
  return TextFormField(
    readOnly: isReadOnly,
    controller: controller,
    keyboardType: type,
    onTap: tapped,
    validator: validate,
    decoration: InputDecoration(
      labelText: label,
      prefix: Icon(preIcon),
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(20)),
    ),
  );
}

Widget buildTaskItem(Map task, context) {
  return Padding(
    padding: const EdgeInsets.all(20.0),
    child: Dismissible(
      background: Container(
        color: Colors.red,
        child: Icon(Icons.delete, color: lightScreen, size: 30),
      ),
      key: Key(task['id'].toString()),
      child: Row(
        spacing: 20,
        children: [
          CircleAvatar(
            radius: 35,
            child: Center(child: Text('${task['time']}')),
          ),
          Expanded(
            child: Column(
              spacing: 5,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text('${task['title']}', style: textStyle),
                Text(
                  '${task['date']}',
                  style: TextStyle(color: Colors.grey[600]),
                ),
              ],
            ),
          ),
          IconButton(
            onPressed: () {
              AppCubit.get(
                context,
              ).updateDataInDatabase(status: 'done', id: task['id']);
            },
            icon: Icon(Icons.check_box, color: Colors.green),
          ),
          IconButton(
            onPressed: () {
              AppCubit.get(
                context,
              ).updateDataInDatabase(status: 'archive', id: task['id']);
            },
            icon: Icon(Icons.archive, color: Colors.black45),
          ),
        ],
      ),
      onDismissed: (direction) {
        AppCubit.get(context).deleteDataFromDatabase(id: task['id']);
      },
    ),
  );
}

void navegateTo({required BuildContext context, required Widget screen}) {
  Navigator.pushReplacement(
    context,
    MaterialPageRoute(builder: (context) => screen),
  );
}
