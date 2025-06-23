import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:mbank_app_flutter/configs/Palette.dart';
import 'package:mbank_app_flutter/network/ErrorHandler.dart';
import 'package:mbank_app_flutter/network/base/GlobalApiResponseState.dart';
import 'package:mbank_app_flutter/support/ConfigConstants/AppConstants.dart';
import 'package:mbank_app_flutter/support/RouteTransition/route_transition.dart';
import 'package:mbank_app_flutter/support/decoration/TextStyleManager.dart';
import 'package:mbank_app_flutter/support/exceptions/AppException.dart';
import 'package:mbank_app_flutter/support/utils/extensions/AppLog.dart';
import 'package:mbank_app_flutter/support/utils/extensions/BuildContextExtensions.dart';
import 'package:mbank_app_flutter/support/utils/managers/ImageManager.dart';
import 'package:mbank_app_flutter/ui/BankingServices/amountLimit/AmountLimitView.dart';
import 'package:mbank_app_flutter/ui/Login/LoginQuickServices/contact_mbank/contact_mbank.dart';
import 'package:mbank_app_flutter/ui/Login/LoginQuickServices/coop/ContactCoopScreen.dart';
import 'package:mbank_app_flutter/ui/MoreServices/beneficiary/SelectBeneficiaryView.dart';
import 'package:mbank_app_flutter/ui/MoreServices/biometricSetup/BiometricSetupView.dart';
import 'package:mbank_app_flutter/ui/MoreServices/transactionHistory/transactionHistoryView.dart';
import 'package:mbank_app_flutter/ui/MoreServices/change_mPin/change_mPin.dart';
import 'package:mbank_app_flutter/ui/dashboard/home/bloc/customerDetailBloc/customer_detail_bloc.dart';
import 'package:mbank_app_flutter/ui/dashboard/home/bloc/customerDetailBloc/customer_detail_event.dart';
import 'package:mbank_app_flutter/ui/dashboard/home/bloc/customerDetailBloc/customer_detail_state.dart';
import 'package:mbank_app_flutter/ui/dashboard/home/bloc/customerDetailBloc/repository/CustomerDetailsRepository.dart';
import 'package:mbank_app_flutter/ui/dashboard/more/widget/gesture_detector.dart';
import 'package:mbank_app_flutter/ui/MoreServices/modeSetting/mode_setting.dart';
import '../../../configs/Dimens.dart';
import '../../../network/apiResponse/BeneficiaryResponseDetails.dart';
import '../../../network/apiResponse/LimitResponseDetail.dart';
import '../../../network/apiResponse/customerDetailResponse/AccountDetail.dart';
import '../../../network/apiResponse/customerDetailResponse/CustomerDetails.dart';
import '../../../network/repository/AmountLimitRepository.dart';
import '../../../network/repository/HomeRepository.dart';
import '../../../support/RouteContants.dart';
import '../../customContainerDesign/abstract_background_painter.dart';
import '../../customContainerDesign/bottom_circular_clipper.dart';
import '../../widgets/accounts/bloc/AccountBloc.dart';
import '../../widgets/accounts/repository/AccountRepository.dart';
import '../home/bloc/HomeBloc.dart';
import '../home/bloc/HomeEvent.dart';
import '../widget/BankBannerView.dart';

class More extends StatelessWidget {
  const More({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: MultiRepositoryProvider(
          providers: [
            RepositoryProvider<CustomerDetailsRepository>(create: (context) => CustomerDetailsRepository()),
            RepositoryProvider(create: (context) => AmountLimitRepository()),
          ],
          child: MultiBlocProvider(
            providers: [
              BlocProvider<CustomerDetailBloc>(create: (context) => CustomerDetailBloc(repository: context.read<CustomerDetailsRepository>()) /*..add(FetchCustomerDetailFromDBEvent())*/),
              BlocProvider<AccountBloc>(create: (context) => AccountBloc(accountRepository: context.read<AccountRepository>())),
            ],
            child: const MorePage(),
          ),
        ),
      ),
    );
  }
}

