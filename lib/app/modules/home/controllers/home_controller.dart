import 'dart:async';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../domain/usecases/get_notes_use_case.dart';
import '../../../../domain/usecases/logout_use_case.dart';
import '../../../../domain/usecases/delete_note_use_case.dart';
import '../../../../domain/usecases/get_current_user_use_case.dart';
import '../../../../domain/entities/note_entity.dart';
import '../../../../core/values/app_strings.dart';
import '../../../../core/utils/utils.dart';
import '../../../routes/app_routes.dart';

class HomeController extends GetxController {
  final GetNotesUseCase _getNotesUseCase;
  final LogoutUseCase _logoutUseCase;
  final DeleteNoteUseCase _deleteNoteUseCase;
  final GetCurrentUserUseCase _getCurrentUserUseCase;

  HomeController(
    this._getNotesUseCase,
    this._logoutUseCase,
    this._deleteNoteUseCase,
    this._getCurrentUserUseCase,
  );

  StreamSubscription<List<NoteEntity>>? _notesSubscription;

  final RxList<NoteEntity> notes = <NoteEntity>[].obs;
  final RxList<NoteEntity> filteredNotes = <NoteEntity>[].obs;
  final searchController = TextEditingController();
  final isLoading = true.obs;
  final hasSearchText = false.obs;
  String? userId;

  @override
  void onInit() {
    super.onInit();
    _loadUserAndNotes();
    searchController.addListener(_filterNotes);
  }

  Future<void> _loadUserAndNotes() async {
    final user = await _getCurrentUserUseCase.execute();
    if (user != null) {
      userId = user.id;
      _notesSubscription = _getNotesUseCase.execute(userId!).listen((noteList) {
        notes.value = noteList;
        _filterNotes();
        isLoading.value = false;
      });
    } else {
      Get.offAllNamed(Routes.LOGIN);
    }
  }

  void _filterNotes() {
    hasSearchText.value = searchController.text.isNotEmpty;

    if (searchController.text.isEmpty) {
      filteredNotes.value = notes;
    } else {
      filteredNotes.value = notes
          .where(
            (note) => note.title.toLowerCase().contains(
              searchController.text.toLowerCase(),
            ),
          )
          .toList();
    }
  }

  Future<void> logout() async {
    // Cancel the Firestore stream subscription before logout
    await _notesSubscription?.cancel();
    _notesSubscription = null;

    await _logoutUseCase.execute();
    Get.offAllNamed(Routes.LOGIN);
  }

  Future<void> deleteNote(String noteId) async {
    try {
      await _deleteNoteUseCase.execute(noteId);
      showSnackbar(AppStrings.success, AppStrings.noteDeleted, isError: false);
    } catch (e) {
      showSnackbar(AppStrings.error, e.toString());
    }
  }

  void goToCreateNote() {
    Get.toNamed(Routes.CREATE_NOTE);
  }

  void goToEditNote(NoteEntity note) {
    Get.toNamed(Routes.CREATE_NOTE, arguments: note);
  }

  @override
  void onClose() {
    searchController.dispose();
    _notesSubscription?.cancel();
    super.onClose();
  }
}
