import 'package:resume_builder/utils/database_helper.dart';
import 'package:sqflite/sqflite.dart';

enum TableSelecter {
  personalInfo('personalInfo'),
  careerObjective('careerObjective'),
  skills('skills'),
  employmentHistory('employmentHistory'),
  professionalInfo('professionalInfo'),
  education('education');

  const TableSelecter(this.tableName);
  final String tableName;
}

class UserService {
  // In your UserService class
  Future<int> insertUserDataAndGetId({
    required Map<String, dynamic> user,
    required TableSelecter table,
  }) async {
    final db = await DatabaseHelper().database;
    final id = await db.insert(table.tableName, user);
    return id; // Returns the auto-generated ID
  }
  // INSERT

  Future<int> insertUserData({
    required Map<String, dynamic> user,
    required TableSelecter table,
  }) async {
    final db = await DatabaseHelper().database;
    return await db.insert(
      table.tableName,
      user,
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  // READ - Get all users
  Future<List<Map<String, dynamic>>> getAllUsers({
    required TableSelecter table,
  }) async {
    final db = await DatabaseHelper().database;
    return await db.query(table.tableName, orderBy: 'name ASC');
  }

  // // READ - Get single user by id
  // Future<Map<String, dynamic>?> getUser(int id) async {
  //   final db = await DatabaseHelper().database;
  //   final List<Map<String, dynamic>> maps = await db.query(
  //     table,
  //     where: 'id = ?',
  //     whereArgs: [id],
  //   );

  //   if (maps.isNotEmpty) {
  //     return maps.first;
  //   }
  //   return null;
  // }

  // // UPDATE
  // Future<int> updateUser(Map<String, dynamic> user, int id) async {
  //   final db = await DatabaseHelper().database;
  //   return await db.update(table, user, where: 'id = ?', whereArgs: [id]);
  // }

  // // DELETE
  // Future<int> deleteUser(int id) async {
  //   final db = await DatabaseHelper().database;
  //   return await db.delete(table, where: 'id = ?', whereArgs: [id]);
  // }

  // // Raw query example
  // Future<List<Map<String, dynamic>>> searchUsers(String keyword) async {
  //   final db = await DatabaseHelper().database;
  //   return await db.rawQuery(
  //     'SELECT * FROM $table WHERE name LIKE ? OR email LIKE ?',
  //     ['%$keyword%', '%$keyword%'],
  //   );
  // }
}