class MorePage extends StatefulWidget {
  const MorePage({super.key});

  @override
  State<MorePage> createState() => _MorePageState();
}

class _MorePageState extends State<MorePage> {
  final color = Colors.grey.shade300;

  bool isSelectBranch = false;

  //Object data from Beneficiary
  late BeneficiaryDetails selectedBeneficiary;

  // Text Controller
  TextEditingController accountNumberController = TextEditingController();
  TextEditingController accountHolderController = TextEditingController();
  String branchName = 'Select Branch';

  late AccountDetail selectedAccount;
  bool selectedAccountError = false;

  CustomerDetails? customerDetails;
  late LimitResponseDetail limitResponseDetail;

  @override
  void initState() {
    super.initState();
    context.read<CustomerDetailBloc>().add(FetchCustomerDetailFromDBEvent());
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<CustomerDetailBloc, GlobalApiResponseState>(
      listener: (context, state) {
        switch (state.status) {
          case GlobalApiStatus.completed:
            /*
                fetch customer details from db
                */
            if (state is FetchCustomerDetailFromDbSuccessState) {
              AppLog.i("MoreView", "customer details from db: ${jsonEncode(customerDetails)}");
              setState(() {
                customerDetails = state.data;
              });
            }

            break;

          case GlobalApiStatus.error:
            ErrorHandler.handleError(state.exception ?? AppException("Something went wrong"));
            break;

          default:
        }
      },
      child: SingleChildScrollView(
        scrollDirection: Axis.vertical,
        child: Container(
          color: context.backgroundColor,
          width: MediaQuery.of(context).size.width,
          child: Column(
            children: [
              userDetail(),
              basicInformation(),
              securitySetting(),
              generalSetting(),
              others(),
              const SizedBox(height: 100),
            ],
          ),
        ),
      ),
    );
  }

