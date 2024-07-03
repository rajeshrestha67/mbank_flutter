import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mbank_app_flutter/configs/Palette.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:mbank_app_flutter/support/RouteTransition/route_transition.dart';
import 'package:mbank_app_flutter/ui/amountLimit/AmountLimitView.dart';
import 'package:mbank_app_flutter/ui/change_mPin/change_mPin.dart';
import 'package:mbank_app_flutter/ui/contact_mbank/contact_mbank.dart';
import 'package:mbank_app_flutter/ui/coop/widgets/ContactCoopView.dart';
import 'package:mbank_app_flutter/ui/dashboard/more/widget/gesture_detector.dart';
import 'package:mbank_app_flutter/ui/modeSetting/mode_setting.dart';

import '../../../configs/Dimens.dart';
import '../../../network/ErrorHandler.dart';
import '../../../network/apiResponse/BeneficiaryResponseDetails.dart';
import '../../../network/apiResponse/LimitResponse.dart';
import '../../../network/apiResponse/LimitResponseDetail.dart';
import '../../../network/apiResponse/customerDetailResponse/AccountDetail.dart';
import '../../../network/apiResponse/customerDetailResponse/CustomerDetails.dart';
import '../../../network/base/ApiResponseState.dart';
import '../../../network/repository/AmountLimitRepository.dart';
import '../../../network/repository/HomeRepository.dart';
import '../../../support/ConfigConstants/AppConstants.dart';
import '../../../support/RouteContants.dart';
import '../../../support/utils/ToastUtils.dart';
import '../../../support/utils/dialogs/DialogManager.dart';
import '../../../support/utils/dialogs/LoadingDialog.dart';
import '../../amountLimit/bloc/AmountLimitBloc.dart';
import '../../amountLimit/bloc/AmountLimitEvent.dart';
import '../../beneficiary/SelectBeneficiaryView.dart';
import '../../biometricSetup/BiometricSetupView.dart';
import '../../coop/ContactCoopScreen.dart';
import '../../customContainerDesign/abstract_background_painter.dart';
import '../../customContainerDesign/bottom_circular_clipper.dart';
import '../../decoration/TextStyleManager.dart';
import '../../widgets/accounts/bloc/AccountBloc.dart';
import '../../widgets/accounts/repository/AccountRepository.dart';
import '../home/bloc/HomeBloc.dart';
import '../home/bloc/HomeEvent.dart';
import '../widget/BankBannerView.dart';

class More extends StatefulWidget {
  const More({Key? key}) : super(key: key);

  @override
  State<More> createState() => _MoreState();
}

