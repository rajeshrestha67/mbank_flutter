// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'database.dart';

// **************************************************************************
// FloorGenerator
// **************************************************************************

abstract class $AppDatabaseBuilderContract {
  /// Adds migrations to the builder.
  $AppDatabaseBuilderContract addMigrations(List<Migration> migrations);

  /// Adds a database [Callback] to the builder.
  $AppDatabaseBuilderContract addCallback(Callback callback);

  /// Creates the database and initializes it.
  Future<AppDatabase> build();
}

// ignore: avoid_classes_with_only_static_members
class $FloorAppDatabase {
  /// Creates a database builder for a persistent database.
  /// Once a database is built, you should keep a reference to it and re-use it.
  static $AppDatabaseBuilderContract databaseBuilder(String name) =>
      _$AppDatabaseBuilder(name);

  /// Creates a database builder for an in memory database.
  /// Information stored in an in memory database disappears when the process is killed.
  /// Once a database is built, you should keep a reference to it and re-use it.
  static $AppDatabaseBuilderContract inMemoryDatabaseBuilder() =>
      _$AppDatabaseBuilder(null);
}

class _$AppDatabaseBuilder implements $AppDatabaseBuilderContract {
  _$AppDatabaseBuilder(this.name);

  final String? name;

  final List<Migration> _migrations = [];

  Callback? _callback;

  @override
  $AppDatabaseBuilderContract addMigrations(List<Migration> migrations) {
    _migrations.addAll(migrations);
    return this;
  }

  @override
  $AppDatabaseBuilderContract addCallback(Callback callback) {
    _callback = callback;
    return this;
  }

  @override
  Future<AppDatabase> build() async {
    final path = name != null
        ? await sqfliteDatabaseFactory.getDatabasePath(name!)
        : ':memory:';
    final database = _$AppDatabase();
    database.database = await database.open(
      path,
      _migrations,
      _callback,
    );
    return database;
  }
}

class _$AppDatabase extends AppDatabase {
  _$AppDatabase([StreamController<String>? listener]) {
    changeListener = listener ?? StreamController<String>.broadcast();
  }

  CustomerDetailsDao? _customerDetailsDaoInstance;

  ShareDetailsDao? _shareDetailsDaoInstance;

  Future<sqflite.Database> open(
    String path,
    List<Migration> migrations, [
    Callback? callback,
  ]) async {
    final databaseOptions = sqflite.OpenDatabaseOptions(
      version: 2,
      onConfigure: (database) async {
        await database.execute('PRAGMA foreign_keys = ON');
        await callback?.onConfigure?.call(database);
      },
      onOpen: (database) async {
        await callback?.onOpen?.call(database);
      },
      onUpgrade: (database, startVersion, endVersion) async {
        await MigrationAdapter.runMigrations(
            database, startVersion, endVersion, migrations);

        await callback?.onUpgrade?.call(database, startVersion, endVersion);
      },
      onCreate: (database, version) async {
        await database.execute(
            'CREATE TABLE IF NOT EXISTS `CustomerDetails` (`fullName` TEXT, `addressOne` TEXT, `mobileNumber` TEXT NOT NULL, `firstName` TEXT, `addressTwo` TEXT, `middleName` TEXT, `lastName` TEXT, `city` TEXT, `state` TEXT, `email` TEXT, `bank` TEXT, `bankBranch` TEXT, `alertType` INTEGER, `mobileBanking` INTEGER, `smsService` INTEGER, `bankBranchCode` TEXT, `appVerification` INTEGER, `beneficiaryFlag` INTEGER, `deviceToken` TEXT, `bankCode` TEXT, `accountDetail` TEXT, `oauthTokenCount` INTEGER, `firebaseToken` INTEGER, `gender` TEXT, `dateOfBirth` TEXT, `imageUrl` TEXT, `otpString` TEXT, `bankTransferOtp` INTEGER, `unseenNotificationCount` INTEGER, `idtype` TEXT, `idnumber` TEXT, `isEtellerEnabled` TEXT, `registered` INTEGER, PRIMARY KEY (`mobileNumber`))');
        await database.execute(
            'CREATE TABLE IF NOT EXISTS `ShareDetails` (`profileId` TEXT, `creationDateNP` TEXT, `accountNumber` TEXT, `balance` TEXT, `kittaNumber` TEXT, PRIMARY KEY (`accountNumber`))');

        await callback?.onCreate?.call(database, version);
      },
    );
    return sqfliteDatabaseFactory.openDatabase(path, options: databaseOptions);
  }

