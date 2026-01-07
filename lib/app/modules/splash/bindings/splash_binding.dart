import 'package:get/get.dart';
import '../controllers/splash_controller.dart';
import '../../../../domain/usecases/get_current_user_use_case.dart';
import '../../../../data/repositories/auth_repository_impl.dart';

class SplashBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => AuthRepositoryImpl());
    Get.lazyPut(() => GetCurrentUserUseCase(Get.find<AuthRepositoryImpl>()));
    Get.put(SplashController(Get.find()));
  }
}
