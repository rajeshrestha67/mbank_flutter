import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mbank_app_flutter/configs/Dimens.dart';
import 'package:mbank_app_flutter/configs/Palette.dart';
import 'package:mbank_app_flutter/network/apiResponse/BankingServiceResponse.dart';
import 'package:mbank_app_flutter/network/apiResponse/customerDetailResponse/CustomerDetails.dart';
import 'package:mbank_app_flutter/network/repository/HomeRepository.dart';
import 'package:mbank_app_flutter/support/NavigationService.dart';
import 'package:mbank_app_flutter/support/utils/AssetsManager.dart';
import 'package:mbank_app_flutter/support/utils/extensions/BuildContextExtensions.dart';
import 'package:mbank_app_flutter/support/utils/managers/ImageManager.dart';
import 'package:mbank_app_flutter/ui/MoreServices/profileDetails/ProfileDetailsView.dart';
import 'package:mbank_app_flutter/ui/banner/BannerView.dart';
import 'package:mbank_app_flutter/ui/banner/footerBanner/FooterBannerView.dart';
import 'package:mbank_app_flutter/ui/dashboard/Notification/NotificationView/NotificationView.dart';
import 'package:mbank_app_flutter/ui/dashboard/home/bloc/HomeBloc.dart';
import 'package:mbank_app_flutter/ui/dashboard/home/bloc/HomeEvent.dart';
import 'package:mbank_app_flutter/ui/dashboard/home/bloc/customerDetailBloc/customer_detail_bloc.dart';
import 'package:mbank_app_flutter/ui/dashboard/home/bloc/customerDetailBloc/customer_detail_event.dart';
import 'package:mbank_app_flutter/ui/dashboard/home/bloc/customerDetailBloc/repository/CustomerDetailsRepository.dart';
import 'package:mbank_app_flutter/ui/dashboard/home/widget/BankingServiceView.dart';
import 'package:mbank_app_flutter/ui/dashboard/home/widget/EventView.dart';
import 'package:mbank_app_flutter/ui/dashboard/home/widget/HomeRemittanceView.dart';
import 'package:mbank_app_flutter/ui/dashboard/home/widget/IncomeAndExpenses.dart';
import 'package:mbank_app_flutter/ui/dashboard/home/widget/UserDetailView.dart';
import 'package:mbank_app_flutter/ui/dashboard/quickPayment/QuickPayment.dart';

import '../../../support/ConfigConstants/AppConstants.dart';
import '../../customContainerDesign/abstract_background_painter.dart';
import '../../customContainerDesign/bottom_circular_clipper.dart';

class HomeView extends StatefulWidget {
  const HomeView({Key? key}) : super(key: key);

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: MultiRepositoryProvider(
        providers: [
          RepositoryProvider<HomeRepository>(create: (context) => HomeRepository()),
          RepositoryProvider<CustomerDetailsRepository>(create: (context) => CustomerDetailsRepository()),
        ],
        child: MultiBlocProvider(
          providers: [
            BlocProvider<HomeBloc>(
                create: (context) => HomeBloc(
                      homeRepository: context.read<HomeRepository>(),
                    )),
            BlocProvider<CustomerDetailBloc>(
                create: (context) => CustomerDetailBloc(
                      repository: context.read<CustomerDetailsRepository>(),
                    )..add(FetchCustomerDetailEvent())),
          ],
          child: const HomePage(),
        ),
      ),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({Key? key}) : super(key: key);

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final PageController controller = PageController(
    initialPage: 0,
    keepPage: true,
  );
  List<BankingServiceDetails> bankingService = [];
  bool isRemittanceEnable = false;
  bool isRemittanceNew = false;
  CustomerDetails? customerDetails;

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Container(
        color: context.backgroundColor,
        child: Column(
          children: [
            Stack(
              children: [
                SizedBox(
                  height: 290,
                  child: ClipPath(
                    clipper: BottomCircularClipper(),
                    child: CustomPaint(
                      painter: AbstractBackgroundPainter(),
                      child: Column(
                        children: [
                          Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                userProfileImage(),
                                bankBanner(),
                                notificationIcon(),
                              ],
                            ),
                          ),
                          UserDetailView(
                            customerDetails: (CustomerDetails detail) {
                              setState(() {
                                customerDetails = detail;
                              });
                            },
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                Positioned(
                  top: 190,
                  left: 0,
                  right: 0,
                  child: BankingServiceView(
                    onServiceLoaded: (List<BankingServiceDetails> bankingServiceList) {
                      setState(() {
                        for (var bankingService in bankingServiceList) {
                          if (bankingService.uniqueIdentifier == "remittance" && bankingService.type == "dashboard") {
                            if (bankingService.status == "Active") {
                              isRemittanceEnable = true;
                              isRemittanceNew = bankingService.isNewService ?? false;
                            }
                          }
                        }
                        bankingService = bankingServiceList;
                      });
                    },
                  ),
                ),
              ],
            ),
            const EventView(),
            const SizedBox(height: 12),
            isRemittanceEnable
                ? HomeRemittanceView(
                    isRemittanceNew: isRemittanceNew,
                  )
                : const SizedBox.shrink(),
            const SizedBox(height: 12),
            const IncomeAndExpensesView(),
            const SizedBox(height: 12),
            const QuickPayment(),
            const SizedBox(height: 12),
            /*BannerView(
              type: BannerType.WithType,
              bannerService: BannerService.HomeScreenImage,
            ),*/
            FooterBannerView(type: BannerType.WithOutType),
            const SizedBox(height: 110)
          ],
        ),
      ),
    );
  }

  Widget userProfileImage() {
    return GestureDetector(
      onTap: () {
        /* Navigator.of(context)
              .push(MaterialPageRoute(builder: (context) => TestUI()));*/
        Navigator.of(context).push(MaterialPageRoute(builder: (context) => const ProfileDetailsView(titleName: "Profile")));
      },
      child: SizedBox(
        height: 50,
        width: 50,
        child: ImageManager().loadUserImage(AppConstants.baseUrl + (customerDetails?.imageUrl ?? ""), 25),
      ),
    );
  }

  Widget bankBanner() {
    return Expanded(
      child: Image.asset(
        '${AssetsManager.getAssetFilePath()}img_bank_banner.png',
        height: bankBannerHeight,
        color: Colors.white,
      ),
    );
  }

  Widget notificationIcon() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 12),
      child: GestureDetector(
        onTap: () {
          navigateToPage(context, const NotificationView());
        },
        child: Image.asset(
          '${AssetsManager.getIconDir()}ic_bell_notification.png',
          height: 24,
          width: 24,
          color: Palette.white,
        ),
      ),
    );
  }
}
