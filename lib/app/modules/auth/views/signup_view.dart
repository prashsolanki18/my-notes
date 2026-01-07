import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/signup_controller.dart';
import '../../../../core/values/app_strings.dart';
import '../../../../core/values/app_text_styles.dart';
import 'package:my_notes/app/widgets/custom_text_field.dart';
import 'package:my_notes/app/widgets/primary_button.dart';

class SignupView extends GetView<SignupController> {
  const SignupView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () => FocusScope.of(context).unfocus(),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: SingleChildScrollView(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    AppStrings.appName,
                    textAlign: TextAlign.center,
                    style: AppTextStyles.headline1.copyWith(
                      color: Theme.of(context).primaryColor,
                    ),
                  ),
                  const SizedBox(height: 48),
                  Text(AppStrings.signup, style: AppTextStyles.headline6),
                  const SizedBox(height: 24),
                  CustomTextField(
                    hintText: AppStrings.email,
                    controller: controller.emailController,
                    keyboardType: TextInputType.emailAddress,
                    textInputAction: TextInputAction.next,
                    onFieldSubmitted: (_) =>
                        controller.passwordFocusNode.requestFocus(),
                  ),
                  const SizedBox(height: 16),
                  Obx(
                    () => CustomTextField(
                      hintText: AppStrings.password,
                      controller: controller.passwordController,
                      isPassword: true,
                      obscureText: !controller.isPasswordVisible.value,
                      onTogglePasswordVisibility:
                          controller.togglePasswordVisibility,
                      focusNode: controller.passwordFocusNode,
                      textInputAction: TextInputAction.next,
                      onFieldSubmitted: (_) =>
                          controller.confirmPasswordFocusNode.requestFocus(),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Obx(
                    () => CustomTextField(
                      hintText: AppStrings.confirmPassword,
                      controller: controller.confirmPasswordController,
                      isPassword: true,
                      obscureText: !controller.isConfirmPasswordVisible.value,
                      onTogglePasswordVisibility:
                          controller.toggleConfirmPasswordVisibility,
                      focusNode: controller.confirmPasswordFocusNode,
                      textInputAction: TextInputAction.done,
                      onFieldSubmitted: (_) => controller.signup(),
                    ),
                  ),
                  const SizedBox(height: 24),
                  Obx(
                    () => PrimaryButton(
                      text: AppStrings.signupButton,
                      onPressed: controller.signup,
                      isLoading: controller.isLoading.value,
                    ),
                  ),
                  const SizedBox(height: 16),
                  TextButton(
                    onPressed: controller.goToLogin,
                    child: Text(AppStrings.haveAccount),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
