import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../../../../domain/usecases/login_use_case.dart';
import '../../../../core/values/app_strings.dart';
import '../../../../core/values/constants.dart';
import '../../../../core/utils/utils.dart';
import '../../../routes/app_routes.dart';

class LoginController extends GetxController {
  final LoginUseCase _loginUseCase;

  LoginController(this._loginUseCase);

  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  final passwordFocusNode = FocusNode();

  final isLoading = false.obs;
  final isPasswordVisible = false.obs;

  void togglePasswordVisibility() {
    isPasswordVisible.value = !isPasswordVisible.value;
  }

  @override
  void onReady() {
    super.onReady();
    // Ensure no field is focused when page loads/returns
    FocusManager.instance.primaryFocus?.unfocus();
  }

  Future<void> login() async {
    final email = emailController.text.trim();
    final password = passwordController.text.trim();

    if (email.isEmpty) {
      showSnackbar(AppStrings.error, AppStrings.emptyEmail);
      return;
    }

    if (!isValidEmail(email)) {
      showSnackbar(AppStrings.error, AppStrings.invalidEmail);
      return;
    }

    if (password.isEmpty) {
      showSnackbar(AppStrings.error, AppStrings.emptyPassword);
      return;
    }

    if (password.length < 8) {
      showSnackbar(AppStrings.error, AppStrings.passwordTooShort);
      return;
    }

    isLoading.value = true;
    try {
      await _loginUseCase.execute(email, password);
      Get.offAllNamed(Routes.HOME);
    } on FirebaseAuthException catch (e) {
      String errorMessage;
      switch (e.code) {
        case Constants.authErrorUserNotFound:
          errorMessage = AppStrings.errorUserNotFound;
          break;
        case Constants.authErrorWrongPassword:
          errorMessage = AppStrings.errorWrongPassword;
          break;
        case Constants.authErrorInvalidEmail:
          errorMessage = AppStrings.errorInvalidEmail;
          break;
        case Constants.authErrorUserDisabled:
          errorMessage = AppStrings.errorUserDisabled;
          break;
        case Constants.authErrorTooManyRequests:
          errorMessage = AppStrings.errorTooManyRequests;
          break;
        case Constants.authErrorNetworkFailed:
          errorMessage = AppStrings.errorNetworkFailed;
          break;
        default:
          errorMessage = AppStrings.errorLoginFailed;
      }
      showSnackbar(AppStrings.error, errorMessage);
    } catch (e) {
      showSnackbar(AppStrings.error, AppStrings.errorUnexpected);
    } finally {
      isLoading.value = false;
    }
  }

  void goToSignup() {
    // Unfocus any active field before navigating away
    FocusManager.instance.primaryFocus?.unfocus();
    Get.toNamed(Routes.SIGNUP);
  }

  @override
  void onClose() {
    emailController.dispose();
    passwordController.dispose();
    passwordFocusNode.dispose();
    super.onClose();
  }
}
