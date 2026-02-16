import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../shared/components/components.dart';
import '../shared/cubit/app_cubit.dart';

class ArchiveTasks extends StatelessWidget {
  const ArchiveTasks({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AppCubit, AppState>(
      listener: (context, state) {
        // TODO: implement listener
      },
      builder: (context, state) {
        final archiveTasks = AppCubit.get(context).archiveTasks;
        return archiveTasks.isEmpty
            ? Center(child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.menu,color: Colors.grey,size: 100,),
            Text('No archived tasks yet.',style: TextStyle(color: Colors.grey),),
          ],
        ))
            : ListView.separated(
          itemBuilder: (context, index) =>
              buildTaskItem(archiveTasks[index], context),
          separatorBuilder: (context, index) => Container(
            width: double.infinity,
            height: 1,
            color: Colors.grey[300],
          ),
          itemCount: archiveTasks.length,
        );
      },
    );
  }
}
