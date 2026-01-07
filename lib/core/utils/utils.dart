import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../values/app_colors.dart';
import '../values/app_strings.dart';

void showSnackbar(String title, String message, {bool isError = true}) {
  Get.snackbar(
    title,
    message,
    snackPosition: SnackPosition.BOTTOM,
    backgroundColor: isError ? AppColors.error : AppColors.primary,
    colorText: Colors.white,
    margin: const EdgeInsets.all(16),
    borderRadius: 8,
    duration: const Duration(seconds: 3),
    icon: Icon(
      isError ? Icons.error_outline : Icons.check_circle_outline,
      color: Colors.white,
    ),
  );
}

bool isValidEmail(String email) => email.isEmail;

String getDeleteNoteMessage(String noteTitle) {
  return AppStrings.deleteConfirmMessageTemplate.replaceFirst('{0}', noteTitle);
}
