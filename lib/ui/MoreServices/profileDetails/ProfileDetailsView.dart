import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'package:mbank_app_flutter/configs/Dimens.dart';
import 'package:mbank_app_flutter/configs/Palette.dart';
import 'package:mbank_app_flutter/network/ErrorHandler.dart';
import 'package:mbank_app_flutter/network/apiResponse/CoopContactResponse.dart';
import 'package:mbank_app_flutter/network/apiResponse/ProfileImageResponse.dart';
import 'package:mbank_app_flutter/network/apiResponse/customerDetailResponse/AccountDetail.dart';
import 'package:mbank_app_flutter/network/apiResponse/customerDetailResponse/CustomerDetails.dart';
import 'package:mbank_app_flutter/network/base/GlobalApiResponseState.dart';
import 'package:mbank_app_flutter/network/repository/HomeRepository.dart';
import 'package:mbank_app_flutter/network/repository/ProfileRepository.dart';
import 'package:mbank_app_flutter/support/ConfigConstants/AppConstants.dart';
import 'package:mbank_app_flutter/support/decoration/TextStyleManager.dart';
import 'package:mbank_app_flutter/support/exceptions/AppException.dart';
import 'package:mbank_app_flutter/support/utils/ToastUtils.dart';
import 'package:mbank_app_flutter/support/utils/dialogs/LoadingDialog.dart';
import 'package:mbank_app_flutter/support/utils/extensions/AppLog.dart';
import 'package:mbank_app_flutter/support/utils/extensions/BuildContextExtensions.dart';
import 'package:mbank_app_flutter/support/utils/extensions/widget_extensions/ScaffoldWrapper.dart';
import 'package:mbank_app_flutter/support/utils/managers/ImageManager.dart';
import 'package:mbank_app_flutter/ui/MoreServices/profileDetails/AccountListItem.dart';
import 'package:mbank_app_flutter/ui/MoreServices/profileDetails/bloc/ProfileEvent.dart';
import 'package:mbank_app_flutter/ui/MoreServices/profileDetails/bloc/ProfileState.dart';
import 'package:mbank_app_flutter/ui/MoreServices/profileDetails/view/share/ShareView.dart';
import 'package:mbank_app_flutter/ui/custom/appToolbar/CurvedToolbar.dart';
import 'package:mbank_app_flutter/ui/dashboard/home/bloc/customerDetailBloc/customer_detail_bloc.dart';
import 'package:mbank_app_flutter/ui/dashboard/home/bloc/customerDetailBloc/customer_detail_event.dart';
import 'package:mbank_app_flutter/ui/dashboard/home/bloc/customerDetailBloc/repository/CustomerDetailsRepository.dart';

import 'bloc/ProfileBloc.dart';

class ProfileDetailsView extends StatefulWidget {
  final String titleName;

  const ProfileDetailsView({Key? key, required this.titleName}) : super(key: key);

  @override
  State<ProfileDetailsView> createState() => _ProfileDetailsViewState();
}

