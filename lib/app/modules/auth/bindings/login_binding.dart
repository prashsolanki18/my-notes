import 'package:get/get.dart';
import '../controllers/login_controller.dart';
import '../../../../domain/usecases/login_use_case.dart';
import '../../../../data/repositories/auth_repository_impl.dart';

class LoginBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => AuthRepositoryImpl());
    Get.lazyPut(() => LoginUseCase(Get.find<AuthRepositoryImpl>()));
    Get.put(LoginController(Get.find()));
  }
}
