import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sqflite/sqflite.dart';

import '../../modules/archive_tasks.dart';
import '../../modules/done_tasks.dart';
import '../../modules/tasks.dart';

part 'app_state.dart';

class AppCubit extends Cubit<AppState> {
  AppCubit() : super(AppInitialState());
  static AppCubit get(context) => BlocProvider.of(context);
  var currentIndex = 1;
  late Database database;
  List<Map> task = [];
  List<Map> doneTasks = [];
  List<Map> archiveTasks = [];
  List<Widget> modules = [DoneTasks(), Tasks(), ArchiveTasks()];
  bool isBottomSheetShow = false;
  Icon fabIcon = Icon(Icons.edit_outlined);

  void changeIndex(index) {
    currentIndex = index;
    emit(AppChangeBottomNavBarState());
  }

  Future<void> createDataBase() async {
    database = await openDatabase(
      'tasksss.db',
      version: 1,
      onCreate: (database, version) {
        database.execute(
          'Create Table tasks (id INTEGER PRIMARY KEY AUTOINCREMENT,title TEXT,time TEXT,date TEXT,status TEXT)',
        );
      },
      onOpen: (db) {
        database = db;
        print('database is opened');
        getDataFromDatabase(database);
      },
    );
    emit(AppCreateDataBaseState());
  }

  insertIntoDataBase({
    required String title,
    required String time,
    required String date,
  }) async {
    await database.transaction((action) async {
       action.rawInsert(
        'Insert Into tasks(title,time,date,status) Values (?,?,?,?)',
        [title, time, date, 'new'],
      ).then((onValue){
        emit(AppInsertIntoDataBaseState());
        getDataFromDatabase(database);
      });
    });
  }

  void getDataFromDatabase(database) {
    task = [];
    doneTasks = [];
    archiveTasks = [];
    emit(AppGetDataLoadingState());
    database.rawQuery('SELECT * FROM tasks').then((onValue) {
      for (var action in onValue) {
        if (action['status'] == 'new')
          {task.add(action);}
        else if (action['status'] == 'done')
          {doneTasks.add(action);}
        else
          {archiveTasks.add(action);}
      }
      emit(AppGetDataFromDataBaseState());
    });
  }

  void updateDataInDatabase({required String status, required int id}) {
    database.rawUpdate('UPDATE tasks SET status = ? WHERE id =?', [status, id]).then((onValue){
      getDataFromDatabase(database);
      emit(AppUpdateDataInDataBaseState());
    });

  }
  void deleteDataFromDatabase({required int id}) {
    database.rawDelete('Delete From tasks WHERE id =?', [id]).then((onValue){
      getDataFromDatabase(database);
      emit(AppDeleteDataFromDataBaseState());
    });

  }

  void changeBottomSheet({required bool isShow, required Icon icon}) {
    isBottomSheetShow = isShow;
    fabIcon = icon;


    emit(AppChangeBottomSheetState());
  }
}
