import 'package:app/model/TaskModel.dart';

abstract class NotesState {}

class NotesLoading extends NotesState {}

class NotesSuccess extends NotesState {
  final List<TaskModel> notes;
  NotesSuccess(this.notes);
}

class NotesError extends NotesState {
  final String message;
  NotesError(this.message);
}
