import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'package:mbank_app_flutter/configs/Palette.dart';
import 'package:mbank_app_flutter/configs/Strings.dart';
import 'package:mbank_app_flutter/network/ErrorHandler.dart';
import 'package:mbank_app_flutter/network/apiResponse/customerDetailResponse/CustomerDetailResponse.dart';
import 'package:mbank_app_flutter/network/apiResponse/customerDetailResponse/CustomerDetails.dart';
import 'package:mbank_app_flutter/network/base/GlobalApiResponseState.dart';
import 'package:mbank_app_flutter/support/exceptions/AppException.dart';
import 'package:mbank_app_flutter/support/utils/dialogs/LoadingDialog.dart';
import 'package:mbank_app_flutter/ui/custom/appToolbar/AppToolbar.dart';
import 'package:mbank_app_flutter/ui/widgets/accounts/bloc/AccountBloc.dart';
import 'package:mbank_app_flutter/ui/widgets/accounts/bloc/AccountEvent.dart';
import 'package:mbank_app_flutter/ui/widgets/accounts/repository/AccountRepository.dart';



class AccountInfoView extends StatefulWidget {
  const AccountInfoView({Key? key}) : super(key: key);

  @override
  State<AccountInfoView> createState() => _AccountInfoViewState();
}

class _AccountInfoViewState extends State<AccountInfoView>
    with TickerProviderStateMixin {



   @override
  Widget build(BuildContext context) {
    return MultiRepositoryProvider(
        providers: [
          RepositoryProvider<AccountRepository>(
              create: (context) => AccountRepository())
        ],
        child: MultiBlocProvider(
          providers: [
            BlocProvider<AccountBloc>(
                create: (context) => AccountBloc(
                    accountRepository: context.read<AccountRepository>())
                //   ..add(FetchAccount()))
                  ..add(FetchCustomerDetails()))
          ],
          child: const AccountInfoViewPage(),
        ));
  }



}

class AccountInfoViewPage extends StatefulWidget {
  const AccountInfoViewPage({Key? key}) : super(key: key);

  @override
  State<AccountInfoViewPage> createState() => _AccountInfoViewPageState();
}

