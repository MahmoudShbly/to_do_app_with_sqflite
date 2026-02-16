import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:todo_app/shared/components/components.dart';
import 'package:todo_app/shared/constants/constants.dart';
import 'package:todo_app/shared/cubit/app_cubit.dart';

// ignore: must_be_immutable
class HomeLayout extends StatelessWidget {
  var scaffoldKey = GlobalKey<ScaffoldState>();
  var formKey = GlobalKey<FormState>();
  var titleController = TextEditingController();
  var timeController = TextEditingController();
  var dateController = TextEditingController();

  HomeLayout({super.key});
  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AppCubit, AppState>(
      listener: (context, state) {
        if (state is AppInsertIntoDataBaseState) Navigator.pop(context);
      },
      builder: (context, state) {
        AppCubit cubit = AppCubit.get(context);
        return Scaffold(
          key: scaffoldKey,
          appBar: AppBar(
            actions: [
              IconButton(
                onPressed: () {},
                icon: Icon(Icons.brightness_4_outlined),
              ),
            ],
            title: Text('To-Do List', style: titleStyle),
            centerTitle: true,
          ),
          bottomNavigationBar: BottomNavigationBar(
            items: [
              BottomNavigationBarItem(icon: Icon(Icons.task), label: 'Done'),
              BottomNavigationBarItem(icon: Icon(Icons.menu), label: 'Tasks'),
              BottomNavigationBarItem(
                icon: Icon(Icons.archive),
                label: 'Archive',
              ),
            ],
            currentIndex: cubit.currentIndex,
            onTap: (index) {
              cubit.changeIndex(index);
            },
          ),
          body:
              state is AppGetDataLoadingState
                  ? Center(child: CircularProgressIndicator())
                  : cubit.modules[cubit.currentIndex],
          floatingActionButton: FloatingActionButton(
            onPressed: () {
              if (cubit.isBottomSheetShow) {
                if (formKey.currentState!.validate()) {
                  cubit.insertIntoDataBase(
                    title: titleController.text,
                    time: timeController.text,
                    date: dateController.text,
                  );
                }
              } else {
                cubit.changeBottomSheet(isShow: true, icon: Icon(Icons.add));

                scaffoldKey.currentState
                    ?.showBottomSheet(
                      (builder) => Container(
                        color: lightScreen,
                        padding: EdgeInsets.all(20),
                        child: Form(
                          key: formKey,
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              defaultTextField(
                                controller: titleController,
                                type: TextInputType.text,
                                validate: (String? value) {
                                  if (value == null || value.isEmpty) {
                                    return 'title must not be empty';
                                  }
                                  return null;
                                },
                                label: 'Title',
                                preIcon: Icons.text_fields_outlined,
                              ),
                              SizedBox(height: 20),
                              defaultTextField(
                                
                                controller: timeController,
                                type: TextInputType.text,
                                validate: (String? value) {
                                  if (value == null || value.isEmpty) {
                                    return 'time must not be empty';
                                  }
                                  return null;
                                },
                                label: 'Time',
                                preIcon: Icons.watch_later_outlined,
                                tapped: () => selectTime(context),
                                isReadOnly: true,
                              ),
                              SizedBox(height: 20),
                              defaultTextField(
                                controller: dateController,
                                type: TextInputType.text,
                                validate: (String? value) {
                                  if (value == null || value.isEmpty) {
                                    return 'date must not be empty';
                                  }
                                  return null;
                                },
                                label: 'Date',
                                preIcon: Icons.date_range_outlined,
                                isReadOnly: true,
                                tapped: () => selectDate(context),
                              ),
                            ],
                          ),
                        ),
                      ),
                    )
                    .closed
                    .then((_) {
                      timeController.clear();
                      titleController.clear();
                      dateController.clear();
                      cubit.changeBottomSheet(
                        isShow: false,
                        icon: Icon(Icons.edit_outlined),
                      );
                    });
              }
            },

            child: cubit.fabIcon,
          ),
        );
      },
    );
  }

  Future<void> selectTime(BuildContext context) async {
    final TimeOfDay? selectedTime = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );
    if (selectedTime != null) {
      timeController.text = selectedTime.format(context);
    }
  }

  Future<void> selectDate(BuildContext context) async {
    final DateTime? selectedDate = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 365)),
    );
    if (selectedDate != null) {
      dateController.text = DateFormat('yyyy-MM-dd').format(selectedDate);
    }
  }
}
