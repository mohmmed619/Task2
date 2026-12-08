import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:app/model/TaskModel.dart';
import 'package:app/cubit/servers/cubit/cubit_state.dart';

mixin ToggleNote on Cubit<NotesState> {
  void toggleNote(TaskModel note) {
    if (state is! NotesSuccess) return;
    final notes = List<TaskModel>.from((state as NotesSuccess).notes);
    final index = notes.indexWhere((item) => item.id == note.id);
    if (index == -1) return;
    notes[index] = notes[index].copyWith(
      isCompleted: !notes[index].isCompleted,
    );
    emit(NotesSuccess(notes));
  }
}
