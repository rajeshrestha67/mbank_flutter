import 'package:floor/floor.dart';
import 'package:mbank_app_flutter/support/database/dao/CustomerDetailsDao.dart';
import 'package:mbank_app_flutter/support/database/type_converter/CustomerDetailAccountTypeConverter.dart';

import 'package:sqflite/sqflite.dart' as sqflite;
import 'package:path/path.dart';
import 'dart:async';

import '../../network/apiResponse/customerDetailResponse/CustomerDetails.dart';

part 'database.g.dart';

@TypeConverters([CustomerDetailAccountTypeConverter])
@Database(version: 1, entities: [CustomerDetails])
abstract class AppDatabase extends FloorDatabase {
  CustomerDetailsDao get customerDetailsDao;
}
