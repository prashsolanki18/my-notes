import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../../../../domain/usecases/signup_use_case.dart';
import '../../../../core/values/app_strings.dart';
import '../../../../core/values/constants.dart';
import '../../../../core/utils/utils.dart';
import '../../../routes/app_routes.dart';

class SignupController extends GetxController {
  final SignupUseCase _signupUseCase;

  SignupController(this._signupUseCase);

  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  final passwordFocusNode = FocusNode();
  final confirmPasswordFocusNode = FocusNode();

  final isLoading = false.obs;
  final isPasswordVisible = false.obs;
  final isConfirmPasswordVisible = false.obs;

  void togglePasswordVisibility() {
    isPasswordVisible.value = !isPasswordVisible.value;
  }

  void toggleConfirmPasswordVisibility() {
    isConfirmPasswordVisible.value = !isConfirmPasswordVisible.value;
  }

  Future<void> signup() async {
    final email = emailController.text.trim();
    final password = passwordController.text.trim();
    final confirmPassword = confirmPasswordController.text.trim();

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

    if (confirmPassword.isEmpty) {
      showSnackbar(AppStrings.error, AppStrings.emptyConfirmPassword);
      return;
    }

    if (password != confirmPassword) {
      showSnackbar(AppStrings.error, AppStrings.passwordMismatch);
      return;
    }

    isLoading.value = true;
    try {
      await _signupUseCase.execute(email, password);
      Get.offAllNamed(Routes.HOME);
    } on FirebaseAuthException catch (e) {
      String errorMessage;
      switch (e.code) {
        case Constants.authErrorEmailInUse:
          errorMessage = AppStrings.errorEmailInUse;
          break;
        case Constants.authErrorInvalidEmail:
          errorMessage = AppStrings.errorInvalidEmail;
          break;
        case Constants.authErrorOperationNotAllowed:
          errorMessage = AppStrings.errorOperationNotAllowed;
          break;
        case Constants.authErrorWeakPassword:
          errorMessage = AppStrings.errorWeakPassword;
          break;
        case Constants.authErrorNetworkFailed:
          errorMessage = AppStrings.errorNetworkFailed;
          break;
        default:
          errorMessage = AppStrings.errorSignupFailed;
      }
      showSnackbar(AppStrings.error, errorMessage);
    } catch (e) {
      showSnackbar(AppStrings.error, AppStrings.errorUnexpected);
    } finally {
      isLoading.value = false;
    }
  }

  void goToLogin() {
    // Unfocus any active field before going back
    FocusManager.instance.primaryFocus?.unfocus();
    Get.back();
  }

  @override
  void onClose() {
    emailController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    passwordFocusNode.dispose();
    confirmPasswordFocusNode.dispose();
    super.onClose();
  }
}
