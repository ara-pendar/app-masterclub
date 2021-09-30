import 'package:flutter/material.dart';

/// Manage Table Database for each version of Database.
class TableDatabase {
  /// Get queries string of create tables.
  ///
  /// [version] is version of database. version should be non-null.
  ///
  /// Return List<String> of queries.
  static List<String> getTables({@required int version}) {
    assert(version != null);
    return [
      //user Table
      '''
        CREATE TABLE IF NOT EXISTS User( 
           userId INTEGER PRIMARY KEY, 
           userName TEXT not null,
           userPassword TEXT not null,
           userFirstName TEXT not null,
           userFamily TEXT not null,
           userNationalCode TEXT ,
           userBranchName TEXT ,
           userCodeMedicalCouncil TEXT ,
           userBranchAddress TEXT ,
           userCityId INTEGER,
           userCityName TEXT ,
           userStateId INTEGER ,
           userStateName TEXT ,
           userToken TEXT ,
           userMobile TEXT 
      );''',
    ];
  }
}