  @override
  CustomerDetailsDao get customerDetailsDao {
    return _customerDetailsDaoInstance ??=
        _$CustomerDetailsDao(database, changeListener);
  }

  @override
  ShareDetailsDao get shareDetailsDao {
    return _shareDetailsDaoInstance ??=
        _$ShareDetailsDao(database, changeListener);
  }
}

class _$CustomerDetailsDao extends CustomerDetailsDao {
  _$CustomerDetailsDao(
    this.database,
    this.changeListener,
  )   : _queryAdapter = QueryAdapter(database),
        _customerDetailsInsertionAdapter = InsertionAdapter(
            database,
            'CustomerDetails',
            (CustomerDetails item) => <String, Object?>{
                  'fullName': item.fullName,
                  'addressOne': item.addressOne,
                  'mobileNumber': item.mobileNumber,
                  'firstName': item.firstName,
                  'addressTwo': item.addressTwo,
                  'middleName': item.middleName,
                  'lastName': item.lastName,
                  'city': item.city,
                  'state': item.state,
                  'email': item.email,
                  'bank': item.bank,
                  'bankBranch': item.bankBranch,
                  'alertType':
                      item.alertType == null ? null : (item.alertType! ? 1 : 0),
                  'mobileBanking': item.mobileBanking == null
                      ? null
                      : (item.mobileBanking! ? 1 : 0),
                  'smsService': item.smsService == null
                      ? null
                      : (item.smsService! ? 1 : 0),
                  'bankBranchCode': item.bankBranchCode,
                  'appVerification': item.appVerification == null
                      ? null
                      : (item.appVerification! ? 1 : 0),
                  'beneficiaryFlag': item.beneficiaryFlag == null
                      ? null
                      : (item.beneficiaryFlag! ? 1 : 0),
                  'deviceToken': item.deviceToken,
                  'bankCode': item.bankCode,
                  'accountDetail': _customerDetailAccountTypeConverter
                      .encode(item.accountDetail),
                  'oauthTokenCount': item.oauthTokenCount,
                  'firebaseToken': item.firebaseToken == null
                      ? null
                      : (item.firebaseToken! ? 1 : 0),
                  'gender': item.gender,
                  'dateOfBirth': item.dateOfBirth,
                  'imageUrl': item.imageUrl,
                  'otpString': item.otpString,
                  'bankTransferOtp': item.bankTransferOtp == null
                      ? null
                      : (item.bankTransferOtp! ? 1 : 0),
                  'unseenNotificationCount': item.unseenNotificationCount,
                  'idtype': item.idtype,
                  'idnumber': item.idnumber,
                  'isEtellerEnabled': item.isEtellerEnabled,
                  'registered': item.registered == null
                      ? null
                      : (item.registered! ? 1 : 0)
                });

  final sqflite.DatabaseExecutor database;

  final StreamController<String> changeListener;

  final QueryAdapter _queryAdapter;

  final InsertionAdapter<CustomerDetails> _customerDetailsInsertionAdapter;