class _ProfileDetailsViewState extends State<ProfileDetailsView> {
  @override
  Widget build(BuildContext context) {
    return ScaffoldWrapper(
      backgroundColor: context.backgroundColor,
      resizeToAvoidBottomInset: false,
      body: SafeArea(
        child: MultiRepositoryProvider(
            providers: [
              RepositoryProvider<HomeRepository>(create: (context) => HomeRepository()),
              RepositoryProvider<ProfileRepository>(create: (context) => ProfileRepository()),
              RepositoryProvider<CustomerDetailsRepository>(create: (context) => CustomerDetailsRepository()),
            ],
            child: MultiBlocProvider(
              providers: [
                BlocProvider<ProfileBloc>(create: (context) => ProfileBloc(profileRepository: context.read<ProfileRepository>())),
                BlocProvider<CustomerDetailBloc>(create: (context) => CustomerDetailBloc(repository: context.read<CustomerDetailsRepository>()) /*..add(FetchCustomerDetailFromDBEvent())*/),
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

  const ProfileDetailsViewPage({Key? key, required this.titleName}) : super(key: key);

  @override
  State<ProfileDetailsViewPage> createState() => _ProfileDetailsViewPageState();
}

class _ProfileDetailsViewPageState extends State<ProfileDetailsViewPage> with TickerProviderStateMixin {
  // XFile? pickedImage;
  final picker = ImagePicker();

  // String imagePath="";

  bool isEmail = false;
  bool isWeb = false;

  String webLink = "";

  CustomerDetails? customerDetails;

  late List<AccountDetail> accountDetails;
  late ProfileImageResponse profileImageResponse;

  @override
  void initState() {
    super.initState();
    context.read<CustomerDetailBloc>().add(FetchCustomerDetailFromDBEvent());
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocListener(
      listeners: [
        BlocListener<CustomerDetailBloc, GlobalApiResponseState>(
          listener: (context, state) {
            if (state.status == GlobalApiStatus.loading) {
            } else if (state.status == GlobalApiStatus.completed) {
              setState(() {
                AppLog.i("Profile", "got customerDetails");
                customerDetails = state.data;
              });
            } else if (state.status == GlobalApiStatus.error) {
              ErrorHandler.handleError(state.exception ?? AppException("Something went wrong"));
            }
          },
        ),
        BlocListener<ProfileBloc, GlobalApiResponseState>(
          listener: (context, state) {
            if (state.status == GlobalApiStatus.loading) {
              LoadingDialog.show(context, key: const ObjectKey(""));
            } else if (state.status == GlobalApiStatus.completed) {
              LoadingDialog.hide(context);
              if(state is ProfileApiSuccessState){
                Toastutils.showToast("Profile Picture updated successfully");
                context.read<CustomerDetailBloc>().add(FetchCustomerDetailEvent());///reload customer detail from server
              }
            } else if (state.status == GlobalApiStatus.error) {
              LoadingDialog.hide(context);
              ErrorHandler.handleError(state.exception ?? AppException("Something went wrong"));
            }
          },
        ),
      ],
      child: mainProfileView(),
    );
  }

  Widget mainProfileView() {
    TabController tabController = TabController(length: 2, vsync: this);
    return Stack(
      children: [
        CurvedToolBar(titleName: context.localizations.profile),
        // AppToolbarView(titleName: widget.titleName),

        Padding(
          padding: const EdgeInsets.only(top: curvedToolbarBottomMargin),
          child: Column(
            children: [
              profileDetailsView(),
              TabBar(
                controller: tabController,
                labelColor: context.primaryColor,
                isScrollable: false,
                dividerHeight: 0.0,
                labelPadding: const EdgeInsets.only(left: 15.0, right: 15.0),
                indicatorColor: context.primaryColor,
                indicatorSize: TabBarIndicatorSize.label,
                // unselectedLabelColor: Palette.grey,
                unselectedLabelColor: Theme.of(context).textTheme.bodyLarge!.color,
                labelStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                tabs: [
                  Tab(text: AppLocalizations.of(context)!.accountList),
                  Tab(text: "Share"),
                ],
              ),
              Container(
                child: Expanded(
                  child: TabBarView(
                    controller: tabController,
                    children: [
                      accountList(),
                      ShareView(),
                    ],
                  ),
                ),
              ),
            ],
          ),
        )
      ],
    );
  }

  Widget profileDetailsView() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        profileImage(),
        const SizedBox(height: 10),
        Column(
          children: [
            Text(
              customerDetails?.fullName ?? "",
              style: semiMediumTextStyle(context.regularTextColor, true),
            ),
            const SizedBox(height: halfPadding),
            Text(
              customerDetails?.mobileNumber ?? "",
              style: regularTextStyle(context.regularTextColor, false),
            ),
          ],
        ),
      ],
    );
  }

  Widget profileImage() {
    return Container(
      width: MediaQuery.of(context).size.width,
      height: 100,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Container(
            decoration: BoxDecoration(
              border: Border.all(
                color: context.backgroundColor,
                width: 4,
              ),
              shape: BoxShape.circle,
            ),
            child: Padding(
              padding: const EdgeInsets.all(0.0),
              child: ImageManager().loadUserImage(AppConstants.baseUrl + (customerDetails?.imageUrl ?? ""), 50),
            ),
          ),
          Positioned(
            left: 220,
            top: 70,
            child: GestureDetector(
              onTap: showOptions,
              child: Container(
                width: 25,
                height: 25,
                decoration: BoxDecoration(
                    borderRadius: const BorderRadius.all(Radius.circular(10)),
                    color: context.backgroundColor,
                    border: Border.all(
                      color: context.primaryColor,
                      width: 1.5,
                    )),
                child: Center(
                  child: Icon(
                    Icons.edit,
                    color: Palette.primaryColor,
                    size: 15,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget accountList() {
    accountDetails = customerDetails?.accountDetail ?? [];
    return ListView.builder(
        itemCount: accountDetails.length,
        itemBuilder: (BuildContext context, int index) {
          return AccountListItem(accountDetail: accountDetails[index]);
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
          margin: const EdgeInsets.only(top: 20, bottom: 10, left: 10, right: 10),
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
                decoration: const BoxDecoration(borderRadius: BorderRadius.only(bottomRight: Radius.circular(12), bottomLeft: Radius.circular(12))),
                child: Padding(
                  padding: const EdgeInsets.only(left: 8.0, right: 8.0, top: 8.0, bottom: 20),
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          children: [
                            Padding(
                              padding: const EdgeInsets.only(top: 10.0, left: 5, right: 5),
                              child: Row(
                                children: [
                                  Container(
                                      height: 20,
                                      width: 20,
                                      decoration: BoxDecoration(color: Palette.white, borderRadius: const BorderRadius.all(Radius.circular(6)), border: Border.all(color: Palette.primaryColor, width: 1)),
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
                                      contactResponse.detail?.contactNumber ?? "",
                                      style: const TextStyle(color: Palette.grey, fontSize: 12, fontWeight: FontWeight.normal),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.only(top: 10.0, left: 5, right: 5),
                              child: Row(
                                children: [
                                  Center(
                                      child: Container(
                                          height: 20,
                                          width: 20,
                                          decoration: BoxDecoration(color: Palette.white, borderRadius: const BorderRadius.all(Radius.circular(6)), border: Border.all(color: Palette.primaryColor, width: 1)),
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
                                      style: const TextStyle(color: Palette.grey, fontSize: 12, fontWeight: FontWeight.normal),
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
                              padding: const EdgeInsets.only(top: 10.0, left: 5, right: 5),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Center(
                                      child: Container(
                                          height: 20,
                                          width: 20,
                                          decoration: BoxDecoration(color: Palette.white, borderRadius: const BorderRadius.all(Radius.circular(6)), border: Border.all(color: Palette.primaryColor, width: 1)),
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
                                      style: const TextStyle(color: Palette.grey, fontSize: 12, fontWeight: FontWeight.normal),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Visibility(
                              visible: isWeb,
                              child: Padding(
                                padding: const EdgeInsets.only(top: 10.0, left: 5, right: 5),
                                child: Row(
                                  children: [
                                    Center(
                                        child: Container(
                                            height: 20,
                                            width: 20,
                                            decoration: BoxDecoration(color: Palette.white, borderRadius: const BorderRadius.all(Radius.circular(6)), border: Border.all(color: Palette.primaryColor, width: 1)),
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
                                        style: const TextStyle(color: Palette.grey, fontSize: 12, fontWeight: FontWeight.normal),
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
              Navigator.of(context).pop();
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
              Navigator.of(context).pop();
              getImageFromCamera();
            },
          ),
        ],
      ),
    );
  }

  Future getImageFromGallery() async {
    final ImagePicker picker = ImagePicker();
    final XFile? imageFile = await picker.pickImage(source: ImageSource.gallery);
    if(imageFile!= null){
      context.read<ProfileBloc>().add(UploadProfileImageEvent(File(imageFile.path)));
    }

  }

  Future getImageFromCamera() async {
    var pickedImage = await picker.pickImage(source: ImageSource.camera);
    setState(() {
      if (pickedImage != null) {
        context.read<ProfileBloc>().add(UploadProfileImageEvent(File(pickedImage.path)));
      }
    });
  }
}
