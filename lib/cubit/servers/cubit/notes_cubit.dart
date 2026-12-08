import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:app/cubit/servers/cubit/add_note.dart';
import 'package:app/cubit/servers/cubit/delete_note.dart';
import 'package:app/cubit/servers/cubit/get_notes.dart';
import 'package:app/cubit/servers/cubit/toggle_note.dart';
import 'package:app/cubit/servers/cubit/cubit_state.dart';

class NotesCubit extends Cubit<NotesState>
    with GetNotes, AddNote, DeleteNote, ToggleNote {
  NotesCubit() : super(NotesLoading());
}
