import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_ne.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
      : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
    delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
  ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('ne')
  ];

  /// No description provided for @login.
  ///
  /// In en, this message translates to:
  /// **'Login'**
  String get login;

  /// No description provided for @register.
  ///
  /// In en, this message translates to:
  /// **'Register'**
  String get register;

  /// No description provided for @welcomeTo.
  ///
  /// In en, this message translates to:
  /// **'Welcome To'**
  String get welcomeTo;

  /// No description provided for @enterYourCredentialsBelowToLogin.
  ///
  /// In en, this message translates to:
  /// **'Enter your credentials below to login'**
  String get enterYourCredentialsBelowToLogin;

  /// No description provided for @mobileNumber.
  ///
  /// In en, this message translates to:
  /// **'Mobile Number'**
  String get mobileNumber;

  /// No description provided for @password.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get password;

  /// No description provided for @quickService.
  ///
  /// In en, this message translates to:
  /// **'Quick Service'**
  String get quickService;

  /// No description provided for @forgotPassword.
  ///
  /// In en, this message translates to:
  /// **'Forgot Password?'**
  String get forgotPassword;

  /// No description provided for @loginHelp.
  ///
  /// In en, this message translates to:
  /// **'Login Help'**
  String get loginHelp;

  /// No description provided for @faq.
  ///
  /// In en, this message translates to:
  /// **'FAQ'**
  String get faq;

  /// No description provided for @changeToNepali.
  ///
  /// In en, this message translates to:
  /// **'Change to Nepali'**
  String get changeToNepali;

  /// No description provided for @changeToEnglish.
  ///
  /// In en, this message translates to:
  /// **'Change to English'**
  String get changeToEnglish;

  /// No description provided for @signInConsent.
  ///
  /// In en, this message translates to:
  /// **'I hereby declare to accept the given policies'**
  String get signInConsent;

  /// No description provided for @appName.
  ///
  /// In en, this message translates to:
  /// **'mBank Smart App'**
  String get appName;

  /// No description provided for @customerNameTest.
  ///
  /// In en, this message translates to:
  /// **'Barkha Budhathoki'**
  String get customerNameTest;

  /// No description provided for @customerNumberTest.
  ///
  /// In en, this message translates to:
  /// **'9861155515'**
  String get customerNumberTest;

  /// No description provided for @demoAccountNo.
  ///
  /// In en, this message translates to:
  /// **'001appdemoaccount'**
  String get demoAccountNo;

  /// No description provided for @demoBranch.
  ///
  /// In en, this message translates to:
  /// **'mBank HO-001'**
  String get demoBranch;

  /// No description provided for @organizationName.
  ///
  /// In en, this message translates to:
  /// **'mBank Saving and Credit Cooperative Ltd.'**
  String get organizationName;

  /// No description provided for @name.
  ///
  /// In en, this message translates to:
  /// **'Name: '**
  String get name;

  /// No description provided for @address.
  ///
  /// In en, this message translates to:
  /// **'Address: '**
  String get address;

  /// No description provided for @addressTest.
  ///
  /// In en, this message translates to:
  /// **'Kathmandu'**
  String get addressTest;

  /// No description provided for @phoneNo.
  ///
  /// In en, this message translates to:
  /// **'Phone No: '**
  String get phoneNo;

  /// No description provided for @email.
  ///
  /// In en, this message translates to:
  /// **'Email: '**
  String get email;

  /// No description provided for @amount.
  ///
  /// In en, this message translates to:
  /// **'Amount'**
  String get amount;

  /// No description provided for @remarks.
  ///
  /// In en, this message translates to:
  /// **'Remarks'**
  String get remarks;

  /// No description provided for @proceed.
  ///
  /// In en, this message translates to:
  /// **'Proceed'**
  String get proceed;

  /// No description provided for @home.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get home;

  /// No description provided for @bank.
  ///
  /// In en, this message translates to:
  /// **'Bank'**
  String get bank;

  /// No description provided for @payment.
  ///
  /// In en, this message translates to:
  /// **'Payment'**
  String get payment;

  /// No description provided for @scanAndPay.
  ///
  /// In en, this message translates to:
  /// **'Scan & Pay'**
  String get scanAndPay;

  /// No description provided for @recent.
  ///
  /// In en, this message translates to:
  /// **'Recent'**
  String get recent;

  /// No description provided for @more.
  ///
  /// In en, this message translates to:
  /// **'More'**
  String get more;

  /// No description provided for @showQr.
  ///
  /// In en, this message translates to:
  /// **'Show QR'**
  String get showQr;

  /// No description provided for @verifyYourNumber.
  ///
  /// In en, this message translates to:
  /// **'Verify Your Number'**
  String get verifyYourNumber;

  /// No description provided for @enterVerificationCodeMsg.
  ///
  /// In en, this message translates to:
  /// **'Please enter the verification code (OTP) that you received via SMS'**
  String get enterVerificationCodeMsg;

  /// No description provided for @verificationCode.
  ///
  /// In en, this message translates to:
  /// **'Verification Code (OTP)'**
  String get verificationCode;

  /// No description provided for @verify.
  ///
  /// In en, this message translates to:
  /// **'Verify'**
  String get verify;

  /// No description provided for @resend_sms_info.
  ///
  /// In en, this message translates to:
  /// **'Did not receive a SMS? Please select resend verification code (OTP) to get another one. Note : It can take couple of minutes for the SMS to arrive'**
  String get resend_sms_info;

  /// No description provided for @resend_verification_pin.
  ///
  /// In en, this message translates to:
  /// **'Resend verification Code (OTP)'**
  String get resend_verification_pin;

  /// No description provided for @pleaseTryAgain.
  ///
  /// In en, this message translates to:
  /// **'Error! Please try again'**
  String get pleaseTryAgain;

  /// No description provided for @accountInfo.
  ///
  /// In en, this message translates to:
  /// **'Account Info...'**
  String get accountInfo;

  /// No description provided for @statement.
  ///
  /// In en, this message translates to:
  /// **'Statement'**
  String get statement;

  /// No description provided for @miniStatement.
  ///
  /// In en, this message translates to:
  /// **'Mini Statement'**
  String get miniStatement;

  /// No description provided for @fullStatement.
  ///
  /// In en, this message translates to:
  /// **'Full Statement'**
  String get fullStatement;

  /// No description provided for @favorites.
  ///
  /// In en, this message translates to:
  /// **'Favorites'**
  String get favorites;

  /// No description provided for @discountCalculator.
  ///
  /// In en, this message translates to:
  /// **'Discount Calculator'**
  String get discountCalculator;

  /// No description provided for @emiCalculator.
  ///
  /// In en, this message translates to:
  /// **'EMI Calculator'**
  String get emiCalculator;

  /// No description provided for @loan.
  ///
  /// In en, this message translates to:
  /// **'Loan'**
  String get loan;

  /// No description provided for @fundTransfer.
  ///
  /// In en, this message translates to:
  /// **'Fund Transfer'**
  String get fundTransfer;

  /// No description provided for @chequeRequest.
  ///
  /// In en, this message translates to:
  /// **'Cheque Request'**
  String get chequeRequest;

  /// No description provided for @balanceInquiry.
  ///
  /// In en, this message translates to:
  /// **'Balance Inquiry'**
  String get balanceInquiry;

  /// No description provided for @requestRemit.
  ///
  /// In en, this message translates to:
  /// **'Request Remit'**
  String get requestRemit;

  /// No description provided for @npr.
  ///
  /// In en, this message translates to:
  /// **'NPR.'**
  String get npr;

  /// No description provided for @topUp.
  ///
  /// In en, this message translates to:
  /// **'TopUp'**
  String get topUp;

  /// No description provided for @profile.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get profile;

  /// No description provided for @next.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get next;

  /// No description provided for @primary.
  ///
  /// In en, this message translates to:
  /// **'Primary'**
  String get primary;

  /// No description provided for @primaryAccount.
  ///
  /// In en, this message translates to:
  /// **'Primary Account'**
  String get primaryAccount;

  /// No description provided for @star.
  ///
  /// In en, this message translates to:
  /// **'*'**
  String get star;

  /// No description provided for @done.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get done;

  /// No description provided for @letStart.
  ///
  /// In en, this message translates to:
  /// **'Let\'s Start'**
  String get letStart;

  /// No description provided for @skip.
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get skip;

  /// No description provided for @welcome.
  ///
  /// In en, this message translates to:
  /// **'Welcome'**
  String get welcome;

  /// No description provided for @currency.
  ///
  /// In en, this message translates to:
  /// **'NPR'**
  String get currency;

  /// No description provided for @uploadFromGallery.
  ///
  /// In en, this message translates to:
  /// **'Upload from Gallery'**
  String get uploadFromGallery;

  /// No description provided for @uploadFromCamera.
  ///
  /// In en, this message translates to:
  /// **'Upload from Camera'**
  String get uploadFromCamera;

  /// No description provided for @interest.
  ///
  /// In en, this message translates to:
  /// **'Interest'**
  String get interest;

  /// No description provided for @accountList.
  ///
  /// In en, this message translates to:
  /// **'Account List'**
  String get accountList;

  /// No description provided for @generalInfo.
  ///
  /// In en, this message translates to:
  /// **'General Info'**
  String get generalInfo;

  /// No description provided for @personalDetails.
  ///
  /// In en, this message translates to:
  /// **'Personal Details'**
  String get personalDetails;

  /// No description provided for @accountNo.
  ///
  /// In en, this message translates to:
  /// **'Account No: '**
  String get accountNo;

  /// No description provided for @branch.
  ///
  /// In en, this message translates to:
  /// **'Branch: '**
  String get branch;

  /// No description provided for @accountType.
  ///
  /// In en, this message translates to:
  /// **'Account Type: '**
  String get accountType;

  /// No description provided for @clientCode.
  ///
  /// In en, this message translates to:
  /// **'Client Code: '**
  String get clientCode;

  /// No description provided for @accruedInterest.
  ///
  /// In en, this message translates to:
  /// **'Accrued Interest: '**
  String get accruedInterest;

  /// No description provided for @interestRate.
  ///
  /// In en, this message translates to:
  /// **'Interest Rate: '**
  String get interestRate;

  /// No description provided for @actualBalance.
  ///
  /// In en, this message translates to:
  /// **'Actual Balance: '**
  String get actualBalance;

  /// No description provided for @smartCell.
  ///
  /// In en, this message translates to:
  /// **'SmartCell'**
  String get smartCell;

  /// No description provided for @sendMoney.
  ///
  /// In en, this message translates to:
  /// **'Send Money'**
  String get sendMoney;

  /// No description provided for @selectBeneficiary.
  ///
  /// In en, this message translates to:
  /// **'Select Beneficiary'**
  String get selectBeneficiary;

  /// No description provided for @searchNameAndAccount.
  ///
  /// In en, this message translates to:
  /// **'Search Name and Account Number'**
  String get searchNameAndAccount;

  /// No description provided for @dateTest.
  ///
  /// In en, this message translates to:
  /// **'2023-05-30 11:11:16'**
  String get dateTest;

  /// No description provided for @disclaimerContactList.
  ///
  /// In en, this message translates to:
  /// **'Disclaimer: We are accessing your contact list to make searching for numbers easier'**
  String get disclaimerContactList;

  /// No description provided for @recentTransactions.
  ///
  /// In en, this message translates to:
  /// **'Recent Transactions'**
  String get recentTransactions;

  /// No description provided for @availableBalance.
  ///
  /// In en, this message translates to:
  /// **'Available Balance'**
  String get availableBalance;

  /// No description provided for @logout.
  ///
  /// In en, this message translates to:
  /// **'Logout'**
  String get logout;

  /// No description provided for @download.
  ///
  /// In en, this message translates to:
  /// **'Download'**
  String get download;

  /// No description provided for @setting.
  ///
  /// In en, this message translates to:
  /// **'Setting'**
  String get setting;

  /// No description provided for @contactUs.
  ///
  /// In en, this message translates to:
  /// **'Contact Us'**
  String get contactUs;

  /// No description provided for @contactmBank.
  ///
  /// In en, this message translates to:
  /// **'Contact mBank'**
  String get contactmBank;

  /// No description provided for @appVersion.
  ///
  /// In en, this message translates to:
  /// **'App Version:'**
  String get appVersion;

  /// No description provided for @addBeneficiary.
  ///
  /// In en, this message translates to:
  /// **'Add Beneficiary'**
  String get addBeneficiary;

  /// No description provided for @transactionHistory.
  ///
  /// In en, this message translates to:
  /// **'Transaction History'**
  String get transactionHistory;

  /// No description provided for @enableDisableFingerPrint.
  ///
  /// In en, this message translates to:
  /// **'Enable/Disable Fingerprint'**
  String get enableDisableFingerPrint;

  /// No description provided for @search.
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get search;

  /// No description provided for @searchForServicesOrCategory.
  ///
  /// In en, this message translates to:
  /// **'Search for Services or Category'**
  String get searchForServicesOrCategory;

  /// No description provided for @getDetails.
  ///
  /// In en, this message translates to:
  /// **'Get Details'**
  String get getDetails;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @back.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get back;

  /// No description provided for @confirmTransaction.
  ///
  /// In en, this message translates to:
  /// **'Confirm Transaction'**
  String get confirmTransaction;

  /// No description provided for @confirm.
  ///
  /// In en, this message translates to:
  /// **'Confirm'**
  String get confirm;

  /// No description provided for @enterMpin.
  ///
  /// In en, this message translates to:
  /// **'Please enter your MPIN to proceed'**
  String get enterMpin;

  /// No description provided for @fingerprintOnTapDescription.
  ///
  /// In en, this message translates to:
  /// **'Tap here to open a prompt for fingerprint scanner and verify this transaction.'**
  String get fingerprintOnTapDescription;

  /// No description provided for @faceIdTapDescription.
  ///
  /// In en, this message translates to:
  /// **'Tap here to open a prompt for face id scanner and verify this transaction.'**
  String get faceIdTapDescription;

  /// No description provided for @useMpin.
  ///
  /// In en, this message translates to:
  /// **'Use MPIN'**
  String get useMpin;

  /// No description provided for @mPinDoesNotMatch.
  ///
  /// In en, this message translates to:
  /// **'mPin does not match'**
  String get mPinDoesNotMatch;

  /// No description provided for @useFingerPrint.
  ///
  /// In en, this message translates to:
  /// **'Use Fingerprint'**
  String get useFingerPrint;

  /// No description provided for @useFaceId.
  ///
  /// In en, this message translates to:
  /// **'Use Face Id'**
  String get useFaceId;

  /// No description provided for @lockSetUp.
  ///
  /// In en, this message translates to:
  /// **'Lock Setup'**
  String get lockSetUp;

  /// No description provided for @fingerPrint.
  ///
  /// In en, this message translates to:
  /// **'Fingerprint'**
  String get fingerPrint;

  /// No description provided for @fingerPrintEnable.
  ///
  /// In en, this message translates to:
  /// **'Enable Fingerprint'**
  String get fingerPrintEnable;

  /// No description provided for @fingerPrintSetUp.
  ///
  /// In en, this message translates to:
  /// **'Fingerprint Setup'**
  String get fingerPrintSetUp;

  /// No description provided for @fingerPrintTouchDescription.
  ///
  /// In en, this message translates to:
  /// **'Touch your fingerprint sensor to proceed'**
  String get fingerPrintTouchDescription;

  /// No description provided for @remindInNextLogin.
  ///
  /// In en, this message translates to:
  /// **'Remind on next login'**
  String get remindInNextLogin;

  /// No description provided for @fingerPrintEnableForLogin.
  ///
  /// In en, this message translates to:
  /// **'Enable fingerprint for login'**
  String get fingerPrintEnableForLogin;

  /// No description provided for @fingerPrintEnableForPayment.
  ///
  /// In en, this message translates to:
  /// **'Enable fingerprint for Payment'**
  String get fingerPrintEnableForPayment;

  /// No description provided for @pinLock.
  ///
  /// In en, this message translates to:
  /// **'PIN Lock'**
  String get pinLock;

  /// No description provided for @lockSetUpDescription.
  ///
  /// In en, this message translates to:
  /// **'Now use your fingerprint scanner for quick and easy access of mBank app and its services'**
  String get lockSetUpDescription;

  /// No description provided for @scanQrForPayment.
  ///
  /// In en, this message translates to:
  /// **'Scan QR code for payment'**
  String get scanQrForPayment;

  /// No description provided for @ourPartners.
  ///
  /// In en, this message translates to:
  /// **'Our Partners'**
  String get ourPartners;

  /// No description provided for @showMyQr.
  ///
  /// In en, this message translates to:
  /// **'SHOW MY QR CODE'**
  String get showMyQr;

  /// No description provided for @paymentSuccessful.
  ///
  /// In en, this message translates to:
  /// **'Payment Successful'**
  String get paymentSuccessful;

  /// No description provided for @downloadPdf.
  ///
  /// In en, this message translates to:
  /// **'Download Pdf'**
  String get downloadPdf;

  /// No description provided for @transactionDetails.
  ///
  /// In en, this message translates to:
  /// **'Transaction details'**
  String get transactionDetails;

  /// No description provided for @amountCannotBeEmpty.
  ///
  /// In en, this message translates to:
  /// **'Amount Can\'t be empty'**
  String get amountCannotBeEmpty;

  /// No description provided for @invalidMobileNumber.
  ///
  /// In en, this message translates to:
  /// **'Invalid mobile number'**
  String get invalidMobileNumber;

  /// No description provided for @destinationAccountNumber.
  ///
  /// In en, this message translates to:
  /// **'Destination Account Number'**
  String get destinationAccountNumber;

  /// No description provided for @accountHolderName.
  ///
  /// In en, this message translates to:
  /// **'Account Holders Name'**
  String get accountHolderName;

  /// No description provided for @enterName.
  ///
  /// In en, this message translates to:
  /// **'Enter Name'**
  String get enterName;

  /// No description provided for @enterAccountNumber.
  ///
  /// In en, this message translates to:
  /// **'Enter Account Number'**
  String get enterAccountNumber;

  /// No description provided for @successfullyValidated.
  ///
  /// In en, this message translates to:
  /// **'Successfully validated'**
  String get successfullyValidated;

  /// No description provided for @accessTokenExpired.
  ///
  /// In en, this message translates to:
  /// **'Access Token Expired. Please login again'**
  String get accessTokenExpired;

  /// No description provided for @ok.
  ///
  /// In en, this message translates to:
  /// **'OK'**
  String get ok;

  /// No description provided for @submit.
  ///
  /// In en, this message translates to:
  /// **'Submit'**
  String get submit;

  /// No description provided for @update.
  ///
  /// In en, this message translates to:
  /// **'Update'**
  String get update;

  /// No description provided for @realTimeBankTransfer.
  ///
  /// In en, this message translates to:
  /// **'Real Time Bank Transfer'**
  String get realTimeBankTransfer;

  /// No description provided for @internalFundTransfer.
  ///
  /// In en, this message translates to:
  /// **'Internal Fund Transfer'**
  String get internalFundTransfer;

  /// No description provided for @favouriteAccount.
  ///
  /// In en, this message translates to:
  /// **'Favourite Account'**
  String get favouriteAccount;

  /// No description provided for @favouriteAccountDescription.
  ///
  /// In en, this message translates to:
  /// **'Send Money to Favourite Account'**
  String get favouriteAccountDescription;

  /// No description provided for @internalFundTransferDescription.
  ///
  /// In en, this message translates to:
  /// **'Send Money to account maintained at same bank'**
  String get internalFundTransferDescription;

  /// No description provided for @realTimeBankTransferDescription.
  ///
  /// In en, this message translates to:
  /// **'Send Money to account maintained at different bank'**
  String get realTimeBankTransferDescription;

  /// No description provided for @loginWithBiometrics.
  ///
  /// In en, this message translates to:
  /// **'Login with biometrics'**
  String get loginWithBiometrics;

  /// No description provided for @quickPayments.
  ///
  /// In en, this message translates to:
  /// **'Quick Payments'**
  String get quickPayments;

  /// No description provided for @viewAll.
  ///
  /// In en, this message translates to:
  /// **'View All'**
  String get viewAll;

  /// No description provided for @rs.
  ///
  /// In en, this message translates to:
  /// **'Rs '**
  String get rs;

  /// No description provided for @deleteBeneficiaryMsg.
  ///
  /// In en, this message translates to:
  /// **'deleting beneficiary. Please wait...'**
  String get deleteBeneficiaryMsg;

  /// No description provided for @transactions.
  ///
  /// In en, this message translates to:
  /// **'Transactions'**
  String get transactions;

  /// No description provided for @outOf.
  ///
  /// In en, this message translates to:
  /// **'out of'**
  String get outOf;

  /// No description provided for @unableToDeleteBeneficiary.
  ///
  /// In en, this message translates to:
  /// **'Unable to delete beneficiary'**
  String get unableToDeleteBeneficiary;

  /// No description provided for @deleteBeneficiaryWarning.
  ///
  /// In en, this message translates to:
  /// **'Beneficiary will be deleted, Do you want to delete it?'**
  String get deleteBeneficiaryWarning;

  /// No description provided for @deleteBeneficiaryTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete Beneficiary?'**
  String get deleteBeneficiaryTitle;

  /// No description provided for @destinationAccountNumberError.
  ///
  /// In en, this message translates to:
  /// **'Destination account number invalid'**
  String get destinationAccountNumberError;

  /// No description provided for @accountHoldersNameErrorMsg.
  ///
  /// In en, this message translates to:
  /// **'Account holders name is Empty'**
  String get accountHoldersNameErrorMsg;

  /// No description provided for @selectBank.
  ///
  /// In en, this message translates to:
  /// **'Select Bank'**
  String get selectBank;

  /// No description provided for @amountEmptyMsg.
  ///
  /// In en, this message translates to:
  /// **'Amount cannot be empty'**
  String get amountEmptyMsg;

  /// No description provided for @transactionLimit.
  ///
  /// In en, this message translates to:
  /// **'Transaction Limit'**
  String get transactionLimit;

  /// No description provided for @maxAmountPerTransaction.
  ///
  /// In en, this message translates to:
  /// **'Maximum amount per Transaction'**
  String get maxAmountPerTransaction;

  /// No description provided for @transactionCountForToday.
  ///
  /// In en, this message translates to:
  /// **'Transaction Count For Today(NPR)'**
  String get transactionCountForToday;

  /// No description provided for @remainingCountLimit.
  ///
  /// In en, this message translates to:
  /// **'Remaining Count Limit'**
  String get remainingCountLimit;

  /// No description provided for @dailyAmount.
  ///
  /// In en, this message translates to:
  /// **'Daily Amount'**
  String get dailyAmount;

  /// No description provided for @monthlyAmount.
  ///
  /// In en, this message translates to:
  /// **'Monthly Amount'**
  String get monthlyAmount;

  /// No description provided for @available.
  ///
  /// In en, this message translates to:
  /// **'Available'**
  String get available;

  /// No description provided for @used.
  ///
  /// In en, this message translates to:
  /// **'Used'**
  String get used;

  /// No description provided for @transactionPerDay.
  ///
  /// In en, this message translates to:
  /// **'Transaction Per Day'**
  String get transactionPerDay;

  /// No description provided for @transactionAmountForToday.
  ///
  /// In en, this message translates to:
  /// **'Transaction Amount For Today(NPR)'**
  String get transactionAmountForToday;

  /// No description provided for @remainingDailyAmountLimit.
  ///
  /// In en, this message translates to:
  /// **'Remaining Daily Amount Limit'**
  String get remainingDailyAmountLimit;

  /// No description provided for @forThisMonth.
  ///
  /// In en, this message translates to:
  /// **'For this Month'**
  String get forThisMonth;

  /// No description provided for @transactionAmountForThisMonth.
  ///
  /// In en, this message translates to:
  /// **'Transaction Amount For This Month(NPR)'**
  String get transactionAmountForThisMonth;

  /// No description provided for @remainingMonthlyAmountLimit.
  ///
  /// In en, this message translates to:
  /// **'Remaining Monthly Amount Limit'**
  String get remainingMonthlyAmountLimit;

  /// No description provided for @enterYourOldPin.
  ///
  /// In en, this message translates to:
  /// **'Enter your old pin'**
  String get enterYourOldPin;

  /// No description provided for @enterYourNewPin.
  ///
  /// In en, this message translates to:
  /// **'Enter your new pin'**
  String get enterYourNewPin;

  /// No description provided for @reTypeYourNewPin.
  ///
  /// In en, this message translates to:
  /// **'Re-type your new pin'**
  String get reTypeYourNewPin;

  /// No description provided for @chooseYourPreferences.
  ///
  /// In en, this message translates to:
  /// **'Choose Your Preferences'**
  String get chooseYourPreferences;

  /// No description provided for @service.
  ///
  /// In en, this message translates to:
  /// **'Service'**
  String get service;

  /// No description provided for @transactionId.
  ///
  /// In en, this message translates to:
  /// **'Transaction Id'**
  String get transactionId;

  /// No description provided for @confirmYourPaymentDetails.
  ///
  /// In en, this message translates to:
  /// **'Confirm your payment details'**
  String get confirmYourPaymentDetails;

  /// No description provided for @doYouWantToContinue.
  ///
  /// In en, this message translates to:
  /// **'Do you want to continue?'**
  String get doYouWantToContinue;

  /// No description provided for @continue_.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get continue_;

  /// No description provided for @chooseLanguage.
  ///
  /// In en, this message translates to:
  /// **'Choose Language'**
  String get chooseLanguage;

  /// No description provided for @lightTheme.
  ///
  /// In en, this message translates to:
  /// **'Light Theme'**
  String get lightTheme;

  /// No description provided for @darkTheme.
  ///
  /// In en, this message translates to:
  /// **'Dark Theme'**
  String get darkTheme;

  /// No description provided for @english.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get english;

  /// No description provided for @nepali.
  ///
  /// In en, this message translates to:
  /// **'Nepali'**
  String get nepali;

  /// No description provided for @apply.
  ///
  /// In en, this message translates to:
  /// **'Apply'**
  String get apply;

  /// No description provided for @bankTransfer.
  ///
  /// In en, this message translates to:
  /// **'Bank Transfer'**
  String get bankTransfer;

  /// No description provided for @bankTransferDesc.
  ///
  /// In en, this message translates to:
  /// **'Safe and Secure way to \ntransfer money throughout \nfinancial organizations.'**
  String get bankTransferDesc;

  /// No description provided for @loadWalletFunds.
  ///
  /// In en, this message translates to:
  /// **'Load Wallet & Funds'**
  String get loadWalletFunds;

  /// No description provided for @loadWalletFundsDesc.
  ///
  /// In en, this message translates to:
  /// **'Quickly refill your digital wallet while \nrunning low or transfer Funds into \nyour accounts'**
  String get loadWalletFundsDesc;

  /// No description provided for @scanPay.
  ///
  /// In en, this message translates to:
  /// **'Scan & Pay'**
  String get scanPay;

  /// No description provided for @scanPayDesc.
  ///
  /// In en, this message translates to:
  /// **'Scan QR code and pay for \nitems you buy without any \nworries'**
  String get scanPayDesc;

  /// No description provided for @noDataFound.
  ///
  /// In en, this message translates to:
  /// **'No Data Found'**
  String get noDataFound;

  /// No description provided for @loadingTransactionHistory.
  ///
  /// In en, this message translates to:
  /// **'Loading Transaction History'**
  String get loadingTransactionHistory;

  /// No description provided for @noTransactionHistory.
  ///
  /// In en, this message translates to:
  /// **'No transaction history found for the selected dates.'**
  String get noTransactionHistory;

  /// No description provided for @transactionIdentifier.
  ///
  /// In en, this message translates to:
  /// **'Transaction Identifier'**
  String get transactionIdentifier;

  /// No description provided for @status.
  ///
  /// In en, this message translates to:
  /// **'Status'**
  String get status;

  /// No description provided for @transactionAmount.
  ///
  /// In en, this message translates to:
  /// **'Transaction Amount'**
  String get transactionAmount;

  /// No description provided for @toupCashback.
  ///
  /// In en, this message translates to:
  /// **'Top up Cashback'**
  String get toupCashback;

  /// No description provided for @totalPayingAmount.
  ///
  /// In en, this message translates to:
  /// **'Total Paying Amount'**
  String get totalPayingAmount;

  /// No description provided for @destinationAccountNumberIsRequired.
  ///
  /// In en, this message translates to:
  /// **'Destination Account Number is Required'**
  String get destinationAccountNumberIsRequired;

  /// No description provided for @accountHoldersNameIsRequired.
  ///
  /// In en, this message translates to:
  /// **'Account Holder\'s name is required'**
  String get accountHoldersNameIsRequired;

  /// No description provided for @amountIsRequired.
  ///
  /// In en, this message translates to:
  /// **'Amount is Required'**
  String get amountIsRequired;

  /// No description provided for @transactionTime.
  ///
  /// In en, this message translates to:
  /// **'Transaction Time'**
  String get transactionTime;

  /// No description provided for @charge.
  ///
  /// In en, this message translates to:
  /// **'Charge'**
  String get charge;

  /// No description provided for @transactionSuccessful.
  ///
  /// In en, this message translates to:
  /// **'Transaction successful'**
  String get transactionSuccessful;

  /// No description provided for @bankName.
  ///
  /// In en, this message translates to:
  /// **'Bank Name'**
  String get bankName;

  /// No description provided for @accountNumber.
  ///
  /// In en, this message translates to:
  /// **'Account Number'**
  String get accountNumber;

  /// No description provided for @initiator.
  ///
  /// In en, this message translates to:
  /// **'Initiator'**
  String get initiator;

  /// No description provided for @receiversAccountNumber.
  ///
  /// In en, this message translates to:
  /// **'Receiver\'s Account Number'**
  String get receiversAccountNumber;

  /// No description provided for @pleaseAlignQr_withinTheFrame.
  ///
  /// In en, this message translates to:
  /// **'Please align QR within the frame'**
  String get pleaseAlignQr_withinTheFrame;

  /// No description provided for @loadWallet.
  ///
  /// In en, this message translates to:
  /// **'Load Wallet'**
  String get loadWallet;

  /// No description provided for @mobileBanking.
  ///
  /// In en, this message translates to:
  /// **'Mobile Banking'**
  String get mobileBanking;

  /// No description provided for @mobileBankingDescription.
  ///
  /// In en, this message translates to:
  /// **'You can load fund instantly from mobile banking.'**
  String get mobileBankingDescription;

  /// No description provided for @internetBanking.
  ///
  /// In en, this message translates to:
  /// **'Internet Banking'**
  String get internetBanking;

  /// No description provided for @internetBankingDescription.
  ///
  /// In en, this message translates to:
  /// **'You can load fund instantly from internet banking.'**
  String get internetBankingDescription;

  /// No description provided for @loadViaCard.
  ///
  /// In en, this message translates to:
  /// **'Load via card'**
  String get loadViaCard;

  /// No description provided for @loadViaCardDescription.
  ///
  /// In en, this message translates to:
  /// **'You can load fund instantly from card.'**
  String get loadViaCardDescription;

  /// No description provided for @loadFund.
  ///
  /// In en, this message translates to:
  /// **'Load Fund'**
  String get loadFund;

  /// No description provided for @connectIPS.
  ///
  /// In en, this message translates to:
  /// **'ConnectIPS'**
  String get connectIPS;

  /// No description provided for @connectIPSDescription.
  ///
  /// In en, this message translates to:
  /// **'You can load fund instantly from connectIPS.'**
  String get connectIPSDescription;

  /// No description provided for @beneficiaryAdded.
  ///
  /// In en, this message translates to:
  /// **'Beneficiary added.'**
  String get beneficiaryAdded;

  /// No description provided for @beneficiaryDeleted.
  ///
  /// In en, this message translates to:
  /// **'Beneficiary Deleted'**
  String get beneficiaryDeleted;

  /// No description provided for @beneficiaryUpdated.
  ///
  /// In en, this message translates to:
  /// **'Beneficiary Updated'**
  String get beneficiaryUpdated;

  /// No description provided for @mPinResetDesc.
  ///
  /// In en, this message translates to:
  /// **'You can use your registered number for requesting OTP to reset your MPIN'**
  String get mPinResetDesc;

  /// No description provided for @enterMobileNumber.
  ///
  /// In en, this message translates to:
  /// **'Enter Mobile Number'**
  String get enterMobileNumber;

  /// No description provided for @accountNumberIsRequired.
  ///
  /// In en, this message translates to:
  /// **'Account Number is Required'**
  String get accountNumberIsRequired;

  /// No description provided for @mobileNumberIsRequired.
  ///
  /// In en, this message translates to:
  /// **'Mobile Number is Required'**
  String get mobileNumberIsRequired;

  /// No description provided for @selectCounter.
  ///
  /// In en, this message translates to:
  /// **'Select Counter'**
  String get selectCounter;

  /// No description provided for @enterCustomerId.
  ///
  /// In en, this message translates to:
  /// **'Enter Customer Id'**
  String get enterCustomerId;

  /// No description provided for @selectMonth.
  ///
  /// In en, this message translates to:
  /// **'Select Month'**
  String get selectMonth;

  /// No description provided for @newPinIsRequired.
  ///
  /// In en, this message translates to:
  /// **'New pin is required'**
  String get newPinIsRequired;

  /// No description provided for @confirmPinIsRequired.
  ///
  /// In en, this message translates to:
  /// **'Confirm pin is required'**
  String get confirmPinIsRequired;

  /// No description provided for @confirmPinDoesNotMatch.
  ///
  /// In en, this message translates to:
  /// **'Confirm pin doesn\'t match'**
  String get confirmPinDoesNotMatch;

  /// No description provided for @changePassword.
  ///
  /// In en, this message translates to:
  /// **'Change Password'**
  String get changePassword;

  /// No description provided for @mPinChangedMsg.
  ///
  /// In en, this message translates to:
  /// **'mPin reset successfully. Please login with new pin'**
  String get mPinChangedMsg;

  /// No description provided for @mPinLengthWarning.
  ///
  /// In en, this message translates to:
  /// **'PIN must be between 4 and 6 digits'**
  String get mPinLengthWarning;

  /// No description provided for @mPinDoesntMatchWithNewPin.
  ///
  /// In en, this message translates to:
  /// **'Pin doesn\'t matched with new pin'**
  String get mPinDoesntMatchWithNewPin;

  /// No description provided for @pleaseSelectBranch.
  ///
  /// In en, this message translates to:
  /// **'Please select branch'**
  String get pleaseSelectBranch;

  /// No description provided for @otpVerified.
  ///
  /// In en, this message translates to:
  /// **'Otp verified'**
  String get otpVerified;

  /// No description provided for @mPinLengthMsg.
  ///
  /// In en, this message translates to:
  /// **'Please enter your new mPin. It should be between 4 to 6 digits long.'**
  String get mPinLengthMsg;

  /// No description provided for @somethingWentWrong.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong'**
  String get somethingWentWrong;

  /// No description provided for @balanceOfDate.
  ///
  /// In en, this message translates to:
  /// **'Balance of Date'**
  String get balanceOfDate;

  /// No description provided for @to.
  ///
  /// In en, this message translates to:
  /// **'to'**
  String get to;

  /// No description provided for @openingBalance.
  ///
  /// In en, this message translates to:
  /// **'Opening Balance'**
  String get openingBalance;

  /// No description provided for @closingBalance.
  ///
  /// In en, this message translates to:
  /// **'Closing Balance'**
  String get closingBalance;

  /// No description provided for @debit.
  ///
  /// In en, this message translates to:
  /// **'Debit'**
  String get debit;

  /// No description provided for @credit.
  ///
  /// In en, this message translates to:
  /// **'Credit'**
  String get credit;

  /// No description provided for @date.
  ///
  /// In en, this message translates to:
  /// **'Date'**
  String get date;

  /// No description provided for @scNumber.
  ///
  /// In en, this message translates to:
  /// **'SC Number'**
  String get scNumber;

  /// No description provided for @counter.
  ///
  /// In en, this message translates to:
  /// **'Counter'**
  String get counter;

  /// No description provided for @consumerID.
  ///
  /// In en, this message translates to:
  /// **'Consumer ID'**
  String get consumerID;

  /// No description provided for @scNumberIsRequired.
  ///
  /// In en, this message translates to:
  /// **'SC Number is Required'**
  String get scNumberIsRequired;

  /// No description provided for @consumerIdIsRequired.
  ///
  /// In en, this message translates to:
  /// **'Consumer ID is Required'**
  String get consumerIdIsRequired;

  /// No description provided for @nophonenumberavailable.
  ///
  /// In en, this message translates to:
  /// **'No phone number available'**
  String get nophonenumberavailable;

  /// No description provided for @countryExtensionCodePhoneNumber.
  ///
  /// In en, this message translates to:
  /// **'+977'**
  String get countryExtensionCodePhoneNumber;

  /// No description provided for @makeAdvancePayment.
  ///
  /// In en, this message translates to:
  /// **'Make Advance Payment'**
  String get makeAdvancePayment;

  /// No description provided for @advanceAmountIsEmpty.
  ///
  /// In en, this message translates to:
  /// **'Advance amount is empty'**
  String get advanceAmountIsEmpty;

  /// No description provided for @clientName.
  ///
  /// In en, this message translates to:
  /// **'Enter Client Name'**
  String get clientName;

  /// No description provided for @clientId.
  ///
  /// In en, this message translates to:
  /// **'Enter Client id'**
  String get clientId;

  /// No description provided for @selectBroker.
  ///
  /// In en, this message translates to:
  /// **'Select Broker'**
  String get selectBroker;

  /// No description provided for @bookNow.
  ///
  /// In en, this message translates to:
  /// **'Book Now'**
  String get bookNow;

  /// No description provided for @selectBoardingPoint.
  ///
  /// In en, this message translates to:
  /// **'Select Boarding Point'**
  String get selectBoardingPoint;

  /// No description provided for @fullName.
  ///
  /// In en, this message translates to:
  /// **'Full Name'**
  String get fullName;

  /// No description provided for @validEmail.
  ///
  /// In en, this message translates to:
  /// **'Enter valid email address'**
  String get validEmail;

  /// No description provided for @selectDistrict.
  ///
  /// In en, this message translates to:
  /// **'Select District'**
  String get selectDistrict;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'ne'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'ne':
      return AppLocalizationsNe();
  }

  throw FlutterError(
      'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
      'an issue with the localizations generation tool. Please file an issue '
      'on GitHub with a reproducible sample app and the gen-l10n configuration '
      'that was used.');
}
