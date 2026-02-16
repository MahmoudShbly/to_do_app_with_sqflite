import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:todo_app/modules/splash_screen.dart';
import 'package:todo_app/shared/bloc_observer.dart';
import 'package:todo_app/shared/constants/constants.dart';
import 'package:todo_app/shared/cubit/app_cubit.dart';

void main() {
  Bloc.observer = MyBlocObserver();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => AppCubit()..createDataBase(),
      child: MaterialApp(
        home: SplashScreen(),
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          primaryColorLight: Colors.blueAccent,
          scaffoldBackgroundColor: lightScreen,
          bottomNavigationBarTheme: BottomNavigationBarThemeData(
            backgroundColor: lightScreen,
            selectedIconTheme: IconThemeData(size: 28),
            // selectedLabelStyle: TextStyle(color: Colors.blueAccent),
            selectedItemColor: Colors.blueAccent 
          ),
          appBarTheme: AppBarTheme(
            backgroundColor:lightScreen,
          ),
          floatingActionButtonTheme: FloatingActionButtonThemeData(backgroundColor:lightScreen)
        ),
        darkTheme: ThemeData(
          scaffoldBackgroundColor: const Color.fromARGB(111, 0, 0, 0),
          appBarTheme: AppBarTheme(
            backgroundColor: const Color.fromARGB(40, 0, 0, 0),
            titleTextStyle: TextStyle(color: lightScreen)
          ),
          bottomNavigationBarTheme: BottomNavigationBarThemeData(
            backgroundColor:const Color.fromARGB(40, 0, 0, 0),
            selectedItemColor: lightScreen
             ),
             floatingActionButtonTheme:FloatingActionButtonThemeData(
              backgroundColor: lightScreen,
             ),
             bottomSheetTheme: BottomSheetThemeData(backgroundColor: const Color.fromARGB(40, 0, 0, 0),)

        ),
        themeMode:ThemeMode.light,
      ),
    );
  }
}
