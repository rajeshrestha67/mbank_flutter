import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mbank_app_flutter/network/apiResponse/dataPack/DataPackPackageResponseDetails.dart';
import 'package:mbank_app_flutter/network/repository/DataPackPackageRepository.dart';
import 'package:mbank_app_flutter/ui/dataPack/bloc/dataPackPackageBloc/dataPackPackageBloc.dart';
import '../../../configs/Palette.dart';
import '../../../network/apiResponse/dataPack/DataPackPackageResponse.dart';
import '../../../network/base/ApiResponseState.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import '../../../support/utils/extensions/AppLog.dart';
import '../../custom/appToolbar/AppToolbar.dart';

class DataPackPackageList extends StatelessWidget {
  final void Function(Packages, int) dataPackCallBack;
  final String serviceIdentifier;

  const DataPackPackageList(
      {super.key,
      required this.dataPackCallBack,
      required this.serviceIdentifier});

  @override
  Widget build(BuildContext context) {
    return MultiRepositoryProvider(
      providers: [
        RepositoryProvider<DataPackPackageRepository>(
          create: (context) => DataPackPackageRepository(),
        )
      ],
      child: MultiBlocProvider(
        providers: [
          BlocProvider<DataPackPackageBloc>(
            create: (context) => DataPackPackageBloc(
              dataPackPackageRepository: context.read<DataPackPackageRepository>(),
            )..add(FetchDataPackPackage(
                serviceIdentifier: serviceIdentifier)),
          ),
        ],
        child: DataPackPackageListView(
          dataPackCallBack: dataPackCallBack,
          serviceIdentifier: serviceIdentifier,
        ),
      ),
    );
  }
}

class DataPackPackageListView extends StatefulWidget {
  final void Function(Packages, int) dataPackCallBack;
  final String serviceIdentifier;

  const DataPackPackageListView(
      {super.key,
      required this.dataPackCallBack,
      required this.serviceIdentifier});

  @override
  State<DataPackPackageListView> createState() =>
      _DataPackPackageListViewState();
}

class _DataPackPackageListViewState extends State<DataPackPackageListView>
    with TickerProviderStateMixin {
  String tag = "Data Pack Package View";

  late List<DataPackPackageResponseDetails> dataPackResponseDetailsList;
  late Packages selectedDataPack;

  @override
  void initState() {
    super.initState();
    dataPackResponseDetailsList = [];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          AppToolbarView(titleName: 'Select Data Pack'),
          Expanded(
            child: BlocBuilder<DataPackPackageBloc, ApiResponseState>(
              builder: (context, state) {
                if (state.status == Status.loading) {
                  return const Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      CircularProgressIndicator(),
                      SizedBox(height: 8),
                      Text("loading please wait a moment")
                    ],
                  );
                } else if (state.status == Status.completed) {
                  return dataPackList(state.data);
                } else if (state.status == Status.error) {
                  return Text("Oops Something went wrong! ${state.message}");
                }
                return Container();
              },
            ),
          ),
        ],
      ),
    );
  }


