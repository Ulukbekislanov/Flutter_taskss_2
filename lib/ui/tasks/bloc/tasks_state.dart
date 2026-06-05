part of 'tasks_bloc.dart';

sealed class TasksState {}

class TasksInitial extends TasksState {}

class LoadingTasksState extends TasksState {}

class LoadedTasksState extends TasksState {
  final List<TasksModel> listTasks;

  LoadedTasksState({required this.listTasks});
}

class ErrorTasksState extends TasksState {}