class _AccountInfoViewPageState extends State<AccountInfoViewPage>
    with TickerProviderStateMixin {
  TabController? _tabController;
  String? imageFile="";
  late CustomerDetails customerDetails;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController?.dispose();
    super.dispose();
  }

  getProfileImage() async {
    try {
      final pickedImage = await ImagePicker().pickImage(source: ImageSource.gallery);
      if (pickedImage != null) {
        setState(() {
          imageFile = pickedImage.path;
        });
      }
    } catch (e) {
      print("Error in getProfileImage: $e");
    }
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Container(
          decoration: BoxDecoration(
            color: Palette.getBackgroundColorWithOpacity(),
          ),
          child: Column(
            children: [
              AppToolbarView(titleName: Strings.profile),
              mainProfileView(),
            ],
          ),
        ),
      ),
    );
  }
  Widget mainProfileView() {
    return BlocListener<AccountBloc, GlobalApiResponseState>(
      listener: (context, state) {
        switch (state.status) {
          case GlobalApiStatus.loading:
            LoadingDialog.show(context, key: const ObjectKey("requesting AccountInfo.."));
            break;
          case GlobalApiStatus.completed:
            LoadingDialog.hide(context);
            //CustomerDetailResponse customerDetailResponse=state.data;
            customerDetails=state.data!;
            break;

          case GlobalApiStatus.error:
            LoadingDialog.hide(context);
            ErrorHandler.handleError(state.exception ?? AppException("Something went wrong"));
            break;

          default:
            LoadingDialog.hide(context);
        }
      },
      child: Column(
        children: [
          profileDetailView(),
          configureTabLayout(),
        ],

      ),
    );
  }

  Widget profileDetailView() {
    return Padding(
      padding:  const EdgeInsets.all(5.0),
      child: Container(
        width: double.maxFinite,
        decoration: const BoxDecoration(
          color: Palette.white,
          borderRadius: BorderRadius.all(Radius.circular(12)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisSize: MainAxisSize.max,
          children: [
            const SizedBox(
              height: 20,
            ),
            Stack(clipBehavior: Clip.none, children: [
              Container(
                width: 100,
                height: 100,
                decoration: BoxDecoration(
                  border: Border.all(color: Palette.primaryColor, width: 1),
                  shape: BoxShape.circle,
                ),
                child: CircleAvatar(
                  radius: 50,
                  backgroundImage: AssetImage(imageFile??"assets/images/profile_img.jpeg"),
                ),
              ),
              Positioned(
                left: 70,
                top: 70,
                child: GestureDetector(
                  onTap: () {
                    print("onTap triggered");
                    setState(() async {
                      print("Calling getProfileImage");
                      await getProfileImage();
                      print("getProfileImage completed");
                    });
                  },

                  child: AbsorbPointer(
                    child: Container(
                      width: 20,
                      height: 20,
                      decoration: BoxDecoration(
                          borderRadius: const BorderRadius.all(Radius.circular(8)),
                          color: Palette.white,
                          border: Border.all(
                            color: Palette.primaryColor,
                            width: 1.5,
                          )),
                      child:  Center(
                        child: Icon(
                          Icons.add,
                          color: Palette.primaryColor,
                          size: 15,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ]),
            const SizedBox(
              height: 10,
            ),
             Text(
              customerDetails.fullName!,
              style: const TextStyle(
                color: Palette.textColor,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(
              height: 10,
            ),
             Text(
              customerDetails.mobileNumber,
              style: const TextStyle(
                color: Palette.textColor,
                fontSize: 14,
                fontWeight: FontWeight.normal,
              ),
            ),
            const SizedBox(
              height: 10,
            ),
            Container(
              height: 60,
              width: double.maxFinite,
              decoration:  BoxDecoration(
                color: Palette.primaryColor,
                borderRadius: const BorderRadius.only(
                  bottomLeft: Radius.circular(12),
                  bottomRight: Radius.circular(12),
                ),
              ),
              child: Center(
                child: Container(
                  height: 40,
                  decoration: const BoxDecoration(
                    color: Palette.white,
                    borderRadius: BorderRadius.all(Radius.circular(8)),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: const [
                        Icon(Icons.qr_code_sharp, size: 15),
                        SizedBox(
                          width: 4,
                        ),
                        Text(
                          Strings.showQr,
                          style: TextStyle(fontSize: 12),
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
    );
  }

  Widget configureTabLayout() {
    return Column(
      children: [
        Container(
          color: Palette.white,
          child: Align(
            alignment: Alignment.center,
            child: TabBar(
              controller: _tabController,
              labelColor: Palette.textColor,
              isScrollable: false,
              indicatorColor: Palette.primaryColor,
              unselectedLabelColor: Palette.grey,
              labelStyle: const TextStyle(fontSize: 12),
              tabs: const [
                Tab(
                  text: Strings.generalInfo,
                ),
                Tab(
                  text: Strings.accountList,
                ),
                Tab(
                  text: Strings.contactUs,
                ),
              ],
            ),
          ),
        ),
        const SizedBox(
          height: 20,
        ),
        Expanded(
          child: TabBarView(
            controller: _tabController,
            children:  [
              generalInfo(),
              const Text('Account List'),
              const Text('Contact Us'),
            ],
          ),
        ),
      ],
    );
  }

  Widget generalInfo() {
    return Container(
      color: Palette.white,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Padding(
            padding: const EdgeInsets.only(
              left: 10.0,
              right: 10.0,
              top: 10.0,
              bottom: 10.0,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children:  [
                Icon(
                  Icons.account_circle_outlined,
                  size: 30,
                  color: Palette.primaryColor,
                ),
                const SizedBox(
                  width: 10,
                ),
                Expanded(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      Text(
                        Strings.personalDetails,
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.normal,
                        ),
                      ),
                      SizedBox(
                        height: 5,
                      ),
                      Text(
                        'Phone Number, Name, Address etc.',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.normal,
                          color: Palette.grey,
                        ),
                        maxLines: 4,
                      ),
                    ],
                  ),
                ),
                Icon(
                  Icons.keyboard_arrow_down_outlined,
                  size: 30,
                  color: Palette.primaryColor,
                ),
              ],
            ),
          ),
          Container(
            width: double.infinity,
            color: Palette.grey.withOpacity(0.2),
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.max,
                children: const [
                  Text(
                    'name:' + Strings.customerNameTest,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

}

