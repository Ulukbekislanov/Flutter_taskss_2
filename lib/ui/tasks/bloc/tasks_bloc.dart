import 'package:bloc/bloc.dart';
import 'package:flutter_application_19/data/models/tasks_model.dart';
import 'package:flutter_application_19/data/tasks_api_server.dart';
import 'package:talker_flutter/talker_flutter.dart';

part 'tasks_event.dart';
part 'tasks_state.dart';

class TasksBloc extends Bloc<TasksEvent, TasksState> {
  final TasksApiServer apiService = TasksApiServer();

  TasksBloc() : super(TasksInitial()) {
    on<GetTasksEvent>((event, emit) async {
      try {
        emit(LoadingTasksState());

        final List<TasksModel> tasks = await apiService.getTasks();

        emit(LoadedTasksState(listTasks: tasks));
      } catch (error, stackTrace) {
        Talker().handle(error, stackTrace);
        emit(ErrorTasksState());
      }
    });
  }
}