import 'package:freezed_annotation/freezed_annotation.dart';
import '../../../../../shared/domain/models/task.dart';

part 'tasks_state.freezed.dart';

@freezed
class TasksState with _$TasksState {
  const factory TasksState({
    @Default([]) List<Task> tasks,
    @Default(false) bool isLoading,
    String? error,
    Task? selectedTask,
  }) = _TasksState;
}
