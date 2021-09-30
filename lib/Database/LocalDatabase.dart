import 'package:club_customer/StaticValue/base_data_for_app.dart';
import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';
import 'package:flutter/material.dart';
import 'table_database.dart';

/// Manage Local Database.
///
/// This class used sqflite package for use SQLite
class LocalDatabase {
  LocalDatabase._();

  static final LocalDatabase db = LocalDatabase._();

  Database _db;
  String _path;
  bool _isOpen = false;

  bool get isOpen => _isOpen;

  Future<Database> get database async {
    if (_db != null) return _db;
    _db = await open();
    return _db;
  }

  _onConfigure(Database db) async {
    await db.execute("PRAGMA foreign_keys = ON");
  }

  _onCreate(Database db, int version) async {
    var batch = db.batch();
    for (String q in TableDatabase.getTables(version: version)) {
      batch.execute(q);
    }

    await batch.commit();
  }

  _onUpgrade(Database db, int oldVersion, int newVersion) async {
    for (int i = oldVersion; i <= newVersion; i++) {
      await dropAllTables(db);
      for (String q in TableDatabase.getTables(version: i)) {
        await db.execute(q);
      }
    }
  }

  dropAllTables(Database db) async {
    var tables=await db.rawQuery("SELECT * FROM sqlite_master ORDER BY type='table'");
    for(var table in tables){
      await db.rawQuery("Drop table "+ table["name"]);
    }
  }

  _onOpen(Database db) {
    _isOpen = true;
  }

  /// Open database.
  ///
  /// [dbName] is name of database (optional).
  Future open({String dbName: baseDatabaseName}) async {
    var databasesPath = await getDatabasesPath();
    _path = join(databasesPath, dbName);
    return await openDatabase(
      _path,
      version: 2,
      onConfigure: _onConfigure,
      onCreate: _onCreate,
      onUpgrade: _onUpgrade,
      onOpen: _onOpen,
    );
  }

  /// Close database.
  Future close() async {
    _db.close();
    _isOpen = false;
  }