  Widget userDetail() {
    return Padding(
      padding: const EdgeInsets.all(padding),
      child: Row(
        children: [
          GestureDetector(
            onTap: () {
              Navigator.of(context).push(profileDetailViewRoute());
            },
            child: SizedBox(
              child: ImageManager().loadUserImage(AppConstants.baseUrl + (customerDetails?.imageUrl ?? ""), 50),
            ),
          ),
          const SizedBox(width: halfPadding),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                customerDetails?.fullName ?? "",
                style: largeTextStyle(context.regularTextColor, true),
              ),
              Text(
                customerDetails?.mobileNumber ?? "",
                style: semiMediumTextStyle(context.regularTextColor, false),
              ),
            ],
          )
        ],
      ),
    );
  }

  Widget basicInformation() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: mediumMarin),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "User's Information",
            style: mediumTextStyleForHeading(context.regularTextColor),
          ),
          Container(
            margin: const EdgeInsets.symmetric(vertical: mediumMarin),
            decoration: BoxDecoration(
              color: context.surfaceColor,
              borderRadius: BorderRadius.circular(8.0),
              boxShadow: const [
                BoxShadow(
                  spreadRadius: 1,
                  blurRadius: 1,
                  offset: Offset(
                    2.0,
                    2.0,
                  ),
                  color: Colors.black12,
                ),
              ],
            ),
            child: Column(
              children: [
                CustomGestureDetector(
                  icon: Icons.person_add_alt_1,
                  title: "Add Beneficiary",
                  subTitle: 'Add Beneficiary to your account',
                  onTap: () {
                    Navigator.of(context).push(
                      customPageRouteBuilder(
                        SelectBeneficiaryView(
                          beneficiaryCallback: onBeneficiarySelected,
                        ),
                      ),
                    );
                  },
                  iconColor: Theme.of(context).iconTheme.color,
                  subtitleColor: Theme.of(context).textTheme.bodySmall?.color,
                ),
                Divider(
                  color: color,
                ),
                CustomGestureDetector(
                  icon: Icons.list_alt_rounded,
                  title: "Transaction History",
                  subTitle: 'View Your Transaction History Up to Now',
                  onTap: () {
                    Navigator.of(context).push(
                      customPageRouteBuilder(
                        const TransactionHistoryView(),
                      ),
                    );
                  },
                  //test
                  iconColor: Theme.of(context).iconTheme.color,

                  subtitleColor: Theme.of(context).textTheme.bodySmall?.color,
                ),
                Divider(
                  color: color,
                ),
                CustomGestureDetector(
                  icon: Icons.download_rounded,
                  title: "Downloads",
                  subTitle: 'See Your download history and download more',
                  onTap: () {},
                  iconColor: Theme.of(context).iconTheme.color,
                  subtitleColor: Theme.of(context).textTheme.bodySmall?.color,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget securitySetting() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: mediumMarin),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Security Settings",
            style: mediumTextStyleForHeading(context.regularTextColor),
          ),
          Container(
            margin: const EdgeInsets.symmetric(vertical: mediumMarin),
            decoration: BoxDecoration(
              color: context.surfaceColor,
              borderRadius: BorderRadius.circular(8.0),
              boxShadow: const [
                BoxShadow(
                  spreadRadius: 1,
                  blurRadius: 1,
                  offset: Offset(2.0, 2.0),
                  color: Colors.black12,
                ),
              ],
            ),
            child: Column(
              children: [
                CustomGestureDetector(
                  icon: Icons.fingerprint,
                  title: "Setup Biometric",
                  subTitle: 'Setup your Fingerprint and face unlock while login',
                  onTap: () {
                    Navigator.of(context).push(customPageRouteBuilder(const BiometricSetupView()));
                  },
                  iconColor: Theme.of(context).iconTheme.color,
                  subtitleColor: Theme.of(context).textTheme.bodySmall?.color,
                ),
                Divider(
                  color: color,
                ),
                CustomGestureDetector(
                  icon: Icons.change_circle_outlined,
                  title: "Change mPin",
                  subTitle: 'Change Your mPin',
                  onTap: () {
                    Navigator.of(context).push(customPageRouteBuilder(const ChangeMPin()));
                  },
                  iconColor: Theme.of(context).iconTheme.color,
                  subtitleColor: Theme.of(context).textTheme.bodySmall?.color,
                ),
                Divider(
                  color: color,
                ),
                CustomGestureDetector(
                  icon: Icons.money_off_csred_rounded,
                  title: "My limit",
                  subTitle: 'my limit',
                  onTap: () {
                    Navigator.of(context).push(customPageRouteBuilder(const AmountLimitView()));
                  },
                  iconColor: Theme.of(context).iconTheme.color,
                  subtitleColor: Theme.of(context).textTheme.bodySmall?.color,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget generalSetting() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: mediumMarin),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "General Settings",
            style: mediumTextStyleForHeading(context.regularTextColor),
          ),
          Container(
            margin: const EdgeInsets.symmetric(vertical: mediumMarin),
            decoration: BoxDecoration(
              color: context.surfaceColor,
              borderRadius: BorderRadius.circular(8.0),
              boxShadow: const [
                BoxShadow(
                  spreadRadius: 1,
                  blurRadius: 1,
                  offset: Offset(2.0, 2.0),
                  color: Colors.black12,
                ),
              ],
            ),
            child: Column(
              children: [
                CustomGestureDetector(
                  icon: Icons.settings_applications_rounded,
                  title: "Mode Settings",
                  subTitle: 'change theme to dark/light and language to \nenglish/nepali',
                  onTap: () {
                    Navigator.of(context).push(
                      customPageRouteBuilder(
                        const ModeSettingView(),
                      ),
                    );
                  },
                  iconColor: Theme.of(context).iconTheme.color,
                  subtitleColor: Theme.of(context).textTheme.bodySmall?.color,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget others() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: mediumMarin),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Others",
            style: mediumTextStyleForHeading(context.regularTextColor),
          ),
          Container(
            margin: const EdgeInsets.symmetric(vertical: mediumMarin),
            decoration: BoxDecoration(
              color: context.surfaceColor,
              borderRadius: BorderRadius.circular(8.0),
              boxShadow: const [
                BoxShadow(
                  spreadRadius: 1,
                  blurRadius: 1,
                  offset: Offset(2.0, 2.0),
                  color: Colors.black12,
                ),
              ],
            ),
            child: Column(
              children: [
                CustomGestureDetector(
                  icon: Icons.phone,
                  title: "Contact Us",
                  subTitle: 'Contact Us via phone or email',
                  onTap: () {
                    Navigator.of(context).push(
                      customPageRouteBuilder(const CoopContactScreen()),
                    );
                  },
                  iconColor: Theme.of(context).iconTheme.color,
                  subtitleColor: Theme.of(context).textTheme.bodySmall?.color,
                ),
                Divider(
                  color: color,
                ),
                CustomGestureDetector(
                  icon: Icons.perm_phone_msg_rounded,
                  title: "Contact mBank",
                  subTitle: 'Contact mBank Technology',
                  onTap: () {
                    Navigator.of(context).push(
                      customPageRouteBuilder(
                        const ContactMbank(),
                      ),
                    );
                  },
                  iconColor: Theme.of(context).iconTheme.color,
                  subtitleColor: Theme.of(context).textTheme.bodySmall?.color,
                ),
                Divider(
                  color: color,
                ),
                CustomGestureDetector(
                  icon: Icons.help,
                  title: "Help and Support",
                  subTitle: '',
                  onTap: () {},
                  iconColor: Theme.of(context).iconTheme.color,
                  subtitleColor: Theme.of(context).textTheme.bodySmall?.color,
                ),
                Divider(
                  color: color,
                ),
                CustomGestureDetector(
                  icon: Icons.privacy_tip_rounded,
                  title: "Privacy Policy",
                  subTitle: '',
                  onTap: () {},
                  iconColor: Theme.of(context).iconTheme.color,
                  subtitleColor: Theme.of(context).textTheme.bodySmall?.color,
                ),
                Divider(
                  color: color,
                ),
                CustomGestureDetector(
                  icon: Icons.logout_rounded,
                  title: AppLocalizations.of(context)!.logout,
                  subTitle: 'Logout of This App',
                  onTap: () {
                    _showLogoutDialog();
                  },
                  iconColor: Theme.of(context).iconTheme.color,
                  subtitleColor: Theme.of(context).textTheme.bodySmall?.color,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget personalInformation(CustomerDetails userDetails) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Container(
          padding: const EdgeInsets.only(top: largePadding, left: mediumPadding),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              RichText(
                text: TextSpan(
                  style: regularTextStyle(Palette.primaryColor, false),
                  children: <TextSpan>[
                    TextSpan(text: userDetails.fullName, style: regularTextStyleWithOutColorAndLargerText(true)),
                  ],
                ),
              ),
              RichText(
                text: TextSpan(
                  text: "Available Balance",
                  style: regularTextStyle(Palette.primaryColor, false),
                  children: <TextSpan>[
                    TextSpan(
                        // text: ' NPR. 99000',
                        text: userDetails.accountDetail![0].availableBalance,
                        style: regularTextStyleWithOutColorAndLargerText(true)),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  void onBeneficiarySelected(BeneficiaryDetails beneficiary) {
    setState(() {
      selectedBeneficiary = beneficiary;
      isSelectBranch = true;
      accountNumberController.text = selectedBeneficiary.accountNumber.toString().substring(3);
      accountHolderController.text = selectedBeneficiary.name.toString();
      branchName = selectedBeneficiary.bankBranchName.toString();
    });
  }

  void _showLogoutDialog() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Are you sure  want to Logout?'),
          actions: <Widget>[
            TextButton(
              child: const Text('Cancel'),
              onPressed: () {
                Navigator.of(context).pop();
              },
            ),
            TextButton(
              child: const Text('OK'),
              onPressed: () {
                Navigator.of(context).pop();
                Navigator.pushNamed(context, RouteConstants.loginView);
              },
            ),
          ],
        );
      },
    );
  }
}
