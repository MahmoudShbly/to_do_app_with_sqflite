import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:todo_app/shared/cubit/app_cubit.dart';

import '../shared/components/components.dart';


class Tasks extends StatelessWidget {
  const Tasks({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AppCubit, AppState>(
        listener: (context, state) {
          // TODO: implement listener
        },
      builder: (context, state) {
        final tasks = AppCubit.get(context).task;
        return tasks.isEmpty
            ? Center(child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.menu,color: Colors.grey,size: 100,),
            Text('No tasks yet.',style: TextStyle(color: Colors.grey),),
          ],
        ))
            : ListView.separated(
          itemBuilder: (context, index) =>
              buildTaskItem(tasks[index], context),
          separatorBuilder: (context, index) => Container(
            width: double.infinity,
            height: 1,
            color: Colors.grey[300],
          ),
          itemCount: tasks.length,
        );
      },
    );
  }
}
