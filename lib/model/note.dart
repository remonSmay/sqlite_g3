import 'package:sqlite_g3/db/db_constants.dart';

class Note {
  final int? id;
  final String title;
  final String content;
  final String date;
  final String? updatedDate;

  Note({
    this.id,
    required this.title,
    required this.content,
    required this.date,
    this.updatedDate,
  });

  Map<String, dynamic> toMap() => {
    DbConstants.colId: id,
    DbConstants.colTitle: title,
    DbConstants.colContent: content,
    DbConstants.colDate: date,
    DbConstants.colUpdatedDate: updatedDate,
  };

  factory Note.fromMap(Map<String, dynamic> map) => Note(
    id: map[DbConstants.colId],
    title: map[DbConstants.colTitle],
    content: map[DbConstants.colContent],
    date: map[DbConstants.colDate],
    updatedDate: map[DbConstants.colUpdatedDate],
  );

  Note copyWith({
    int? id,
    String? title,
    String? content,
    String? date,
    String? updatedDate,
  }) {
    return Note(
      id: id ?? this.id,
      title: title ?? this.title,
      content: content ?? this.content,
      date: date ?? this.date,
      updatedDate: updatedDate ?? this.updatedDate,
    );
  }

}