class _MoreState extends State<More> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: MultiRepositoryProvider(
          providers: [
            RepositoryProvider(create: (context) => AmountLimitRepository()),
            RepositoryProvider<HomeRepository>(
              create: (context) => HomeRepository(),
            ),
          ],
          child: MultiBlocProvider(
            providers: [
              BlocProvider<AmountLimitBloc>(
                create: (context) => AmountLimitBloc(
                  amountLimitRepository: context.read<AmountLimitRepository>(),
                ),
              ),
              BlocProvider<CustomerDetailBloc>(
                create: (context) => HomeBloc(
                  homeRepository: context.read<HomeRepository>(),
                )..add(FetchUserDetail()),
              ),
              BlocProvider<AccountBloc>(
                create: (context) => AccountBloc(
                  accountRepository: context.read<AccountRepository>(),
                ),
              ),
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
  late BeneficiaryResponseDetails selectedBeneficiary;

  // Text Controller
  TextEditingController accountNumberController = TextEditingController();
  TextEditingController accountHolderController = TextEditingController();
  String branchName = 'Select Branch';

  late AccountDetail selectedAccount;
  late CustomerDetails customerDetails;
  late LimitResponseDetail limitResponseDetail;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.vertical,
      child: Column(
        children: [
          Stack(
            children: [
              SizedBox(
                height: 300,
                child: ClipPath(
                  clipper: BottomCircularClipper(),
                  child: CustomPaint(
                    painter: AbstractBackgroundPainter(),
                    child: const Column(
                      children: [
                        BankBannerView(),
                      ],
                    ),
                  ),
                ),
              ),
              moreView(),
            ],
          ),
        ],
      ),
    );
  }

  Widget moreView() {
    return Stack(
      children: [
        Padding(
          padding: const EdgeInsets.only(top: 100),
          child: Container(
            width: MediaQuery.of(context).size.width,
            decoration: BoxDecoration(
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(40.0),
                topRight: Radius.circular(40.0),
              ),
              color: Theme.of(context).colorScheme.onPrimaryContainer,
            ),
            child: Column(
              children: [
                _buildCustomerInformation(),
                const SizedBox(
                  height: 16,
                ),
                const Divider(
                  color: Colors.grey,
                ),
                basicInformation(),
                securitySetting(),
                generalSetting(),
                others(),
                const SizedBox(
                  height: 100,
                ),
              ],
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.only(top: 65.0, left: 170),
          child: Hero(
            tag: 'Profile',
            child: GestureDetector(
              onTap: () {
                Navigator.of(context).push(profileDetailViewRoute());
              },
              child: const CircleAvatar(
                radius: 40,
                backgroundImage: AssetImage('assets/images/profile_img.jpeg'),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget basicInformation() {
    final textColor = Theme.of(context).textTheme.bodyLarge!.color;
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: mediumMarin),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Information's",
            style: mediumTextStyleForHeading(textColor!),
          ),
          Container(
            margin: const EdgeInsets.symmetric(vertical: mediumMarin),
            decoration: BoxDecoration(
              color: Colors.white,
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
                  titleColor: Palette.black,
                  subtitleColor: Theme.of(context).textTheme.bodySmall?.color,
                ),
                Divider(
                  color: color,
                ),
                CustomGestureDetector(
                  icon: Icons.list_alt_rounded,
                  title: "Transaction History",
                  subTitle: 'View Your Transaction History Up to Now',
                  onTap: () {},
                  iconColor: Theme.of(context).iconTheme.color,
                  titleColor: Palette.black,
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
                  titleColor: Palette.black,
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
    final textColor = Theme.of(context).textTheme.bodyLarge!.color;
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: mediumMarin),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Security Settings",
            style: mediumTextStyleForHeading(textColor!),
          ),
          Container(
            margin: const EdgeInsets.symmetric(vertical: mediumMarin),
            decoration: BoxDecoration(
              color: Colors.white,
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
                  subTitle:
                      'Setup your Fingerprint and face unlock while login',
                  onTap: () {
                    Navigator.of(context)
                        .push(customPageRouteBuilder(const BiometricSetupView()));

                  },
                  iconColor: Theme.of(context).iconTheme.color,
                  titleColor: Palette.black,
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
                    Navigator.of(context)
                        .push(customPageRouteBuilder(const ChangeMPin()));
                  },
                  iconColor: Theme.of(context).iconTheme.color,
                  titleColor: Palette.black,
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
                    Navigator.of(context)
                        .push(customPageRouteBuilder(const AmountLimitView()));
                  },
                  iconColor: Theme.of(context).iconTheme.color,
                  titleColor: Palette.black,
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
    final textColor = Theme.of(context).textTheme.bodyLarge!.color;
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: mediumMarin),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "General Settings",
            style: mediumTextStyleForHeading(textColor!),
          ),
          Container(
            margin: const EdgeInsets.symmetric(vertical: mediumMarin),
            decoration: BoxDecoration(
              color: Colors.white,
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
                  subTitle:
                      'change theme to dark/light and language to \nenglish/nepali',
                  onTap: () {
                    Navigator.of(context).push(
                      customPageRouteBuilder(
                        const ModeSettingView(),
                      ),
                    );
                  },
                  iconColor: Theme.of(context).iconTheme.color,
                  titleColor: Palette.black,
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
    final textColor = Theme.of(context).textTheme.bodyLarge!.color;
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: mediumMarin),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Others",
            style: mediumTextStyleForHeading(textColor!),
          ),
          Container(
            margin: const EdgeInsets.symmetric(vertical: mediumMarin),
            decoration: BoxDecoration(
              color: Colors.white,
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
                  titleColor: Palette.black,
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
                  titleColor: Palette.black,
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
                  titleColor: Palette.black,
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
                  titleColor: Palette.black,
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
                  titleColor: Palette.black,
                  subtitleColor: Theme.of(context).textTheme.bodySmall?.color,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCustomerInformation() {
    return BlocBuilder<CustomerDetailBloc, ApiResponseState>(
      builder: (context, state) {
        if (state.status == Status.loading) {
          return const Center(child: CircularProgressIndicator());
          // return Container();
        } else if (state.status == Status.completed) {
          return personalInformation(state.data);
        } else if (state.status == Status.error) {
          return const Text("There is an error in fetching account details");
        } else {
          return Container();
        }
      },
    );
  }

  Widget personalInformation(CustomerDetails userDetails) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Container(
          padding:
              const EdgeInsets.only(top: largePadding, left: mediumPadding),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              RichText(
                text: TextSpan(
                  style: regularTextStyle(Palette.primaryColor, false),
                  children: <TextSpan>[
                    TextSpan(
                        text: userDetails.fullName,
                        // text: "Luis Shrestha",
                        style: regularTextStyleWithOutColorAndLargerText(true)),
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

  void onBeneficiarySelected(BeneficiaryResponseDetails beneficiary) {
    setState(() {
      selectedBeneficiary = beneficiary;
      isSelectBranch = true;
      accountNumberController.text =
          selectedBeneficiary.accountNumber.toString().substring(3);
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
