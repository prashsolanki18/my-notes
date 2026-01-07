import '../entities/note_entity.dart';
import '../repositories/notes_repository.dart';

class GetNotesUseCase {
  final NotesRepository _repository;

  GetNotesUseCase(this._repository);

  Stream<List<NoteEntity>> execute(String userId) {
    return _repository.getNotes(userId);
  }
}
