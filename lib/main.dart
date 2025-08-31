import 'package:flutter/material.dart';
import 'package:sqlite_g3/db/db_helper.dart';
import 'package:sqlite_g3/my_app.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  DbHelper.instance.getDatabaseInstance();
  runApp(const MyApp());
}
