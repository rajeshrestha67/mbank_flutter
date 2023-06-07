import 'package:mbank_app_flutter/support/database/database.dart';

class AppDatabaseHelper {
  static AppDatabase? database;
  String databaseName = "my_mbank_database.db";

  Future<AppDatabase> getDatabaseInstance() async {
    /*if (database == null) {
      database = await $FloorAppDatabase.databaseBuilder(databaseName).build();
    }*/

    database ??= await $FloorAppDatabase.databaseBuilder(databaseName).build();
    return database!;
  }
}