/*  Widget dataPackList(NcellDataPackResponse ncellDataPackResponse) {
    final List<String?> categories = ncellDataPackResponse.details!.packages!
        .map((package) => package.category)
        .toSet()
        .toList();

    TabController tabController = TabController(
        length: categories.length, vsync: this);

    return Column(
      children: [
        Container(
          width: double.infinity,
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.primary,
          ),
          child: Align(
            alignment: Alignment.center,
            child: TabBar(
              controller: tabController,
              labelColor: Colors.black,
              indicatorColor: Palette.white,
              indicatorSize: TabBarIndicatorSize.tab,
              unselectedLabelColor:
              Theme.of(context).textTheme.bodyLarge!.color,
              labelStyle: const TextStyle(fontSize: 13),
              tabs: categories.map((category) => Tab(text: category)).toList(),
            ),
          ),
        ),
        Expanded(
          child: SizedBox(
            child: TabBarView(
              controller: tabController,
              children: categories.map((category) {
                // Generate a list of packages for each category
                final packages = ncellDataPackResponse.details!.packages!
                    .where((package) => package.category == category)
                    .toList();

                return ListView.builder(
                  itemCount: packages.length,
                  shrinkWrap: true,
                  physics: const AlwaysScrollableScrollPhysics(),
                  itemBuilder: (context, index) {
                    final package = packages[index];
                    return GestureDetector(
                      onTap: (){
                        setState(() {
                          selectedNcellDataPack = category![index] as NcellDataPackResponseDetails;
                          widget.dataPackCallBack(selectedNcellDataPack);

                          Navigator.of(context).pop();
                        });
                      },
                      child: Padding(
                        padding: const EdgeInsets.all(4.0),
                        child: Container(
                          decoration: BoxDecoration(
                            border: Border.all(color: Palette.grey),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  package.name.toString(),
                                  style: TextStyle(
                                    color: Palette.primaryColor,
                                    fontWeight: FontWeight.w500,
                                    fontSize: 16,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  '${AppLocalizations.of(context)!.currency} ${package.amount.toString()}',
                                  style: const TextStyle(
                                    color: Palette.grey,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 16,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(package.description.toString()),
                                const SizedBox(height: 4),
                                Text(
                                  'Buy Now',
                                  style: TextStyle(
                                    color: Palette.primaryColor,
                                    fontWeight: FontWeight.w800,
                                    fontSize: 18,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                );
              }).toList(),
            ),
          ),
        ),
      ],
    );
  }*/

  Widget dataPackList(DataPackPackageResponse ncellDataPackResponse) {
    final List<String?> categories = ncellDataPackResponse.details!.packages!
        .map((package) => package.category)
        .toSet()
        .toList();

    TabController tabController = TabController(length: categories.length, vsync: this);

    return Column(
      children: [
        Container(
          width: double.infinity,
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.primary,
          ),
          child: Align(
            alignment: Alignment.center,
            child: TabBar(
              controller: tabController,
              labelColor: Colors.black,
              indicatorColor: Palette.white,
              indicatorSize: TabBarIndicatorSize.tab,
              unselectedLabelColor: Theme.of(context).textTheme.bodyLarge!.color,
              labelStyle: const TextStyle(fontSize: 13),
              tabs: categories.map((category) => Tab(text: category)).toList(),
            ),
          ),
        ),
        Expanded(
          child: SizedBox(
            child: TabBarView(
              controller: tabController,
              children: categories.map((category) {

                final packages = ncellDataPackResponse.details!.packages!
                    .where((package) => package.category == category)
                    .toList();
                final categoryIndex = categories.indexOf(category);

                return ListView.builder(
                  itemCount: packages.length,
                  shrinkWrap: true,
                  physics: const AlwaysScrollableScrollPhysics(),
                  itemBuilder: (context, index) {
                    final package = packages[index];
                    return GestureDetector(
                      onTap: () {
                        setState(() {
                          selectedDataPack = packages[index];
                          widget.dataPackCallBack(selectedDataPack, categoryIndex);
                          Navigator.of(context).pop();
                        });
                      },
                      child: Padding(
                        padding: const EdgeInsets.all(4.0),
                        child: Container(
                          decoration: BoxDecoration(
                            border: Border.all(color: Palette.grey),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  package.name.toString(),
                                  style: TextStyle(
                                    color: Palette.primaryColor,
                                    fontWeight: FontWeight.w500,
                                    fontSize: 16,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  '${AppLocalizations.of(context)!.currency} ${package.amount.toString()}',
                                  style: const TextStyle(
                                    color: Palette.grey,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 16,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(package.description.toString()),
                                const SizedBox(height: 4),
                                Text(
                                  'Buy Now',
                                  style: TextStyle(
                                    color: Palette.primaryColor,
                                    fontWeight: FontWeight.w800,
                                    fontSize: 18,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                );
              }).toList(),
            ),
          ),
        ),
      ],
    );
  }
}
