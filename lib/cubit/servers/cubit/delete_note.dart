import 'package:app/cubit/servers/cubit/cubit_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:http/http.dart' as http;

mixin DeleteNote on Cubit<NotesState> {
  Future<void> deleteNote(int id) async {
    try {
      await http.delete(Uri.parse('https://dummyjson.com/todos/$id'));

      final notes = (state as NotesSuccess).notes;

      emit(NotesSuccess(notes.where((note) => note.id != id).toList()));
    } catch (e) {
      emit(NotesError('Error'));
    }
  }
}
