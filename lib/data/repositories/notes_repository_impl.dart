import 'package:cloud_firestore/cloud_firestore.dart';
import '../../domain/entities/note_entity.dart';
import '../../domain/repositories/notes_repository.dart';
import '../models/note_model.dart';
import '../../core/values/constants.dart';

class NotesRepositoryImpl implements NotesRepository {
  final FirebaseFirestore _firestore;

  NotesRepositoryImpl({FirebaseFirestore? firestore})
    : _firestore = firestore ?? FirebaseFirestore.instance;

  @override
  Stream<List<NoteEntity>> getNotes(String userId) {
    return _firestore
        .collection(Constants.notesCollection)
        .where(Constants.fieldUserId, isEqualTo: userId)
        .orderBy(Constants.fieldUpdatedAt, descending: true)
        .snapshots()
        .map((snapshot) {
          return snapshot.docs
              .map((doc) => NoteModel.fromSnapshot(doc))
              .toList();
        });
  }

  @override
  Future<void> addNote(NoteEntity note) async {
    final noteModel = NoteModel.fromEntity(note);
    // First add the document to get the auto-generated ID
    final docRef = await _firestore
        .collection(Constants.notesCollection)
        .add(noteModel.toJson());

    // Then update the document to include the ID as a field
    await docRef.update({'id': docRef.id});
  }

  @override
  Future<void> updateNote(NoteEntity note) async {
    final noteModel = NoteModel.fromEntity(note);
    await _firestore
        .collection(Constants.notesCollection)
        .doc(note.id)
        .update(noteModel.toJsonWithId());
  }

  @override
  Future<void> deleteNote(String noteId) async {
    await _firestore.collection(Constants.notesCollection).doc(noteId).delete();
  }
}
