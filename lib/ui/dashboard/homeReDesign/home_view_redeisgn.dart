import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mbank_app_flutter/network/ErrorHandler.dart';
import 'package:mbank_app_flutter/network/apiResponse/BankingServiceResponse.dart';
import 'package:mbank_app_flutter/network/apiResponse/CategoryResponse.dart';
import 'package:mbank_app_flutter/network/base/ApiResponseState.dart';
import 'package:mbank_app_flutter/network/repository/HomeRepository.dart';
import 'package:mbank_app_flutter/support/constants/BankingServiceConstants.dart';
import 'package:mbank_app_flutter/ui/bankTransfer/SendMoneyView.dart';
import 'package:mbank_app_flutter/ui/bankTransfer/fundTransfer/FundTransferView.dart';
import 'package:mbank_app_flutter/ui/banner/footerBanner/FooterBannerView.dart';
import 'package:mbank_app_flutter/ui/categoryServices/CategoryServiceView.dart';
import 'package:mbank_app_flutter/ui/dashboard/home/bloc/HomeBloc.dart';
import 'package:mbank_app_flutter/ui/dashboard/home/bloc/HomeEvent.dart';
import 'package:mbank_app_flutter/ui/dashboard/homeReDesign/widget/BankingServiceItemView.dart';
import 'package:mbank_app_flutter/ui/dashboard/homeReDesign/widget/CategoryItemView.dart';
import 'package:mbank_app_flutter/ui/dashboard/homeReDesign/widget/UserAccountItem.dart';
import 'package:mbank_app_flutter/ui/dashboard/quickPayment/quick_payment.dart';
import 'package:mbank_app_flutter/ui/dashboard/widget/BankBannerViewRe.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

import '../../../configs/Dimens.dart';
import '../../../configs/Palette.dart';
import '../../../l10n/localizatoinBloc/localization_bloc.dart';
import '../../../network/apiResponse/customerDetailResponse/CustomerDetails.dart';
import '../../../support/ConfigConstants/AppConstants.dart';
import '../../categoryServices/serviceList/CategoryServiceListView.dart';
import '../../customContainerDesign/abstract_background_painter.dart';
import '../../customContainerDesign/bottom_circular_clipper.dart';
import '../../decoration/TextStyleManager.dart';
import '../../immediateService/ImmediateServiceScreen.dart';
import '../../topUp/MobileTopUpView.dart';

import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class ReDesignHomeView extends StatefulWidget {
  const ReDesignHomeView({Key? key}) : super(key: key);

  @override
  State<ReDesignHomeView> createState() => _ReDesignHomeViewState();
}

