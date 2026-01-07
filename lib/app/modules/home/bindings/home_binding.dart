import 'package:get/get.dart';
import '../controllers/home_controller.dart';
import '../../../../domain/usecases/get_notes_use_case.dart';
import '../../../../domain/usecases/logout_use_case.dart';
import '../../../../domain/usecases/delete_note_use_case.dart';
import '../../../../domain/usecases/get_current_user_use_case.dart';
import '../../../../data/repositories/notes_repository_impl.dart';
import '../../../../data/repositories/auth_repository_impl.dart';

class HomeBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => NotesRepositoryImpl());
    Get.lazyPut(() => GetNotesUseCase(Get.find<NotesRepositoryImpl>()));
    Get.lazyPut(() => LogoutUseCase(Get.find<AuthRepositoryImpl>()));
    Get.lazyPut(() => DeleteNoteUseCase(Get.find<NotesRepositoryImpl>()));
    Get.lazyPut(() => GetCurrentUserUseCase(Get.find<AuthRepositoryImpl>()));
    Get.put(HomeController(Get.find(), Get.find(), Get.find(), Get.find()));
  }
}
