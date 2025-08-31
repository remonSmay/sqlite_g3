import 'package:flutter/material.dart';
import 'package:sqflite/sqflite.dart';
import 'package:sqlite_g3/db/db_constants.dart';
import 'package:sqlite_g3/db/db_helper.dart';
import 'package:sqlite_g3/model/note.dart';

class Curd {
  Curd._();

  static final Curd instance = Curd._();
  final ValueNotifier<List<Note>> notesNotifier = ValueNotifier([]);

  //insert new note
  Future<void> insertNewNote(Note note) async {
    Database db = await DbHelper.instance.getDatabaseInstance();
    int row = await db.insert(
      DbConstants.tableName,
      note.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
    if (row > 0) {
      getAllNotes();
      print('Note inserted successfully with id: $row');
    } else {
      print('Failed to insert note');
    }
  }

  //get all notes
  Future<void> getAllNotes() async {
    Database db = await DbHelper.instance.getDatabaseInstance();
    List<Map<String, dynamic>> result = await db.query(
      DbConstants.tableName,
      orderBy: '${DbConstants.colDate} DESC',
      limit: 50,
    );
    List<Note> notes = result.map((e) => Note.fromMap(e)).toList();
    notesNotifier.value = notes;
    print('Total notes: ${notes.length}');
  }

  //update note
  Future<void> updateNote(Note note) async {
    Database db = await DbHelper.instance.getDatabaseInstance();
    int row = await db.update(
      DbConstants.tableName,
      note.toMap(),
      where: '${DbConstants.colId} =?',
      whereArgs: [note.id],
    );
    if (row > 0) {
      getAllNotes();
      print('Note updated successfully with id: ${note.id}');
    } else {
      print('Failed to update note with id: ${note.id}');
    }
  }

  //delete note
  Future<void> deleteNote(int id) async {
    Database db = await DbHelper.instance.getDatabaseInstance();
    int row = await db.delete(
      DbConstants.tableName,
      where: '${DbConstants.colId} = ?',
      whereArgs: [id],
    );
    if (row > 0) {
      getAllNotes();
      print('Note deleted successfully with id: $id');
    } else {
      print('Failed to delete note with id: $id');
    }
  }
}
