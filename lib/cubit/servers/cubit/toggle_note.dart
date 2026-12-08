import 'package:app/cubit/servers/cubit/cubit_state.dart';
import 'package:app/model/TaskModel.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

mixin ToggleNote on Cubit<NotesState> {
  void toggleNote(TaskModel note) {
    final notes = (state as NotesSuccess).notes;

    final updatedNotes = notes.map((item) {
      if (item.id == note.id) {
        return item.copyWith(isCompleted: !item.isCompleted);
      }
      return item;
    }).toList();

    emit(NotesSuccess(updatedNotes));
  }
}
