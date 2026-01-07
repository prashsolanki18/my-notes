import '../entities/note_entity.dart';
import '../repositories/notes_repository.dart';

class UpdateNoteUseCase {
  final NotesRepository _repository;

  UpdateNoteUseCase(this._repository);

  Future<void> execute(NoteEntity note) {
    return _repository.updateNote(note);
  }
}
