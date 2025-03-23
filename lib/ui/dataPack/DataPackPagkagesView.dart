import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mbank_app_flutter/configs/Dimens.dart';
import 'package:mbank_app_flutter/configs/Palette.dart';
import 'package:mbank_app_flutter/network/ErrorHandler.dart';
import 'package:mbank_app_flutter/network/apiResponse/CategoryResponse.dart';
import 'package:mbank_app_flutter/network/apiResponse/dataPack/DataPackPackageResponse.dart';
import 'package:mbank_app_flutter/network/base/GlobalApiResponseState.dart';
import 'package:mbank_app_flutter/network/repository/DataPackRepository.dart';
import 'package:mbank_app_flutter/support/decoration/TextStyleManager.dart';
import 'package:mbank_app_flutter/support/exceptions/AppException.dart';
import 'package:mbank_app_flutter/support/utils/ToastUtils.dart';
import 'package:mbank_app_flutter/support/utils/dialogs/LoadingDialog.dart';
import 'package:mbank_app_flutter/support/utils/extensions/AppLog.dart';
import 'package:mbank_app_flutter/support/utils/extensions/BuildContextExtensions.dart';
import 'package:mbank_app_flutter/support/utils/extensions/widget_extensions/ScaffoldWrapper.dart';
import 'package:mbank_app_flutter/support/utils/managers/ImageManager.dart';
import 'package:mbank_app_flutter/ui/custom/appToolbar/CurvedToolbar.dart';
import 'package:mbank_app_flutter/ui/custom/customButton/AppButton.dart';
import 'package:mbank_app_flutter/ui/dataPack/bloc/dataPackPackageBloc/dataPackBloc.dart';
import 'package:mbank_app_flutter/ui/dataPack/bloc/dataPackPackageBloc/dataPackState.dart';

class DataPackPackagesView extends StatefulWidget {
  final Services services;

  const DataPackPackagesView({super.key, required this.services});

  @override
  State<DataPackPackagesView> createState() => _DataPackPackagesViewState();
}

class _DataPackPackagesViewState extends State<DataPackPackagesView> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: MultiRepositoryProvider(
          providers: [RepositoryProvider<DataPackRepository>(create: (context) => DataPackRepository())],
          child: MultiBlocProvider(
            providers: [
              BlocProvider<DataPackBloc>(
                create: (context) => DataPackBloc(
                  dataPackRepository: context.read<DataPackRepository>(),
                )..add(DataPackPackageFetchEvent(serviceIdentifier: widget.services.uniqueIdentifier ?? "")),
              ),
            ],
            child: DataPackPackagePage(
              services: widget.services,
            ),
          ),
        ),
      ),
    );
  }
}

class DataPackPackagePage extends StatefulWidget {
  final Services services;

  const DataPackPackagePage({super.key, required this.services});

  @override
  State<DataPackPackagePage> createState() => _DataPackPackagePageState();
}

class _DataPackPackagePageState extends State<DataPackPackagePage> with TickerProviderStateMixin {
  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        CurvedToolBar(titleName: widget.services.service),
        Padding(
          padding: const EdgeInsets.only(left: halfPadding, right: halfPadding, top: curvedToolbarBottomMargin),
          child: Container(
            child: BlocBuilder<DataPackBloc, GlobalApiResponseState>(builder: (context, state) {
              if (state.status == GlobalApiStatus.loading) {
                return const Center(child: CircularProgressIndicator());
              } else if (state.status == GlobalApiStatus.completed) {
                if (state is DataPackFetchPackagesSuccessState) {
                  // return const Text("data package fetched");
                  return dataPackList(state.data);
                }
                return const SizedBox.shrink();
              } else if (state.status == GlobalApiStatus.error) {
                if (state.exception != null) {
                  ErrorHandler.handleError(state.exception!);
                }
                return const SizedBox.shrink();
              } else {
                return const SizedBox.shrink();
              }
            }),
          ),
        )
      ],
    );
  }

  Widget dataPackList(DataPackPackageResponse dataPackResponse) {
    final List<String?> categories = dataPackResponse.details!.packages!.map((package) => package.category).toSet().toList();
    TabController tabController = TabController(length: categories.length, vsync: this);

    return Card(
      color: Palette.getBackgroundColorWithOpacity(),
      child: Column(
        children: [
          TabBar(
            controller: tabController,
            labelColor: Palette.primaryColor,
            isScrollable: false,
            indicatorColor: Palette.primaryColor,
            indicatorSize: TabBarIndicatorSize.tab,
            unselectedLabelColor: Theme.of(context).textTheme.bodyLarge!.color,
            labelStyle: semiMediumTextStyle(Palette.textColor, false),
            tabs: categories.map((category) => Tab(text: category)).toList(),
          ),
          Expanded(
            child: TabBarView(
              controller: tabController,
              children: categories.map((category) {
                final packages = dataPackResponse.details!.packages!.where((package) => package.category == category).toList();
                final categoryIndex = categories.indexOf(category);

                return ListView.builder(
                  itemCount: packages.length,
                  shrinkWrap: true,
                  physics: const AlwaysScrollableScrollPhysics(),
                  itemBuilder: (context, index) {
                    final package = packages[index];
                    return Padding(
                      padding: const EdgeInsets.all(halfPadding),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          loadImage(package.imagePath),
                          const SizedBox(width: halfPadding),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  package.name.toString(),
                                  style: semiMediumTextStyle(Palette.primaryColor, true),
                                ),
                                const SizedBox(height: extraSmallPadding),
                                Text(package.description.toString()),
                                const SizedBox(height: 4),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          '${context.localizations.currency} ${package.amount.toString()}',
                                          style: semiMediumTextStyle(Palette.textColorBlack, false),
                                        ),
                                        Text(
                                          'View Details',
                                          style: semiMediumTextStyle(Palette.hintTextColor, false),
                                        ),
                                      ],
                                    ),
                                    ElevatedButton(
                                      style: filledStyle(),
                                      onPressed: () {},
                                      child: Text(
                                        "Buy Now",
                                        style: semiMediumTextStyle(Palette.textColorWhite, false),
                                      ),
                                    )
                                  ],
                                )
                              ],
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                );
              }).toList(),
            ),
          ),
        ],
      ),
    );
  }

  ButtonStyle filledStyle() {
    return ElevatedButton.styleFrom(
      backgroundColor: Palette.primaryColor,
      padding: const EdgeInsets.only(left: halfPadding, right: halfPadding),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.all(Radius.circular(buttonRadius)),
      ),
    );
  }

  Widget loadImage(String? imagePath) {
    return CachedNetworkImage(
      width: 50,
      height: 50,
      imageUrl: imagePath ?? "",
      placeholder: (context, url) => Image.asset(
        'assets/icons/ic_image_placeholder.png',
      ),
      errorWidget: (context, url, error) => Image.asset(
        'assets/icons/ic_image_placeholder.png',
      ),
    );
  }
}
