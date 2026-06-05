import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_application_19/ui/tasks/bloc/tasks_bloc.dart';
import 'package:flutter_application_19/data/tasks_api_server.dart';
import 'package:flutter_application_19/data/models/tasks_model.dart';

class TasksPage extends StatefulWidget {
  const TasksPage({super.key});

  @override
  State<TasksPage> createState() => _TasksPageState();
}

class _TasksPageState extends State<TasksPage> {
  final TasksBloc _tasksBloc = TasksBloc();

  @override
  void initState() {
    super.initState();
    _tasksBloc.add(GetTasksEvent());
  }

  @override
  void dispose() {
    _tasksBloc.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Tasks list'),
        centerTitle: true,
      ),
      body: BlocBuilder<TasksBloc, TasksState>(
        bloc: _tasksBloc,
        builder: (context, state) {
          if (state is LoadingTasksState) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state is LoadedTasksState) {
            return ListView.builder(
              itemCount: state.listTasks.length,
              itemBuilder: (context, index) {
                final task = state.listTasks[index];

                return ListTile(
                  title: Text(task.todo),
                  trailing: Icon(
                    task.completed
                        ? Icons.check_circle
                        : Icons.circle_outlined,
                    color: task.completed ? Colors.green : Colors.grey,
                  ),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => TaskDetailPage(
                          taskId: task.id!,
                        ),
                      ),
                    );
                  },
                );
              },
            );
          }

          if (state is ErrorTasksState) {
            return const Center(child: Text('Error'));
          }

          return const SizedBox();
        },
      ),
    );
  }
}

class TaskDetailPage extends StatefulWidget {
  final int taskId;

  const TaskDetailPage({super.key, required this.taskId});

  @override
  State<TaskDetailPage> createState() => _TaskDetailPageState();
}

class _TaskDetailPageState extends State<TaskDetailPage> {
  final TasksApiServer api = TasksApiServer();

  TasksModel? task;
  bool loading = true;

  @override
  void initState() {
    super.initState();
    loadTask();
  }

  Future<void> loadTask() async {
    final result = await api.getTaskById(widget.taskId);

    setState(() {
      task = result;
      loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Task #${widget.taskId}'),
      ),
      body: loading
          ? const Center(child: CircularProgressIndicator())
          : Padding(
              padding: const EdgeInsets.all(16),
              child: Card(
                child: ListTile(
                  title: Text(task!.todo),
                  subtitle: Text('User ID: ${task!.userId}'),
                  trailing: Icon(
                    task!.completed
                        ? Icons.check_circle
                        : Icons.circle_outlined,
                    color: task!.completed ? Colors.green : Colors.grey,
                  ),
                ),
              ),
            ),
    );
  }
}