  /// Insert item into the database.
  ///
  /// Insert into [tableName], property must be non-null
  ///
  /// [item] is the item that insert into table. Item should be Map<String, dynamic> and non-null.
  ///
  /// Return the id of last row.
  Future<int> insertData({
    @required String tableName,
    @required Map<String, dynamic> item,
  }) async {
    assert(tableName != null);
    assert(item != null);
    final db = await database;
    var result = await db.insert(
      tableName,
      item,
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
    return result;
  }

  /// Insert items into the database.
  ///
  /// Insert into [tableName]
  ///
  /// [items] are all items that insert into table. Items should be List<Map>.
  ///
  /// Return void.
  Future<void> insertAll({
    @required String tableName,
    @required List<Map> items,
  }) async {
    assert(tableName != null);
    assert(items != null);
    await Future.wait(
      items.map(
            (item) async {
          await this.insertData(
            tableName: tableName,
            item: item,
          );
        },
      ),
    );
    return;
  }

  /// Get item from the database.
  ///
  /// Get item from [tableName]
  ///
  /// [whereCondition] filter declaring which rows to return, formatted as an SQL
  ///            WHERE clause (excluding the WHERE itself). Passing null will
  ///            return all rows for the given URL.
  ///
  /// [orderBy] How to order the rows, formatted as an SQL ORDER BY clause
  ///            (excluding the ORDER BY itself). Passing null will use the
  ///            default sort order, which may be unordered.
  /// [limit] Limits the number of rows returned by the query,
  ///
  /// Return List<Map> of items.
  Future<List<Map>> getData({
    @required String tableName,
    String whereCondition,
    String orderBy,
    int limit,
    List whereArgs,
  }) async {
    assert(tableName != null);
    final db = await database;
    var result = await db.query(
      tableName,
      where: whereCondition,
      whereArgs: whereArgs,
      orderBy: orderBy,
      limit: limit,
    );

    return result;
  }

  /// Convenience method for updating rows in the database.
  ///
  /// Update [tableName] with [item], a map from column names to new column
  /// values. null is a valid value that will be translated to NULL.
  ///
  /// [where] is the optional WHERE clause to apply when updating.
  /// Passing null will update all rows.
  ///
  /// Return the id of last row.
  Future<int> updateData({
    @required String tableName,
    String whereCondition,
    List whereArgs,
    Map<String, dynamic> item,
  }) async {
    assert(tableName != null);
    assert(item != null);
    final db = await database;
    var result = await db.update(
      tableName,
      item,
      where: whereCondition,
      whereArgs: whereArgs,
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
    return result;
  }

  /// Convenience method for deleting rows in the database.
  ///
  /// Delete from [tableName]
  ///
  /// [where] is the optional WHERE clause to apply when updating. Passing null
  /// will update all rows.
  ///
  /// Returns the number of rows affected if a whereClause is passed in, 0
  /// otherwise. To remove all rows and get a count pass "1" as the
  /// whereClause.
  Future<int> deleteData({
    @required String tableName,
    String whereCondition,
  }) async {
    assert(tableName != null);
    final db = await database;
    var result = await db.delete(
      tableName,
      where: whereCondition,
    );
    return result;
  }

  Future<List<Map>> rawQuery(String query) async {
    final db = await database;
    return await db.rawQuery(query);
  }

  /// Get Expenses from the database .
  ///
  /// [where] is the optional WHERE clause to select expenses. Exclude Where sting.
  ///
  /// Returns List<Map> of expenses.
  Future<List<Map>> getExpenses({String where}) async {
    final db = await database;
    return await db.rawQuery('''
         SELECT * 
         FROM Expense
         JOIN SubCategory 
         ON Expense.subCategoryId=SubCategory.subCategoryId 
         JOIN ExpenseCategory 
         ON SubCategory.expenseCategoryId=ExpenseCategory.expenseCategoryId 
         JOIN AccountCategory 
         ON Expense.accountCategoryId=AccountCategory.accountCategoryId 
         JOIN Currency 
         ON AccountCategory.currencyId=Currency.currencyId
         JOIN Image 
         ON ExpenseCategory.imageId=Image.imageId 
         LEFT JOIN Contact 
         ON Expense.contactId=Contact.contactId 
         ${where ?? ''}
          ''');
  }

  /// Get user from the database .
  ///
  /// [userId] is the optional and 1 is default value.
  ///
  /// Returns List<Map> of user.
  Future<List<Map>> getFullUser({int userId = 1}) async {
    final db = await database;
    return await db.rawQuery('''SELECT * 
        FROM User 
        INNER JOIN Image 
        ON Image.imageId = User.imageId 
        WHERE userId = $userId
        ''');
  }

  /// Get Contacts from the database .
  ///
  /// [where] is the optional WHERE clause to select contacts. Exclude Where sting.
  ///
  /// Returns List<Map> of contacts.
  Future<List<Map>> getContacts({String where}) async {
    final db = await database;
    return await db.rawQuery('''
         SELECT Contact.* , Income.incomeValue , Income.incomeId , Expense.expenseValue , Expense.expenseId
         FROM Contact
         LEFT JOIN Expense
         ON Contact.contactId=Expense.contactId
         LEFT JOIN Income
         ON Contact.contactId=Income.contactId
         ${where ?? ''}
          ''');
  }

  /// Get category And subcategory from the database .
  ///
  /// [where] is the optional WHERE clause . Exclude Where sting.
  ///
  /// Returns List<Map> of category And subcategory.
  Future<List<Map>> getCategoryAndSubCategory({String where}) async {
    final db = await database;
    return await db.rawQuery('''
         SELECT  ExpenseCategory.* ,
         SubCategory.subCategoryId , SubCategory.subCategoryTitle ,
         Image.*
         FROM ExpenseCategory
         LEFT JOIN SubCategory 
         ON ExpenseCategory.expenseCategoryId=SubCategory.expenseCategoryId 
         JOIN Image 
         ON ExpenseCategory.imageId=Image.imageId 
         ${where ?? ''}
          ''');
  }

  /// Get Accounts from the database .
  ///
  /// [where] is the optional WHERE clause to select accounts. Exclude Where sting.
  ///
  /// Returns List<Map> of accounts.
  Future<List<Map>> getAccounts({String where}) async {
    final db = await database;
    return await db.rawQuery('''
         SELECT * 
         FROM AccountCategory
         JOIN Currency 
         ON AccountCategory.currencyId=Currency.currencyId 
         INNER JOIN Image 
         ON Image.imageId = AccountCategory.imageId 
         ${where ?? ''}
          ''');
  }

  /// Get Incomes from the database .
  ///
  /// [where] is the optional WHERE clause to select incomes. Exclude Where sting.
  ///
  /// Returns List<Map> of incomes.
  Future<List<Map>> getIncomes({String where}) async {
    final db = await database;
    return await db.rawQuery('''
         SELECT * 
         FROM Income
         JOIN AccountCategory 
         ON Income.accountCategoryId=AccountCategory.accountCategoryId 
         JOIN Image 
         ON AccountCategory.imageId=Image.imageId 
         JOIN Currency 
         ON AccountCategory.currencyId=Currency.currencyId 
         LEFT JOIN Contact 
         ON Income.contactId=Contact.contactId
         ${where ?? ''}
          ''');
  }

  /// Get expenseCategory  and image from the database .
  ///
  /// [where] is the optional WHERE clause to select expenseCategory. Exclude Where sting.
  ///
  /// Returns List<Map> of expenseCategory.
  Future<List<Map>> expenseCategoryAndImage({String where}) async {
    final db = await database;
    return await db.rawQuery('''
         SELECT * 
         FROM ExpenseCategory
         JOIN Image 
         ON ExpenseCategory.imageId=Image.imageId 
         ${where ?? ''}
          ''');
  }

  /// Get Budgets from the database .
  ///
  /// [where] is the optional WHERE clause to select budgets. Exclude Where sting.
  ///
  /// Returns List<Map> of budgets.
  Future<List<Map>> getBudgets({String where}) async {
    final db = await database;
    return await db.rawQuery('''
         SELECT * 
         FROM Budget
         JOIN SubCategory 
         ON Budget.subCategoryId=SubCategory.subCategoryId 
         JOIN ExpenseCategory 
         ON SubCategory.expenseCategoryId=ExpenseCategory.expenseCategoryId 
         JOIN AccountCategory
         ON Budget.accountCategoryId = AccountCategory.accountCategoryId 
         JOIN Image 
         ON ExpenseCategory.imageId=Image.imageId 
         JOIN Currency 
         ON AccountCategory.currencyId=Currency.currencyId 
         ${where ?? ''}
          ''');
  }
}
