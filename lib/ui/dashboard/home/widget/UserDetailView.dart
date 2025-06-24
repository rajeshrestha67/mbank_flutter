import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mbank_app_flutter/network/base/GlobalApiResponseState.dart';
import 'package:mbank_app_flutter/support/exceptions/AppException.dart';
import 'package:mbank_app_flutter/support/utils/extensions/AppLog.dart';
import 'package:mbank_app_flutter/ui/dashboard/home/bloc/customerDetailBloc/customer_detail_bloc.dart';
import 'package:mbank_app_flutter/ui/dashboard/home/bloc/customerDetailBloc/customer_detail_event.dart';
import 'package:mbank_app_flutter/ui/dashboard/home/bloc/customerDetailBloc/customer_detail_state.dart';
import 'package:mbank_app_flutter/ui/dashboard/home/bloc/customerDetailBloc/repository/CustomerDetailsRepository.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

import '../../../../configs/Dimens.dart';
import '../../../../configs/Palette.dart';
import '../../../../network/ErrorHandler.dart';
import '../../../../network/apiResponse/customerDetailResponse/CustomerDetails.dart';
import '../bloc/HomeBloc.dart';
import 'UserAccountItem.dart';

class UserDetailView extends StatefulWidget {
  final Function(CustomerDetails) customerDetails;

  const UserDetailView({super.key, required this.customerDetails});

  @override
  State<UserDetailView> createState() => _UserDetailViewState();
}

class _UserDetailViewState extends State<UserDetailView> {
  final PageController controller = PageController(
    initialPage: 0,
    keepPage: true,
  );

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CustomerDetailBloc, GlobalApiResponseState>(
      builder: (context, state) {
        if (state.status == GlobalApiStatus.loading) {
          return const CircularProgressIndicator();
        } else if (state.status == GlobalApiStatus.completed) {
          if (state is FetchCustomerDetailFromApiSuccessState) {
            CustomerDetails userDetails = state.data;
            if(state.data is CustomerDetails){
              WidgetsBinding.instance.addPostFrameCallback((_) {
                widget.customerDetails.call(userDetails);
              });
            }
            return profileView(state.data);
          } else {
            return const SizedBox.shrink();
          }
        } else if (state.status == GlobalApiStatus.error) {
          ErrorHandler.handleError(state.exception ?? AppException("Something went wrong"));
          return const Text('An error occurred');
        } else {
          // return const SizedBox.shrink();
          return const Text("hello");
        }
      },
    );
  }

  Widget profileView(CustomerDetails userDetails) {
    return Padding(
      padding: const EdgeInsets.only(left: halfPadding, right: halfPadding),
      child: Column(
        children: [
          //const SizedBox(height: 8),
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
            height: 100,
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

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }
}
