part of 'app_cubit.dart';

@immutable
sealed class AppState {}

final class AppInitialState extends AppState {}
class AppChangeBottomNavBarState extends AppState{}
class AppCreateDataBaseState extends AppState{}
class AppInsertIntoDataBaseState extends AppState{}
class AppGetDataFromDataBaseState extends AppState{}
class AppGetDataLoadingState extends AppState{}

class AppUpdateDataInDataBaseState extends AppState{}
class AppDeleteDataFromDataBaseState extends AppState{}

class AppChangeBottomSheetState extends AppState{}
