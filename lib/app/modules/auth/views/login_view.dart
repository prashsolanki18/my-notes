import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/login_controller.dart';
import '../../../../core/values/app_strings.dart';
import '../../../../core/values/app_text_styles.dart';
import 'package:my_notes/app/widgets/custom_text_field.dart';
import 'package:my_notes/app/widgets/primary_button.dart';

class LoginView extends GetView<LoginController> {
  const LoginView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () => FocusScope.of(context).unfocus(),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(24.0),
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
                Text(AppStrings.login, style: AppTextStyles.headline6),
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
                    textInputAction: TextInputAction.done,
                    onFieldSubmitted: (_) => controller.login(),
                  ),
                ),
                const SizedBox(height: 24),
                Obx(
                  () => PrimaryButton(
                    text: AppStrings.loginButton,
                    onPressed: controller.login,
                    isLoading: controller.isLoading.value,
                  ),
                ),
                const SizedBox(height: 16),
                TextButton(
                  onPressed: controller.goToSignup,
                  child: Text(AppStrings.noAccount),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
