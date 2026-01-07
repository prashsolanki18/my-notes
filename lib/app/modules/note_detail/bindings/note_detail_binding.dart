import 'package:get/get.dart';
import '../controllers/note_detail_controller.dart';
import '../../../../domain/usecases/add_note_use_case.dart';
import '../../../../domain/usecases/update_note_use_case.dart';
import '../../../../data/repositories/notes_repository_impl.dart';

class NoteDetailBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => NotesRepositoryImpl());
    Get.lazyPut(() => AddNoteUseCase(Get.find<NotesRepositoryImpl>()));
    Get.lazyPut(() => UpdateNoteUseCase(Get.find<NotesRepositoryImpl>()));
    Get.put(NoteDetailController(Get.find(), Get.find()));
  }
}
