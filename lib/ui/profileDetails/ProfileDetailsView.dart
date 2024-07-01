import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'package:mbank_app_flutter/network/apiResponse/CoopContactResponse.dart';
import 'package:mbank_app_flutter/network/repository/CoopRepository.dart';
import 'package:mbank_app_flutter/network/repository/ProfileRepository.dart';
import 'package:mbank_app_flutter/ui/coop/bloc/CoopContactEvent.dart';
import 'package:mbank_app_flutter/ui/profileDetails/bloc/ProfileEvent.dart';

import '../../configs/Palette.dart';
import '../../configs/Strings.dart';

import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import '../../network/ErrorHandler.dart';
import '../../network/apiResponse/ProfileImageResponse.dart';
import '../../network/apiResponse/customerDetailResponse/AccountDetail.dart';
import '../../network/apiResponse/customerDetailResponse/CustomerDetails.dart';
import '../../network/base/ApiResponseState.dart';
import '../../network/repository/HomeRepository.dart';

import '../../support/utils/SharedPreferenceManager.dart';
import '../../support/utils/ToastUtils.dart';
import '../../support/utils/dialogs/LoadingDialog.dart';
import '../coop/bloc/CoopContactBloc.dart';
import '../custom/appToolbar/AppToolbar.dart';
import '../dashboard/home/bloc/HomeBloc.dart';
import '../dashboard/home/bloc/HomeEvent.dart';
import 'bloc/ProfileBloc.dart';

class ProfileDetailsView extends StatefulWidget {
  final String titleName;

  const ProfileDetailsView({Key? key, required this.titleName})
      : super(key: key);

  @override
  State<ProfileDetailsView> createState() => _ProfileDetailsViewState();
}

class _ProfileDetailsViewState extends State<ProfileDetailsView> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: SafeArea(
        child: MultiRepositoryProvider(
            providers: [
              RepositoryProvider<HomeRepository>(
                create: (context) => HomeRepository(),
              ),
              RepositoryProvider<CoopRepository>(
                create: (context) => CoopRepository(),
              ),
              RepositoryProvider<ProfileRepository>(
                create: (context) => ProfileRepository(),
              ),
            ],
            child: MultiBlocProvider(
              providers: [
                BlocProvider<CustomerDetailBloc>(
                    create: (context) => HomeBloc(
                          homeRepository: context.read<HomeRepository>(),
                        )..add(FetchUserDetail())),
                BlocProvider<CoopContactDetailBloc>(
                    create: (context) => CoopContactBloc(
                          coopRepository: context.read<CoopRepository>(),
                        )..add(CoopContactDetailEvent())),
                BlocProvider<ProfileBloc>(
                    create: (context) => ProfileBloc(
                          profileRepository: context.read<ProfileRepository>(),
                        )),
              ],
              child: ProfileDetailsViewPage(
                titleName: widget.titleName,
              ),
            )),
      ),
    );
  }
}

class ProfileDetailsViewPage extends StatefulWidget {
  final String titleName;

  const ProfileDetailsViewPage({Key? key, required this.titleName})
      : super(key: key);

  @override
  State<ProfileDetailsViewPage> createState() => _ProfileDetailsViewPageState();
}