class _ReDesignHomeViewState extends State<ReDesignHomeView> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: MultiRepositoryProvider(
        providers: [
          RepositoryProvider<HomeRepository>(
            create: (context) => HomeRepository(),
          ),
        ],
        child: MultiBlocProvider(
          providers: [
            BlocProvider<CustomerDetailBloc>(
                create: (context) => HomeBloc(
                      homeRepository: context.read<HomeRepository>(),
                    )..add(FetchUserDetail())),
            BlocProvider<BankingServiceBloc>(
                create: (context) => HomeBloc(
                      homeRepository: context.read<HomeRepository>(),
                    )..add(FetchBankingService())),
            BlocProvider<CategoryBloc>(
                create: (context) => HomeBloc(
                      homeRepository: context.read<HomeRepository>(),
                    )..add(FetchCategoryWiseService())),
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
  late CustomerDetails customerDetails;
  final PageController controller = PageController(
    initialPage: 0,
    keepPage: true,
    viewportFraction: 0.93,
  );

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Container(
        // color: Colors.grey.shade200,
        color: Theme.of(context).colorScheme.surface,

        child: Column(
          children: [
            Stack(
              children: [
                SizedBox(
                  height: 330,
                  child: ClipPath(
                    clipper: BottomCircularClipper(),
                    child: CustomPaint(
                      painter: AbstractBackgroundPainter(),
                      child: Column(
                        children: [
                          const BankBannerView(),
                          _buildCustomerDetailBlocBuilder(),
                        ],
                      ),
                    ),
                  ),
                ),
                Positioned(
                  top: 220,
                  left: 0,
                  right: 0,
                  child: _buildBankingServiceBlocBuilder(),
                ),
              ],
            ),
            loadEventView(),

            const SizedBox(height: 12,),
            Stack(
              alignment: Alignment.centerRight,
              children: [
                quickPaymentView(context),
                GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const QuickPayment()),
                    );
                  },
                  child: Container(
                    margin: const EdgeInsets.only(
                      top: 60,
                      right: 20,
                    ),
                    child: viewMoreIcon(),
                  ),
                ),
              ],
            ),
            const SizedBox(
              height: 12,
            ),
            FooterBannerView(type: BannerType.WithOutType),
            const SizedBox(
              height: 110,
            )
          ],
        ),
      ),
    );
  }

  Widget _buildCustomerDetailBlocBuilder() {
    return BlocBuilder<CustomerDetailBloc, ApiResponseState>(
      builder: (context, state) {
        if (state.status == Status.loading) {
          return const CircularProgressIndicator();
        } else if (state.status == Status.completed) {
          return profileView(state.data);
        } else if (state.status == Status.error) {
          ErrorHandler.handleError(state.exception);
          return const Text('An error occurred');
        } else {
          return const SizedBox.shrink();
        }
      },
    );
  }

  Widget profileView(CustomerDetails userDetails) {
    customerDetails = userDetails;
    return Padding(
      padding: const EdgeInsets.only(left: halfPadding, right: halfPadding),
      child: Column(
        children: [
          const SizedBox(height: 8),
          userAccountPageView(userDetails),
        ],
      ),
    );
  }

  userAccountPageView(CustomerDetails userDetails) {
    if (userDetails.accountDetail != null) {
      final pages = List.generate(
          userDetails.accountDetail!.length,
          (index) => UserAccountItem(
                accountDetail: userDetails.accountDetail![index],
              ));
      return Column(
        children: [
          SizedBox(
            height: 115,
            child: PageView.builder(
                controller: controller,
                clipBehavior: Clip.none,
                itemBuilder: (_, index) {
                  // return pages[index];
                  return pages[index % pages.length];
                }),
          ),
          Visibility(
            visible: true,
            child: SmoothPageIndicator(
              controller: controller,
              count: pages.length,
              effect: const ExpandingDotsEffect(
                dotHeight: 7,
                dotWidth: 7,
                // activeDotColor: Palette.accentColor,
                activeDotColor: Palette.white,
              ),
            ),
          ),
        ],
      );
    } else {
      return Container();
    }
  }

  Widget _buildBankingServiceBlocBuilder() {
    return BlocBuilder<BankingServiceBloc, ApiResponseState>(
      builder: (context, state) {
        if (state.status == Status.completed) {
          return loadBankingService(state.data, context);
        } else {
          return const SizedBox.shrink();
        }
      },
    );
  }

  Widget loadBankingService(
      List<BankingServiceDetails> data, BuildContext context) {
    List<BankingServiceDetails> activeService = data;
    final textColor = Theme.of(context).textTheme.bodyLarge!.color;
    return Padding(
      padding: const EdgeInsets.only(left: halfPadding, right: halfPadding),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 12.0),
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.onBackground,
              borderRadius: const BorderRadius.all(Radius.circular(15)),
              boxShadow: [
                BoxShadow(
                  blurRadius: 5,
                  color: Theme.of(context).shadowColor,
                  blurStyle: BlurStyle.normal,
                  spreadRadius: 1,
                ),
              ],
            ),
            height: 95,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8.0),
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                // itemCount: activeService.length,
                itemCount: 3,
                itemBuilder: (BuildContext context, int index) =>
                    GestureDetector(
                  child: BankingServiceItemView(
                      bankingServiceDetail: activeService[index]),
                  onTap: () {
                    handleBankServiceNavigation(activeService[index]);
                  },
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  void handleBankServiceNavigation(BankingServiceDetails bankingService) {
    BankingServiceConstants bankingServiceConstants =
        BankingServiceConstants.values.byName(bankingService.uniqueIdentifier!);

    debugPrint(" constants name:: ${bankingServiceConstants.name}");
    debugPrint("service constants: $bankingServiceConstants");
    Widget view;

    switch (bankingServiceConstants) {
      case BankingServiceConstants.cardless_transfer:
        //startActivity(new Intent(getContext(), OTPRequestActivity.class));
        view = const ImmediateServiceScreen();
        break;

      case BankingServiceConstants.bank_transfer:
        //startActivity(new Intent(getContext(), SendMoneyActivity.class));
        view = const SendMoneyView();
        break;
      case BankingServiceConstants.load_fund:
        //startActivity(new Intent(getContext(), LoadFundActivity.class));
        view = const ImmediateServiceScreen();
        break;
      case BankingServiceConstants.load_wallet:
        //startActivity(new Intent(getContext(), LoadWalletActivity.class));
        view = const ImmediateServiceScreen();
        break;

      case BankingServiceConstants.credit_card:
        // startActivity(new Intent(getContext(), CreditCardActivity.class));
        view = const ImmediateServiceScreen();
        break;
      case BankingServiceConstants.qr_payment:
        /* Log.d("PERMISSION_MANAGER", String.valueOf(ActivityCompat.checkSelfPermission(getContext(), Manifest.permission.CAMERA)));
        checkPermission();
        if (permissionGranted) {
          Intent intent = new Intent(getContext(), QRSupportingActivity.class);
          startActivity(intent);
        } else {
          requestCameraPermission();
        }*/
        view = const ImmediateServiceScreen();
        break;
      case BankingServiceConstants.remittance:
        /*Intent intent = new Intent(getContext(), RemittanceActivity.class);
        startActivity(intent);*/
        view = const ImmediateServiceScreen();
        break;
      case BankingServiceConstants.fund_transfer_dashboard:
        view = const FundTransferView();
        break;

      case BankingServiceConstants.change_mpin:
        // startActivity(new Intent(getContext(), ChangePinnActivity.cla
        // ss));
        view = const ImmediateServiceScreen();
        break;

      case BankingServiceConstants.downloaded_pdf:
        // startActivity(new Intent(getContext(), DownloadActivity.class));
        view = const ImmediateServiceScreen();
        break;

      case BankingServiceConstants.suggestion_box:
        // startActivity(new Intent(getContext(), SuggestionboxActivity.class).putExtra("name", "Suggestion Box"));
        view = const ImmediateServiceScreen();
        break;

      case BankingServiceConstants.coop_transfer:
        /* startActivity(new Intent(getActivity(), ConnectIPSActivity.class)
            .putExtra("isCoop", "true")
            .setFlags(Intent.FLAG_ACTIVITY_SINGLE_TOP));*/
        view = const ImmediateServiceScreen();
        break;
      default:
        /*ComingSoonDialogue comingSoonDialogue = new ComingSoonDialogue();
        comingSoonDialogue.show(getChildFragmentManager(), "");*/
        view = const ImmediateServiceScreen();
        break;
    }
    Navigator.push(context, MaterialPageRoute(builder: (context) {
      return view;
    }));
  }

  Widget loadEventView() {
    return Container(
      color: Theme.of(context).colorScheme.onBackground,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 16),
        child: Container(
          decoration: BoxDecoration(
            color: Palette.getBackgroundColorWithOpacity(),
            borderRadius: const BorderRadius.all(Radius.circular(6)),
            border: Border.all(
              color: Colors.lightGreenAccent,
              // color: Colors.purple,
              width: 1.0,
            ),
          ),
          child: Padding(
            padding: const EdgeInsets.all(halfPadding),
            child: Row(
              children: [
                Image.asset(
                  "assets/icons/ic_badge.png",
                  height: 30,
                  width: 30,
                  color: Palette.primaryColor,
                  // color: Colors.purple,
                ),
                const SizedBox(width: 4),
                const Flexible(
                  child: Text(
                    "mBank मोबाइल बैंकिंग मार्फत IME Pay मा लोड गर्नेलाई गजब को अफर !! रु १००० भन्दा माथि लोड गर्ने ग्राहकहरु लाई रु १०० सम्म cashback !! ",
                    style: TextStyle(fontSize: 11, color: Palette.black),
                  ),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget quickPaymentView(BuildContext context) {
    final textColor = Theme.of(context).textTheme.bodyLarge!.color;
    return Container(
      color: Theme.of(context).colorScheme.onBackground,
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.only(left: padding, right: padding, top: 24),
            child: Row(
              children: [
                Text(
                  AppLocalizations.of(context)!.quickPayments,
                  // style: mediumHeadingStyle(Palette.textColor),
                  style: mediumHeadingStyle(textColor!),
                ),
                const Spacer(),
                GestureDetector(
                  onTap: (){
                    bool isEnglish = context.read<LocalizationBloc>().state == const Locale('en');
                    context.read<LocalizationBloc>().add(
                      LocalizationChanged(!isEnglish),
                    );
                  },
                  child: Text(
                    context.read<LocalizationBloc>().state == const Locale('en')
                        ?  AppLocalizations.of(context)!.changeToNepali
                        :  AppLocalizations.of(context)!.changeToEnglish,
                  ),
                ),
              ],
            ),
          ),
          BlocBuilder<CategoryBloc, ApiResponseState>(
            builder: (context, state) {
              if (state.status == Status.completed) {
                return loadCategories(state.data);
              } else {
                return Container();
              }
            },
          ),
        ],
      ),
    );
  }

  Widget loadCategories(List<CategoryDetails> categoryDetailsList) {
    /* return Expanded(
      child:*/
    return Padding(
      padding: const EdgeInsets.only(
        top: padding,
        left: halfPadding,
        right: halfPadding,
      ),
      child: GridView.count(
        crossAxisCount: 4,
        shrinkWrap: true,
        physics: const PageScrollPhysics(),
        children: List.generate(7, (index) {
          CategoryDetails categoryDetails = categoryDetailsList[index];
          return GestureDetector(
            child: CategoryItemView(categoryDetails: categoryDetails),
            onTap: () {
              switch (categoryDetails.name!.toLowerCase()) {
                case "category":
                case "mobile top-up":
                case "mobile -top up":
                case "top up":
                  Navigator.push(context, MaterialPageRoute(builder: (context) {
                    return MobileTopupView(
                      categoryDetails: categoryDetails,
                      customerDetails: customerDetails,
                    );
                  }));
                  break;
                default:
                  if (categoryDetails.services != null &&
                      categoryDetails.services!.length > 1) {
                    List<Services> serviceList = categoryDetails.services!;
                    Navigator.push(context,
                        MaterialPageRoute(builder: (context) {
                          return CategoryServiceListView(
                              title: categoryDetails.name ?? '',
                              serviceList: serviceList);
                        }));
                  } else {
                    if (categoryDetails.services != null &&
                        categoryDetails.services!.isNotEmpty) {
                      Services services = categoryDetails.services![0];
                      Navigator.push(context,
                          MaterialPageRoute(builder: (context) {
                            return CategoryServiceView(services: services);
                          }));
                    }
                  }

                  break;
              }
            },
          );
        }),
      ),
      /*),*/
    );
  }

  Widget viewMoreIcon() {
    final textColor = Theme.of(context).textTheme.bodySmall!.color;
    return SizedBox(
      height: 76,
      width: 76,
      child: Column(
        children: [
          Container(
            height: 50,
            width: 50,
            decoration: BoxDecoration(
              // color: Palette.iconBackground,
              color: Theme.of(context).colorScheme.secondaryContainer,
              shape: BoxShape.circle, // Circular shape
            ),
            child: Center(
              child: Image.asset(
                'assets/icons/ic_view_more.png',
                height: 40,
                width: 40,
                color: Theme.of(context).iconTheme.color,
              ),
            ),
          ),
          const SizedBox(
            height: 4,
          ),
          Text(
            "View More",
            // style: smallTextStyle(Palette.textColor),
            style: smallTextStyle(textColor!),
          )
        ],
      ),
    );
  }
}
