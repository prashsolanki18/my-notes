import 'package:cloud_firestore/cloud_firestore.dart';
import '../../domain/entities/note_entity.dart';
import '../../core/values/constants.dart';

class NoteModel extends NoteEntity {
  NoteModel({
    required super.id,
    required super.userId,
    required super.title,
    required super.content,
    required super.createdAt,
    required super.updatedAt,
  });

  factory NoteModel.fromSnapshot(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return NoteModel(
      id: doc.id,
      userId: data[Constants.fieldUserId] ?? '',
      title: data[Constants.fieldTitle] ?? '',
      content: data[Constants.fieldContent] ?? '',
      createdAt: (data[Constants.fieldCreatedAt] as Timestamp).toDate(),
      updatedAt: (data[Constants.fieldUpdatedAt] as Timestamp).toDate(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      Constants.fieldUserId: userId,
      Constants.fieldTitle: title,
      Constants.fieldContent: content,
      Constants.fieldCreatedAt: Timestamp.fromDate(createdAt),
      Constants.fieldUpdatedAt: Timestamp.fromDate(updatedAt),
    };
  }

  Map<String, dynamic> toJsonWithId() {
    return {
      'id': id,
      Constants.fieldUserId: userId,
      Constants.fieldTitle: title,
      Constants.fieldContent: content,
      Constants.fieldCreatedAt: Timestamp.fromDate(createdAt),
      Constants.fieldUpdatedAt: Timestamp.fromDate(updatedAt),
    };
  }

  factory NoteModel.fromEntity(NoteEntity entity) {
    return NoteModel(
      id: entity.id,
      userId: entity.userId,
      title: entity.title,
      content: entity.content,
      createdAt: entity.createdAt,
      updatedAt: entity.updatedAt,
    );
  }
}
