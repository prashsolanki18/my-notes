import 'package:get/get.dart';
import '../controllers/signup_controller.dart';
import '../../../../domain/usecases/signup_use_case.dart';
import '../../../../data/repositories/auth_repository_impl.dart';

class SignupBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => AuthRepositoryImpl());
    Get.lazyPut(() => SignupUseCase(Get.find<AuthRepositoryImpl>()));
    Get.put(SignupController(Get.find()));
  }
}
