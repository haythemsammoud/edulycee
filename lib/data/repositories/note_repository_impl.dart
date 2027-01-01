import 'package:cloud_firestore/cloud_firestore.dart';

import '../../domain/entities/note.dart';
import '../../domain/repositories/note_repository.dart';
import '../models/note_model.dart';

class NoteRepositoryImpl implements NoteRepository {
  final FirebaseFirestore firestore;

  NoteRepositoryImpl({FirebaseFirestore? firestore})
    : firestore = firestore ?? FirebaseFirestore.instance;

  static const String collection = 'notes';

  @override
  Future<List<Note>> recupererNotesEleve(String eleveId) async {
    final result = await firestore
        .collection(collection)
        .where('eleveId', isEqualTo: eleveId)
        .get();

    return result.docs
        .map((document) => NoteModel.fromFirestore(document))
        .toList();
  }

  @override
  Future<void> ajouterNote(Note note) async {
    final model = NoteModel(
      id: note.id,
      eleveId: note.eleveId,
      matiereId: note.matiereId,
      professeurId: note.professeurId,
      valeur: note.valeur,
      coefficient: note.coefficient,
      typeEvaluation: note.typeEvaluation,
      commentaire: note.commentaire,
      date: note.date,
      competenceId: note.competenceId,
    );

    await firestore
        .collection(collection)
        .doc(note.id)
        .set(model.toFirestore());
  }

  @override
  Future<void> modifierNote(Note note) async {
    final model = NoteModel(
      id: note.id,
      eleveId: note.eleveId,
      matiereId: note.matiereId,
      professeurId: note.professeurId,
      valeur: note.valeur,
      coefficient: note.coefficient,
      typeEvaluation: note.typeEvaluation,
      commentaire: note.commentaire,
      date: note.date,
      competenceId: note.competenceId,
    );

    await firestore
        .collection(collection)
        .doc(note.id)
        .update(model.toFirestore());
  }

  @override
  Future<void> supprimerNote(String noteId) async {
    await firestore.collection(collection).doc(noteId).delete();
  }
}
