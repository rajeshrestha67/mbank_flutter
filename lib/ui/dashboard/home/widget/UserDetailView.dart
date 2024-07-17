import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

import '../../../../configs/Dimens.dart';
import '../../../../configs/Palette.dart';
import '../../../../network/ErrorHandler.dart';
import '../../../../network/apiResponse/customerDetailResponse/CustomerDetails.dart';
import '../../../../network/base/ApiResponseState.dart';
import '../bloc/HomeBloc.dart';
import 'UserAccountItem.dart';

class UserDetailView extends StatefulWidget {
  const UserDetailView({super.key});

  @override
  State<UserDetailView> createState() => _UserDetailViewState();
}

class _UserDetailViewState extends State<UserDetailView> {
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
}
