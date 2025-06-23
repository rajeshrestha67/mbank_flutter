import 'package:floor/floor.dart';
import 'package:mbank_app_flutter/support/database/dao/CustomerDetailsDao.dart';
import 'package:mbank_app_flutter/support/database/dao/ShareDetailsDao.dart';
import 'package:mbank_app_flutter/support/database/type_converter/CustomerDetailAccountTypeConverter.dart';
import 'package:mbank_app_flutter/ui/MoreServices/profileDetails/view/share/model/ShareDetails.dart';

import 'package:sqflite/sqflite.dart' as sqflite;
import 'dart:async';

import '../../network/apiResponse/customerDetailResponse/CustomerDetails.dart';

part 'database.g.dart';

@TypeConverters([CustomerDetailAccountTypeConverter])
@Database(version: 2, entities: [CustomerDetails, ShareDetails])
abstract class AppDatabase extends FloorDatabase {
  CustomerDetailsDao get customerDetailsDao;

  ShareDetailsDao get shareDetailsDao;
}
