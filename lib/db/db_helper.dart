import 'dart:async';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:path/path.dart';
import 'package:path_provider/path_provider.dart';
import 'package:sqflite/sqflite.dart';
import 'package:sqlite_g3/db/db_constants.dart';

class DbHelper {
  DbHelper._();

  static final DbHelper instance = DbHelper._();

  //1-get default path of database
  Future<String> _getDbPath() async {
    String path = await getDatabasesPath();
    String dbPath = join(path, DbConstants.dbName);
    return dbPath;
  }

  //get custom path of database
  Future<String?> _getExternalDbPath() async {
    Directory? dir = await getExternalStorageDirectory();
    if (dir != null) {
      String dbPath = join(dir.path, DbConstants.dbName);
      return dbPath;
    }
    return null;
  }

  //2- get database instance
  Future<Database> getDatabaseInstance() async {
    String path = await _getDbPath();
    return await openDatabase(
      path,
      version: DbConstants.dbVersion,
      onCreate: _onCreate,
      onUpgrade: _onUpgrade,
      onDowngrade: _onDowngrade,
      onConfigure: _onConfigure,
      onOpen: _onOpen,
      singleInstance: true,
    );
  }

  FutureOr<void> _onCreate(Database db, int version) {
    debugPrint('OnCreate Called');
    try {
      String sql =
          'create table ${DbConstants.tableName} ( ${DbConstants.colId} integer primary key autoincrement, ${DbConstants.colTitle} text not null, ${DbConstants.colContent} text not null, ${DbConstants.colDate} text not null, ${DbConstants.colUpdatedDate} text )';
      db.execute(sql);
    } on DatabaseException catch (e) {
      debugPrint('Error in onCreate: $e');
    }
  }

  FutureOr<void> _onUpgrade(Database db, int oldVersion, int newVersion) {
    debugPrint('OnUpgrade Called');
  }

  FutureOr<void> _onDowngrade(Database db, int oldVersion, int newVersion) {
    debugPrint('OnDowngrade Called');
  }

  FutureOr<void> _onConfigure(Database db) {
    debugPrint('OnConfigure Called');
  }

  FutureOr<void> _onOpen(Database db) {
    debugPrint('OnOpen Called');
  }
}