  @override
  Future<List<CustomerDetails>> getAllCustomerDetails() async {
    return _queryAdapter.queryList('SELECT * FROM CustomerDetails',
        mapper: (Map<String, Object?> row) => CustomerDetails(
            fullName: row['fullName'] as String?,
            addressOne: row['addressOne'] as String?,
            mobileNumber: row['mobileNumber'] as String,
            firstName: row['firstName'] as String?,
            addressTwo: row['addressTwo'] as String?,
            middleName: row['middleName'] as String?,
            lastName: row['lastName'] as String?,
            city: row['city'] as String?,
            state: row['state'] as String?,
            email: row['email'] as String?,
            bank: row['bank'] as String?,
            bankBranch: row['bankBranch'] as String?,
            alertType: row['alertType'] == null
                ? null
                : (row['alertType'] as int) != 0,
            mobileBanking: row['mobileBanking'] == null
                ? null
                : (row['mobileBanking'] as int) != 0,
            smsService: row['smsService'] == null
                ? null
                : (row['smsService'] as int) != 0,
            bankBranchCode: row['bankBranchCode'] as String?,
            appVerification: row['appVerification'] == null
                ? null
                : (row['appVerification'] as int) != 0,
            beneficiaryFlag: row['beneficiaryFlag'] == null
                ? null
                : (row['beneficiaryFlag'] as int) != 0,
            deviceToken: row['deviceToken'] as String?,
            bankCode: row['bankCode'] as String?,
            accountDetail: _customerDetailAccountTypeConverter
                .decode(row['accountDetail'] as String),
            oauthTokenCount: row['oauthTokenCount'] as int?,
            firebaseToken: row['firebaseToken'] == null
                ? null
                : (row['firebaseToken'] as int) != 0,
            gender: row['gender'] as String?,
            dateOfBirth: row['dateOfBirth'] as String?,
            imageUrl: row['imageUrl'] as String?,
            otpString: row['otpString'] as String?,
            bankTransferOtp: row['bankTransferOtp'] == null
                ? null
                : (row['bankTransferOtp'] as int) != 0,
            unseenNotificationCount: row['unseenNotificationCount'] as int?,
            idtype: row['idtype'] as String?,
            idnumber: row['idnumber'] as String?,
            isEtellerEnabled: row['isEtellerEnabled'] as String?,
            registered: row['registered'] == null
                ? null
                : (row['registered'] as int) != 0));
  }

  @override
  Future<void> deleteAllCustomerDetails() async {
    await _queryAdapter.queryNoReturn('DELETE FROM CustomerDetails');
  }

  @override
  Future<void> insertCustomerDetails(CustomerDetails customerDetails) async {
    await _customerDetailsInsertionAdapter.insert(
        customerDetails, OnConflictStrategy.replace);
  }
}

class _$ShareDetailsDao extends ShareDetailsDao {
  _$ShareDetailsDao(
    this.database,
    this.changeListener,
  )   : _queryAdapter = QueryAdapter(database),
        _shareDetailsInsertionAdapter = InsertionAdapter(
            database,
            'ShareDetails',
            (ShareDetails item) => <String, Object?>{
                  'profileId': item.profileId,
                  'creationDateNP': item.creationDateNP,
                  'accountNumber': item.accountNumber,
                  'balance': item.balance,
                  'kittaNumber': item.kittaNumber
                });

  final sqflite.DatabaseExecutor database;

  final StreamController<String> changeListener;

  final QueryAdapter _queryAdapter;

  final InsertionAdapter<ShareDetails> _shareDetailsInsertionAdapter;

  @override
  Future<List<ShareDetails>> getAllShareDetails() async {
    return _queryAdapter.queryList('SELECT * FROM ShareDetails',
        mapper: (Map<String, Object?> row) => ShareDetails(
            profileId: row['profileId'] as String?,
            creationDateNP: row['creationDateNP'] as String?,
            accountNumber: row['accountNumber'] as String?,
            balance: row['balance'] as String?,
            kittaNumber: row['kittaNumber'] as String?));
  }

  @override
  Future<void> deleteAllShareDetails() async {
    await _queryAdapter.queryNoReturn('DELETE * FROM ShareDetails');
  }

  @override
  Future<void> insertShareDetails(ShareDetails shareDetails) async {
    await _shareDetailsInsertionAdapter.insert(
        shareDetails, OnConflictStrategy.replace);
  }

  @override
  Future<void> insertShareDetailsList(
      List<ShareDetails> shareDetailList) async {
    await _shareDetailsInsertionAdapter.insertList(
        shareDetailList, OnConflictStrategy.replace);
  }
}

// ignore_for_file: unused_element
final _customerDetailAccountTypeConverter =
    CustomerDetailAccountTypeConverter();
