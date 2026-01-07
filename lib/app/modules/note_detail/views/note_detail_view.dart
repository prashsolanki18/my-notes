import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/note_detail_controller.dart';
import '../../../../core/values/app_strings.dart';
import '../../../../core/values/app_colors.dart';
import '../../../../core/values/app_text_styles.dart';

class NoteDetailView extends GetView<NoteDetailController> {
  const NoteDetailView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          controller.title,
          style: AppTextStyles.headline6.copyWith(color: Colors.white),
        ),
        backgroundColor: AppColors.primary,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: controller.goBack,
        ),
        actions: [
          Obx(
            () => controller.isLoading.value
                ? const Padding(
                    padding: EdgeInsets.all(16.0),
                    child: SizedBox(
                      width: 20,
                      height: 20,
                      child: CircularProgressIndicator(
                        color: Colors.white,
                        strokeWidth: 2,
                      ),
                    ),
                  )
                : IconButton(
                    icon: const Icon(Icons.check, color: Colors.white),
                    onPressed: controller.saveNote,
                  ),
          ),
        ],
      ),
      body: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () => FocusScope.of(context).unfocus(),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              TextField(
                controller: controller.titleController,
                style: AppTextStyles.headline6.copyWith(
                  fontWeight: FontWeight.bold,
                ),
                textInputAction: TextInputAction.next,
                onSubmitted: (_) => controller.contentFocusNode.requestFocus(),
                decoration: InputDecoration(
                  labelText: AppStrings.title,
                  labelStyle: AppTextStyles.headline6.copyWith(
                    color: AppColors.hint,
                  ),
                  floatingLabelBehavior: FloatingLabelBehavior.auto,
                  border: InputBorder.none,
                ),
              ),
              const Divider(),
              Expanded(
                child: TextField(
                  controller: controller.contentController,
                  style: AppTextStyles.bodyText1,
                  maxLines: null,
                  keyboardType: TextInputType.multiline,
                  focusNode: controller.contentFocusNode,
                  textInputAction: TextInputAction.newline,
                  decoration: InputDecoration(
                    labelText: AppStrings.content,
                    labelStyle: AppTextStyles.bodyText1.copyWith(
                      color: AppColors.hint,
                    ),
                    floatingLabelBehavior: FloatingLabelBehavior.auto,
                    border: InputBorder.none,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
