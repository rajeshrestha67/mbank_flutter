import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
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
import 'package:mbank_app_flutter/ui/dashboard/home/widget/BankingServiceView.dart';
import 'package:mbank_app_flutter/ui/dashboard/home/widget/CategoryItemView.dart';
import 'package:mbank_app_flutter/ui/dashboard/home/widget/EventView.dart';
import 'package:mbank_app_flutter/ui/dashboard/home/widget/IncomeAndExpenses.dart';
import 'package:mbank_app_flutter/ui/dashboard/home/widget/UserAccountItem.dart';
import 'package:mbank_app_flutter/ui/dashboard/home/widget/UserDetailView.dart';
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
        color: Theme.of(context).colorScheme.surface,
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
                      child: const Column(
                        children: [
                          BankBannerView(),
                          UserDetailView(),
                        ],
                      ),
                    ),
                  ),
                ),
                const Positioned(
                  top: 190,
                  left: 0,
                  right: 0,
                  child: BankingServiceView(),
                ),
              ],
            ),
            const EventView(),
            const SizedBox(height: 12),
            const IncomeAndExpensesView(),
            const SizedBox(height: 12),
            Stack(
              alignment: Alignment.centerRight,
              children: [
                quickPaymentView(context),
                GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) => const QuickPayment()),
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
                itemBuilder: (context, index) {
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
                dotHeight: 5,
                dotWidth: 5,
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

  Widget quickPaymentView(BuildContext context) {
    final textColor = Theme.of(context).textTheme.bodyLarge!.color;
    return Container(
      color: Theme.of(context).colorScheme.onBackground,
      child: Column(
        children: [
          Padding(
            padding:
                const EdgeInsets.only(left: padding, right: padding, top: 24),
            child: Row(
              children: [
                Text(
                  AppLocalizations.of(context)!.quickPayments,
                  // style: mediumHeadingStyle(Palette.textColor),
                  style: mediumHeadingStyle(textColor!),
                ),
                const Spacer(),
                GestureDetector(
                  onTap: () {
                    bool isEnglish = context.read<LocalizationBloc>().state ==
                        const Locale('en');
                    context.read<LocalizationBloc>().add(
                          LocalizationChanged(!isEnglish),
                        );
                    print(!isEnglish);
                  },
                  child: Text(
                    context.read<LocalizationBloc>().state == const Locale('en')
                        ? AppLocalizations.of(context)!.changeToNepali
                        : AppLocalizations.of(context)!.changeToEnglish,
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
