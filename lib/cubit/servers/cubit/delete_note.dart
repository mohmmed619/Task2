import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:app/model/TaskModel.dart';
import 'package:app/cubit/servers/cubit/cubit_state.dart';
import 'package:http/http.dart' as http;

mixin DeleteNote on Cubit<NotesState> {
  Future<void> deleteNote(int id) async {
    try {
      final response = await http.delete(
        Uri.parse('https://dummyjson.com/todos/$id'),
      );
      if (response.statusCode < 200 || response.statusCode >= 300) {
        throw Exception('Failed to delete todo');
      }
      final notes = state is NotesSuccess
          ? List<TaskModel>.from((state as NotesSuccess).notes)
          : <TaskModel>[];
      notes.removeWhere((note) => note.id == id);
      emit(NotesSuccess(notes));
    } catch (_) {
      emit(NotesError('فشل حذف المهمة'));
    }
  }
}
