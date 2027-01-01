import '../../domain/entities/note.dart';

abstract class NoteRepository {
  Future<List<Note>> recupererNotesEleve(String eleveId);

  Future<void> ajouterNote(Note note);

  Future<void> modifierNote(Note note);

  Future<void> supprimerNote(String noteId);
}
