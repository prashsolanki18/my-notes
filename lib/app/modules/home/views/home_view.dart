import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/home_controller.dart';
import '../../../../core/values/app_strings.dart';
import '../../../../core/values/app_colors.dart';
import '../../../../core/values/app_text_styles.dart';
import '../../../../core/utils/dialogs.dart';
import '../../../../core/utils/utils.dart';

class HomeView extends GetView<HomeController> {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          AppStrings.notes,
          style: AppTextStyles.headline6.copyWith(color: Colors.white),
        ),
        backgroundColor: AppColors.primary,
        actions: [
          IconButton(
            icon: const Icon(Icons.logout, color: Colors.white),
            onPressed: controller.logout,
          ),
        ],
      ),
      body: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () => FocusScope.of(context).unfocus(),
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Obx(
                () => TextField(
                  controller: controller.searchController,
                  textInputAction: TextInputAction.search,
                  decoration: InputDecoration(
                    labelText: AppStrings.search,
                    floatingLabelBehavior: FloatingLabelBehavior.auto,
                    prefixIcon: const Icon(Icons.search),
                    suffixIcon: controller.hasSearchText.value
                        ? IconButton(
                            icon: const Icon(Icons.clear),
                            onPressed: () {
                              FocusManager.instance.primaryFocus?.unfocus();
                              controller.searchController.clear();
                            },
                          )
                        : null,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    contentPadding: const EdgeInsets.symmetric(
                      vertical: 0,
                      horizontal: 16,
                    ),
                  ),
                ),
              ),
            ),
            Expanded(
              child: Obx(() {
                if (controller.isLoading.value) {
                  return const Center(child: CircularProgressIndicator());
                }

                if (controller.filteredNotes.isEmpty) {
                  return Center(
                    child: Text(
                      AppStrings.noNotes,
                      style: AppTextStyles.bodyText1,
                    ),
                  );
                }

                return ListView.builder(
                  itemCount: controller.filteredNotes.length,
                  padding: const EdgeInsets.only(
                    left: 16,
                    right: 16,
                    bottom: 80,
                  ),
                  itemBuilder: (context, index) {
                    final note = controller.filteredNotes[index];
                    return Card(
                      margin: const EdgeInsets.only(bottom: 12),
                      elevation: 2,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: ListTile(
                        title: Text(
                          note.title,
                          style: AppTextStyles.bodyText1.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        subtitle: Text(
                          note.content,
                          style: AppTextStyles.bodyText2.copyWith(
                            color: AppColors.hint,
                          ),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                        trailing: IconButton(
                          icon: const Icon(
                            Icons.delete,
                            color: AppColors.error,
                          ),
                          onPressed: () async {
                            final confirmed = await showConfirmationDialog(
                              title: AppStrings.deleteConfirmTitle,
                              message: getDeleteNoteMessage(note.title),
                              confirmText: AppStrings.deleteButton,
                              cancelText: AppStrings.cancel,
                              isDestructive: true,
                            );
                            if (confirmed) {
                              controller.deleteNote(note.id);
                            }
                          },
                        ),
                        onTap: () => controller.goToEditNote(note),
                      ),
                    );
                  },
                );
              }),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: controller.goToCreateNote,
        backgroundColor: AppColors.secondary,
        child: const Icon(Icons.add, color: AppColors.onSecondary),
      ),
    );
  }
}
