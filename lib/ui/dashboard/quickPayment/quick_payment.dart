import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../configs/Dimens.dart';
import '../../../network/apiResponse/CategoryResponse.dart';
import '../../../network/apiResponse/customerDetailResponse/CustomerDetails.dart';
import '../../../network/base/ApiResponseState.dart';
import '../../../network/repository/HomeRepository.dart';
import '../../custom/appToolbar/AppToolbar.dart';
import '../../customContainerDesign/abstract_background_painter.dart';
import '../../customContainerDesign/bottom_circular_clipper.dart';
import '../../decoration/Styles.dart';
import '../home/bloc/HomeBloc.dart';
import '../home/bloc/HomeEvent.dart';
import '../homeReDesign/widget/load_categories.dart';
import '../widget/BankBannerView.dart';


class QuickPayment extends StatefulWidget {
  const QuickPayment({Key? key}) : super(key: key);

  @override
  State<QuickPayment> createState() => _QuickPaymentState();
}

class _QuickPaymentState extends State<QuickPayment>  {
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
          child: const QuickPaymentPage(),
        ),
      ),
    );
  }
}

class QuickPaymentPage extends StatefulWidget {
  const QuickPaymentPage({super.key});

  @override
  State<QuickPaymentPage> createState() => _QuickPaymentPageState();
}

class _QuickPaymentPageState extends State<QuickPaymentPage> {
  late CustomerDetails customerDetails = CustomerDetails(mobileNumber: '');
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Container(
        color: Theme.of(context).colorScheme.surface,
        child: Column(
          children: [
            AppToolbarView(titleName:"Quick Payment"),

            Expanded(
              flex: 4,
              child: Stack(
                children: [
                  Padding(
                    padding: const EdgeInsets.only(
                      left: padding,
                      top: padding,
                      right: padding,
                      bottom: 65,
                    ),
                    child: Container(
                      height: double.infinity,
                      width: MediaQuery.of(context).size.width,
                      decoration: getCircularEdgeWhiteBg(context),
                      child: loadQuickPaymentCategories(),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget loadQuickPaymentCategories() {
    return BlocBuilder<CategoryBloc, ApiResponseState>(
      builder: (context, state) {
        if (state.status == Status.completed) {
          return CategoryLoader(
            context: context,
            customerDetails: customerDetails,
          ).loadCategories(state.data);
        } else {
          return Container();
        }
      },
    );
  }
}