class _ProfileDetailsViewPageState extends State<ProfileDetailsViewPage>
    with TickerProviderStateMixin {
  // XFile? pickedImage;
  final picker = ImagePicker();

  // String imagePath="";

  bool isPersonalDetail = false;
  bool isMoreExpandable = true;
  bool isLessExpandable = false;
  bool isEmail = false;
  bool isWeb = false;

  String username = "";
  String mobileNumber = "";
  String address = "";
  String email = "";
  String webLink = "";

  late CustomerDetails customerDetails;

  late List<AccountDetail> accountDetails;
  late ProfileImageResponse profileImageResponse;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    setState(() {});
  }

  //Image Picker function to get image from gallery

  Future getImageFromGallery() async {
    final ImagePicker picker = ImagePicker();
    final XFile? imageFile =
        await picker.pickImage(source: ImageSource.gallery);
    File file = File(imageFile!.path);

    context.read<ProfileBloc>().add(ProfileImage(file));
  }

  //Image Picker function to get image from camera
  Future getImageFromCamera() async {
    var pickedImage = await picker.pickImage(source: ImageSource.camera);
    setState(() {
      if (pickedImage != null) {
        // imagePath = pickedImage!.path;
      }
    });
  }

  void getExpandableView() async {
    bool isExpandableView =
        await SharedPreferenceManager.getExpandableLayoutHideShowView();
    setState(() {
      if (isExpandableView) {
        isPersonalDetail = false;
        isMoreExpandable = true;
        isLessExpandable = false;
        SharedPreferenceManager.setExpandableLayoutHideShowView(false);
      } else {
        isPersonalDetail = true;
        isMoreExpandable = false;
        isLessExpandable = true;
        SharedPreferenceManager.setExpandableLayoutHideShowView(true);
        isPersonalDetail = true;
        isMoreExpandable = false;
        isLessExpandable = true;
        username = customerDetails.fullName.toString();
        mobileNumber = customerDetails.mobileNumber.toString();
        address = customerDetails.addressOne.toString();
        if (customerDetails.email != null) {
          email = customerDetails.email.toString();
        } else {
          isEmail = false;
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Palette.primaryColor.withOpacity(0.1),
      child: Column(
        children: [
          AppToolbarView(titleName: widget.titleName),
          Expanded(
            child: BlocBuilder<CustomerDetailBloc, ApiResponseState>(
              builder: (context, state) {
                if (state.status == Status.loading) {
                  return const Center(
                    child: CircularProgressIndicator(),
                  );
                } else if (state.status == Status.completed) {
                  return mainProfileView(state.data);
                } else if (state.status == Status.error) {
                  ErrorHandler.handleError(state.exception);
                  return Container();
                } else {
                  return Container();
                }
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget mainProfileView(CustomerDetails userDetails) {
    customerDetails = userDetails;
    SharedPreferenceManager.setExpandableLayoutHideShowView(true);

    return Expanded(
      child: SingleChildScrollView(
        child: Column(
          children: [
            profileDetailsView(),
            tabLayoutView(),
          ],
        ),
      ),
      // ),
    );
  }

  Widget profileDetailsView() {
    return BlocListener<ProfileBloc, ApiResponseState>(
      listener: (context, state) {
        switch (state.status) {
          case Status.loading:
            LoadingDialog.show(context,
                key: const ObjectKey("requesting topup.."));
            break;
          case Status.completed:
            LoadingDialog.hide(context);
            profileImageResponse = state.data;
            print("Success");

            break;

          case Status.error:
            LoadingDialog.hide(context);
            Toastutils.showToast(state.exception.message);
            ErrorHandler.handleError(state.exception);
            break;

          default:
            LoadingDialog.hide(context);
        }
      },
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Container(
          margin: const EdgeInsets.only(
              top: 10.0, left: 20.0, right: 20.0, bottom: 10),
          decoration: BoxDecoration(
            // color: Palette.white,
            color: Theme.of(context).colorScheme.secondary,
            borderRadius: const BorderRadius.all(Radius.circular(12)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: [
              const SizedBox(
                height: 20,
              ),
              Stack(clipBehavior: Clip.none, children: [
                Container(
                  width: 100,
                  height: 100,
                  decoration: BoxDecoration(
                    border: Border.all(
                      // color: Palette.primaryColor,
                      color: Theme.of(context).colorScheme.primary,
                      width: 1,
                    ),
                    shape: BoxShape.circle,
                  ),
                  child: const Padding(
                    padding: EdgeInsets.all(3.0),
                    child: Hero(
                      tag: 'Profile',
                      child: CircleAvatar(
                        radius: 100,
                        backgroundImage:
                            AssetImage('assets/images/profile_img.jpeg'),
                      ),
                    ),
                  ),
                ),
                Positioned(
                  left: 70,
                  top: 70,
                  child: GestureDetector(
                    onTap: showOptions,
                    child: Container(
                      width: 20,
                      height: 20,
                      decoration: BoxDecoration(
                          borderRadius:
                              const BorderRadius.all(Radius.circular(8)),
                          // color: Palette.white,
                          color: Theme.of(context).colorScheme.onBackground,
                          border: Border.all(
                            color: Palette.primaryColor,
                            // color: Theme.of(context).iconTheme.color,
                            width: 1.5,
                          )),
                      child: Center(
                        child: Icon(
                          Icons.add,
                          color: Palette.primaryColor,
                          size: 15,
                        ),
                      ),
                    ),
                  ),
                ),
              ]),
              const SizedBox(
                height: 10,
              ),
              Column(
                children: [
                  SizedBox(
                    child: Text(
                      customerDetails.fullName!,
                      style: TextStyle(
                          // color: Palette.textColor,
                          color: Theme.of(context).textTheme.bodySmall!.color,
                          fontSize: 18,
                          fontWeight: FontWeight.bold),
                    ),
                  ),
                  const SizedBox(
                    height: 10,
                  ),
                  SizedBox(
                      child: Text(
                    customerDetails.mobileNumber,
                    style: TextStyle(
                        // color: Palette.textColor,
                        color: Theme.of(context).textTheme.bodySmall!.color,
                        fontSize: 14,
                        fontWeight: FontWeight.normal),
                  )),
                ],
              ),
              const SizedBox(
                height: 10,
              ),
              Container(
                height: 60,
                decoration: BoxDecoration(
                    // color: Palette.primaryColor,
                    color: Theme.of(context).colorScheme.primary,
                    borderRadius: const BorderRadius.only(
                        bottomRight: Radius.circular(12),
                        bottomLeft: Radius.circular(12))),
                child: Center(
                  child: Container(
                    height: 40,
                    decoration: BoxDecoration(
                      // color: Palette.white,
                      color: Theme.of(context).colorScheme.secondary,
                      borderRadius: const BorderRadius.all(Radius.circular(8)),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.qr_code_sharp,
                            size: 15,
                            color: Theme.of(context).iconTheme.color,
                          ),
                          const SizedBox(
                            width: 4,
                          ),
                          Text(
                            Strings.showQr,
                            // style: TextStyle(fontSize: 12),
                            style: TextStyle(
                              color:
                                  Theme.of(context).textTheme.bodySmall!.color,
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget tabLayoutView() {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: SizedBox(
        height: 500,
        child: configureTabLayout(),
      ),
    );
  }

  Widget configureTabLayout() {
    TabController tabController = TabController(length: 3, vsync: this);
    return Padding(
      padding: const EdgeInsets.only(top: 10.0, left: 20.0, right: 20.0),
      child: Column(
        children: [
          Container(
            width: double.infinity,
            // color: Palette.white,
            color: Theme.of(context).colorScheme.primary,
            child: Align(
              alignment: Alignment.center,
              child: TabBar(
                controller: tabController,
                // labelColor: Palette.textColor,
                labelColor: Theme.of(context).textTheme.bodySmall!.color,
                isScrollable: false,
                labelPadding: const EdgeInsets.only(left: 15.0, right: 15.0),
                // indicatorColor: Palette.primaryColor,
                indicatorColor: Theme.of(context).colorScheme.secondary,
                indicatorSize: TabBarIndicatorSize.label,
                // unselectedLabelColor: Palette.grey,
                unselectedLabelColor:
                    Theme.of(context).textTheme.bodyLarge!.color,
                labelStyle: const TextStyle(fontSize: 12),
                tabs: [
                  Tab(
                    text: AppLocalizations.of(context)!.generalInfo,
                  ),
                  Tab(
                    text: AppLocalizations.of(context)!.accountList,
                  ),
                  Tab(
                    text: AppLocalizations.of(context)!.contactUs,
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(
            height: 20,
          ),
          Expanded(
            child: SizedBox(
              child: TabBarView(
                controller: tabController,
                children: [
                  generalInfo(),
                  accountList(),
                  BlocBuilder<CoopContactDetailBloc, ApiResponseState>(
                    builder: (context, state) {
                      if (state.status == Status.loading) {
                        return const CircularProgressIndicator();
                      } else if (state.status == Status.completed) {
                        return contactUsView(state.data);
                      } else if (state.status == Status.error) {
                        ErrorHandler.handleError(state.exception);
                        return Container();
                      } else {
                        return Container();
                      }
                    },
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget generalInfo() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          margin:
              const EdgeInsets.only(top: 20, bottom: 10, left: 10, right: 10),
          decoration: BoxDecoration(
            // color: Palette.white,
            color: Theme.of(context).colorScheme.onPrimaryContainer,
            boxShadow: [
              BoxShadow(
                blurRadius: 3.0,
                color: Theme.of(context).shadowColor,
              ),
            ],
            borderRadius: const BorderRadius.all(Radius.circular(12)),
          ),
          child: Column(
            children: [
              GestureDetector(
                onTap: () {
                  getExpandableView();
                },
                child: Padding(
                  padding: const EdgeInsets.only(
                      left: 10.0, right: 10.0, top: 10.0, bottom: 10.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Expanded(
                        flex: 1,
                        child: SizedBox(
                            child: Icon(
                          Icons.account_circle_outlined,
                          size: 30,
                          // color: Palette.primaryColor,
                          color: Theme.of(context).iconTheme.color,
                        )),
                      ),
                      const SizedBox(
                        width: 10,
                      ),
                      Expanded(
                        flex: 3,
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              AppLocalizations.of(context)!.personalDetails,
                              style: const TextStyle(
                                  fontSize: 15,
                                  fontWeight: FontWeight.normal,
                                  color: Palette.black),
                            ),
                            const SizedBox(
                              height: 5,
                            ),
                            Text(
                              'Phone Number, Name, Address etc. ',
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.normal,
                                // color: Palette.grey,
                                color: Theme.of(context)
                                    .textTheme
                                    .bodySmall!
                                    .color,
                              ),
                              maxLines: 4,
                            )
                          ],
                        ),
                      ),
                      Visibility(
                        visible: isMoreExpandable,
                        child: Expanded(
                          flex: 1,
                          child: Icon(
                            Icons.keyboard_arrow_right_outlined,
                            size: 30,
                            // color: Palette.primaryColor,
                            color: Theme.of(context).iconTheme.color,
                          ),
                        ),
                      ),
                      Visibility(
                        visible: isLessExpandable,
                        child: Expanded(
                          flex: 1,
                          child: Icon(
                            Icons.keyboard_arrow_down_outlined,
                            size: 30,
                            // color: Palette.primaryColor,
                            color: Theme.of(context).iconTheme.color,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Visibility(
                visible: isPersonalDetail,
                child: Container(
                  width: double.infinity,
                  decoration: BoxDecoration(
                      color: Palette.grey.withOpacity(0.2),
                      borderRadius: const BorderRadius.only(
                          bottomRight: Radius.circular(12),
                          bottomLeft: Radius.circular(12))),
                  child: Padding(
                    padding: const EdgeInsets.only(
                        left: 10.0, right: 10.0, top: 10.0, bottom: 10.0),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.max,
                      children: [
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Text(
                            AppLocalizations.of(context)!.name + username,
                          ),
                        ),
                        const SizedBox(
                          height: 5,
                        ),
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Text(
                            AppLocalizations.of(context)!.address + address,
                          ),
                        ),
                        const SizedBox(
                          height: 5,
                        ),
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Text(
                            AppLocalizations.of(context)!.phoneNo +
                                mobileNumber,
                          ),
                        ),
                        const SizedBox(
                          height: 5,
                        ),
                        Visibility(
                          visible: isEmail,
                          child: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Text(
                              AppLocalizations.of(context)!.email + email,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(
          height: 20,
        ),
        Container(
          margin: const EdgeInsets.only(bottom: 10, left: 10, right: 10),
          decoration: BoxDecoration(
              // color: Palette.white,
              color: Theme.of(context).colorScheme.onPrimaryContainer,
              boxShadow: [
                BoxShadow(
                  blurRadius: 3.0,
                  color: Theme.of(context).shadowColor,
                ),
              ],
              borderRadius: const BorderRadius.all(Radius.circular(12))),
          child: Padding(
            padding: const EdgeInsets.only(
                left: 10.0, right: 10.0, top: 10.0, bottom: 10.0),
            child: Row(
              children: [
                Expanded(
                  flex: 1,
                  child: SizedBox(
                      child: Icon(
                    Icons.logout,
                    size: 30,
                    // color: Palette.primaryColor,
                    color: Theme.of(context).iconTheme.color,
                  )),
                ),
                const SizedBox(
                  width: 10,
                ),
                Expanded(
                  flex: 3,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        AppLocalizations.of(context)!.logout,
                        style: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.normal,
                          color: Palette.black,
                        ),
                      ),
                      const SizedBox(
                        height: 5,
                      ),
                      Text(
                        'Logout from this application. ',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.normal,
                          color: Theme.of(context).textTheme.bodySmall!.color,
                        ),
                        maxLines: 4,
                      )
                    ],
                  ),
                ),
                Expanded(
                  flex: 1,
                  child: Icon(
                    Icons.chevron_right,
                    size: 30,
                    // color: Palette.primaryColor,
                    color: Theme.of(context).iconTheme.color,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget accountList() {
    accountDetails = customerDetails.accountDetail!;
    return ListView.builder(
        itemCount: accountDetails.length,
        itemBuilder: (BuildContext context, int index) {
          return Container(
            margin:
                const EdgeInsets.only(top: 20, bottom: 10, left: 10, right: 10),
            width: double.infinity,
            decoration: BoxDecoration(
                // color: Palette.white,
                color: Theme.of(context).colorScheme.onPrimaryContainer,
                borderRadius: const BorderRadius.all(Radius.circular(12))),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.max,
              children: [
                const SizedBox(
                  height: 5,
                ),
                Padding(
                  padding: const EdgeInsets.only(top: 8.0, left: 15, right: 15),
                  child: Text(
                    accountDetails[index].primary.toString().toLowerCase() ==
                            "true"
                        ? "Primary Account"
                        : "Secondary Account",
                    style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Palette.black),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(top: 8.0, left: 15, right: 15),
                  child: Text(
                    AppLocalizations.of(context)!.accountNo +
                        accountDetails[index].accountNumber.toString(),
                    style: TextStyle(
                        // color: Palette.grey,
                        color: Theme.of(context).textTheme.bodySmall!.color,
                        fontSize: 12),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(
                      top: 8.0, left: 15, right: 15, bottom: 8.0),
                  child: Text(
                    AppLocalizations.of(context)!.branch +
                        accountDetails[index].branchCode.toString(),
                    style: TextStyle(
                        // color: Palette.grey,
                        color: Theme.of(context).textTheme.bodySmall!.color,
                        fontSize: 12),
                  ),
                ),
                Container(
                  decoration: BoxDecoration(
                      color: Palette.grey.withOpacity(0.2),
                      borderRadius: const BorderRadius.only(
                          bottomRight: Radius.circular(12),
                          bottomLeft: Radius.circular(12))),
                  child: Padding(
                    padding: const EdgeInsets.only(
                        left: 8.0, right: 8.0, top: 8.0, bottom: 20),
                    child: Row(
                      children: [
                        Expanded(
                          child: Column(
                            children: [
                              //account types
                              Padding(
                                padding: const EdgeInsets.only(top: 10.0),
                                child: Row(
                                  children: [
                                    Center(
                                        child: Image.asset(
                                      'assets/icons/Ic_bank_transfer.png',
                                      height: 20,
                                      width: 20,
                                      // color: Palette.primaryColor,
                                      color: Theme.of(context).iconTheme.color,
                                    )),
                                    const SizedBox(
                                      width: 8,
                                    ),
                                    Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          AppLocalizations.of(context)!
                                              .accountType,
                                          style: TextStyle(
                                              // color: Palette.grey,
                                              color: Theme.of(context)
                                                  .textTheme
                                                  .bodySmall!
                                                  .color,
                                              fontSize: 12,
                                              fontWeight: FontWeight.normal),
                                        ),
                                        const SizedBox(
                                          height: 5,
                                        ),
                                        Text(
                                          accountDetails[index]
                                              .accountType
                                              .toString(),
                                          style: const TextStyle(
                                            fontSize: 14,
                                            fontWeight: FontWeight.normal,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                              //accrued interest
                              Padding(
                                padding: const EdgeInsets.only(top: 10.0),
                                child: Row(
                                  children: [
                                    Center(
                                        child: Image.asset(
                                      'assets/icons/ic_accrued_interest.png',
                                      height: 20,
                                      width: 20,
                                      // color: Palette.primaryColor,
                                      color: Theme.of(context).iconTheme.color,
                                    )),
                                    const SizedBox(
                                      width: 8,
                                    ),
                                    Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          AppLocalizations.of(context)!
                                              .accruedInterest,
                                          style: TextStyle(
                                              // color: Palette.grey,
                                              color: Theme.of(context)
                                                  .textTheme
                                                  .bodySmall!
                                                  .color,
                                              fontSize: 12,
                                              fontWeight: FontWeight.normal),
                                        ),
                                        const SizedBox(
                                          height: 5,
                                        ),
                                        Text(
                                          AppLocalizations.of(context)!.npr +
                                              accountDetails[index]
                                                  .accruedInterest
                                                  .toString(),
                                          style: const TextStyle(
                                              fontSize: 14,
                                              fontWeight: FontWeight.normal),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                              //actual balance
                              Padding(
                                padding: const EdgeInsets.only(top: 10.0),
                                child: Row(
                                  children: [
                                    Center(
                                        child: Image.asset(
                                      'assets/icons/ic_actual_balance.png',
                                      height: 20,
                                      width: 20,
                                      color: Palette.primaryColor,
                                    )),
                                    const SizedBox(
                                      width: 8,
                                    ),
                                    Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          AppLocalizations.of(context)!
                                              .actualBalance,
                                          style: TextStyle(
                                              // color: Palette.grey,
                                              color: Theme.of(context)
                                                  .textTheme
                                                  .bodySmall!
                                                  .color,
                                              fontSize: 12,
                                              fontWeight: FontWeight.normal),
                                        ),
                                        const SizedBox(
                                          height: 5,
                                        ),
                                        Text(
                                          AppLocalizations.of(context)!.npr +
                                              accountDetails[index]
                                                  .actualBalance
                                                  .toString(),
                                          style: const TextStyle(
                                              fontSize: 14,
                                              fontWeight: FontWeight.normal),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                        Expanded(
                          child: Column(
                            children: [
                              //client code
                              Padding(
                                padding: const EdgeInsets.only(top: 10.0),
                                child: Row(
                                  children: [
                                    Center(
                                        child: Image.asset(
                                      'assets/icons/ic_client_code.png',
                                      height: 20,
                                      width: 20,
                                      color: Palette.primaryColor,
                                    )),
                                    const SizedBox(
                                      width: 8,
                                    ),
                                    Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          AppLocalizations.of(context)!
                                              .clientCode,
                                          style: TextStyle(
                                              // color: Palette.grey,
                                              color: Theme.of(context)
                                                  .textTheme
                                                  .bodySmall!
                                                  .color,
                                              fontSize: 12,
                                              fontWeight: FontWeight.normal),
                                        ),
                                        const SizedBox(
                                          height: 5,
                                        ),
                                        Text(
                                          accountDetails[index]
                                              .clientCode
                                              .toString(),
                                          style: const TextStyle(
                                              fontSize: 14,
                                              fontWeight: FontWeight.normal),
                                        ),
                                      ],
                                    ),
                                    const SizedBox(
                                      width: 5,
                                    ),
                                    const Icon(
                                      Icons.share,
                                      color: Palette.grey,
                                      size: 20,
                                    )
                                  ],
                                ),
                              ),
                              //interest rate
                              Padding(
                                padding: const EdgeInsets.only(top: 10.0),
                                child: Row(
                                  children: [
                                    Center(
                                        child: Image.asset(
                                      'assets/icons/Ic_interest_rate.png',
                                      height: 20,
                                      width: 20,
                                      color: Palette.primaryColor,
                                    )),
                                    const SizedBox(
                                      width: 8,
                                    ),
                                    Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          AppLocalizations.of(context)!
                                              .interestRate,
                                          style: TextStyle(
                                              // color: Palette.grey,
                                              color: Theme.of(context)
                                                  .textTheme
                                                  .bodySmall!
                                                  .color,
                                              fontSize: 12,
                                              fontWeight: FontWeight.normal),
                                        ),
                                        const SizedBox(
                                          height: 5,
                                        ),
                                        Text(
                                          accountDetails[index]
                                              .interestRate
                                              .toString(),
                                          style: const TextStyle(
                                              fontSize: 14,
                                              fontWeight: FontWeight.normal),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                              //available balance
                              Padding(
                                padding: const EdgeInsets.only(top: 10.0),
                                child: Row(
                                  children: [
                                    Center(
                                        child: Image.asset(
                                      'assets/icons/ic_available_balance.png',
                                      height: 20,
                                      width: 20,
                                      color: Palette.primaryColor,
                                    )),
                                    const SizedBox(
                                      width: 8,
                                    ),
                                    Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          AppLocalizations.of(context)!
                                              .availableBalance,
                                          style: TextStyle(
                                              // color: Palette.grey,
                                              color: Theme.of(context)
                                                  .textTheme
                                                  .bodySmall!
                                                  .color,
                                              fontSize: 12,
                                              fontWeight: FontWeight.normal),
                                        ),
                                        const SizedBox(
                                          height: 5,
                                        ),
                                        Text(
                                          AppLocalizations.of(context)!.npr +
                                              accountDetails[index]
                                                  .availableBalance
                                                  .toString(),
                                          style: const TextStyle(
                                              fontSize: 14,
                                              fontWeight: FontWeight.normal),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        )
                      ],
                    ),
                  ),
                ),
              ],
            ),
          );
        });
  }

  Widget contactUsView(CoopContactResponse contactResponse) {
    if (contactResponse.detail?.email != null) {
      webLink = contactResponse.detail!.web.toString();
    } else {
      isEmail = false;
    }
    return Column(
      children: [
        Container(
          margin:
              const EdgeInsets.only(top: 20, bottom: 10, left: 10, right: 10),
          width: double.infinity,
          decoration: BoxDecoration(
              // color: Palette.white,
              color: Theme.of(context).colorScheme.onPrimaryContainer,
              borderRadius: const BorderRadius.all(Radius.circular(12))),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.max,
            children: [
              const SizedBox(
                height: 30,
              ),
              Center(
                child: Image.asset(
                  'assets/images/img_coop_logo.png',
                  height: 40,
                  width: 40,
                ),
              ),
              const SizedBox(
                height: 30,
              ),
              const Divider(
                color: Palette.grey,
                height: 4,
              ),
              const SizedBox(
                height: 10,
              ),
              Container(
                decoration: const BoxDecoration(
                    borderRadius: BorderRadius.only(
                        bottomRight: Radius.circular(12),
                        bottomLeft: Radius.circular(12))),
                child: Padding(
                  padding: const EdgeInsets.only(
                      left: 8.0, right: 8.0, top: 8.0, bottom: 20),
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          children: [
                            Padding(
                              padding: const EdgeInsets.only(
                                  top: 10.0, left: 5, right: 5),
                              child: Row(
                                children: [
                                  Container(
                                      height: 20,
                                      width: 20,
                                      decoration: BoxDecoration(
                                          color: Palette.white,
                                          borderRadius: const BorderRadius.all(
                                              Radius.circular(6)),
                                          border: Border.all(
                                              color: Palette.primaryColor,
                                              width: 1)),
                                      child: Icon(
                                        Icons.call,
                                        color: Palette.primaryColor,
                                        size: 10,
                                      )),
                                  const SizedBox(
                                    width: 8,
                                  ),
                                  Flexible(
                                    child: Text(
                                      contactResponse.detail?.contactNumber ??
                                          "",
                                      style: const TextStyle(
                                          color: Palette.grey,
                                          fontSize: 12,
                                          fontWeight: FontWeight.normal),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.only(
                                  top: 10.0, left: 5, right: 5),
                              child: Row(
                                children: [
                                  Center(
                                      child: Container(
                                          height: 20,
                                          width: 20,
                                          decoration: BoxDecoration(
                                              color: Palette.white,
                                              borderRadius:
                                                  const BorderRadius.all(
                                                      Radius.circular(6)),
                                              border: Border.all(
                                                  color: Palette.primaryColor,
                                                  width: 1)),
                                          child: Icon(
                                            Icons.location_on,
                                            color: Palette.primaryColor,
                                            size: 10,
                                          ))),
                                  const SizedBox(
                                    width: 8,
                                  ),
                                  Flexible(
                                    child: Text(
                                      contactResponse.detail?.address ?? "",
                                      style: const TextStyle(
                                          color: Palette.grey,
                                          fontSize: 12,
                                          fontWeight: FontWeight.normal),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                      Expanded(
                        child: Column(
                          children: [
                            Padding(
                              padding: const EdgeInsets.only(
                                  top: 10.0, left: 5, right: 5),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Center(
                                      child: Container(
                                          height: 20,
                                          width: 20,
                                          decoration: BoxDecoration(
                                              color: Palette.white,
                                              borderRadius:
                                                  const BorderRadius.all(
                                                      Radius.circular(6)),
                                              border: Border.all(
                                                  color: Palette.primaryColor,
                                                  width: 1)),
                                          child: Icon(
                                            Icons.email_outlined,
                                            color: Palette.primaryColor,
                                            size: 10,
                                          ))),
                                  const SizedBox(
                                    width: 8,
                                  ),
                                  Flexible(
                                    child: Text(
                                      contactResponse.detail?.email ?? "",
                                      maxLines: 3,
                                      style: const TextStyle(
                                          color: Palette.grey,
                                          fontSize: 12,
                                          fontWeight: FontWeight.normal),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Visibility(
                              visible: isWeb,
                              child: Padding(
                                padding: const EdgeInsets.only(
                                    top: 10.0, left: 5, right: 5),
                                child: Row(
                                  children: [
                                    Center(
                                        child: Container(
                                            height: 20,
                                            width: 20,
                                            decoration: BoxDecoration(
                                                color: Palette.white,
                                                borderRadius:
                                                    const BorderRadius.all(
                                                        Radius.circular(6)),
                                                border: Border.all(
                                                    color: Palette.primaryColor,
                                                    width: 1)),
                                            child: Center(
                                              child: Image.asset(
                                                'assets/icons/ic_globe.png',
                                                height: 10,
                                                width: 10,
                                                color: Palette.primaryColor,
                                              ),
                                            ))),
                                    const SizedBox(
                                      width: 8,
                                    ),
                                    Flexible(
                                      child: Text(
                                        webLink,
                                        style: const TextStyle(
                                            color: Palette.grey,
                                            fontSize: 12,
                                            fontWeight: FontWeight.normal),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      )
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Future showOptions() async {
    showCupertinoModalPopup(
      context: context,
      builder: (context) => CupertinoActionSheet(
        actions: [
          CupertinoActionSheetAction(
            child: Text(
              'Photo Gallery',
              style: TextStyle(
                color: Theme.of(context).textTheme.bodySmall!.color,
              ),
            ),
            onPressed: () {
              // close the options modal
              Navigator.of(context).pop();
              // get image from gallery
              getImageFromGallery();
            },
          ),
          CupertinoActionSheetAction(
            child: Text(
              'Camera',
              style: TextStyle(
                color: Theme.of(context).textTheme.bodySmall!.color,
              ),
            ),
            onPressed: () {
              // close the options modal
              Navigator.of(context).pop();
              // get image from camera
              getImageFromCamera();
            },
          ),
        ],
      ),
    );
  }
}
