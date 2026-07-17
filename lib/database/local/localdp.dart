import 'dart:io';
import 'package:path/path.dart';
import 'package:path_provider/path_provider.dart';
import 'package:sqflite/sqflite.dart';

class localdp {
  localdp._();

  static final localdp getInstance = localdp._();
  static final Table_user = "user";
  static final COLUMN_user_NAME = "FULLName";
  static final COLUMN_user_pass = "Password";
  static final COLUMN_user_email = "Email";
  static final COLUMN_user_ID = "ID";

  Database? mydb;

  // open database
  Future<Database> getdb() async {
    if (mydb != null) {
      return mydb!;
    } else {
      mydb = await opendb();
      return mydb!;
    }
  }

  Future<Database> opendb() async {
    Directory apppath = await getApplicationDocumentsDirectory();
    String dppath = join(apppath.path, "notedp.dp");

    return await openDatabase(
      dppath,
      version: 1,
      onCreate: (db, version) async {
        await db.execute(
          "CREATE TABLE $Table_user ("
              "$COLUMN_user_ID INTEGER PRIMARY KEY AUTOINCREMENT, "
              "$COLUMN_user_NAME TEXT, "
              "$COLUMN_user_email TEXT UNIQUE NOT NULL, "
              "$COLUMN_user_pass TEXT"
              ")",
        );
      },
    );
  }

  // Signup
  Future<bool> user_detail({
    required String username,
    required String usermail,
    required String userpass,
  }) async {
    var db = await getdb();
    try {
      int rowseffected = await db.insert(Table_user, {
        COLUMN_user_NAME: username,
        COLUMN_user_email: usermail,
        COLUMN_user_pass: userpass,
      });
      return rowseffected > 0;
    } catch (e) {
      return false; // email already exists
    }
  }

  // Login
  Future<bool> checklogin({
    required String usermail,
    required String userpass,
  }) async {
    var db = await getdb();
    List<Map<String, dynamic>> data = await db.query(
      Table_user,
      where: "$COLUMN_user_email = ? AND $COLUMN_user_pass = ?",
      whereArgs: [usermail, userpass],
    );
    return data.isNotEmpty;
  }

  // Get all users (optional)
  Future<List<Map<String, dynamic>>> getlogin() async {
    var db = await getdb();
    return await db.query(Table_user);
  }
}