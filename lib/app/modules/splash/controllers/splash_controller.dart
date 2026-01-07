import 'package:get/get.dart';
import '../../../../domain/usecases/get_current_user_use_case.dart';
import '../../../routes/app_routes.dart';

class SplashController extends GetxController {
  final GetCurrentUserUseCase _getCurrentUserUseCase;

  SplashController(this._getCurrentUserUseCase);

  @override
  void onReady() {
    super.onReady();
    _checkAuth();
  }

  Future<void> _checkAuth() async {
    await Future.delayed(const Duration(seconds: 2)); // Simulate loading
    final user = await _getCurrentUserUseCase.execute();
    if (user != null) {
      Get.offAllNamed(Routes.HOME);
    } else {
      Get.offAllNamed(Routes.LOGIN);
    }
  }
}
