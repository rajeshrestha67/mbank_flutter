import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mbank_app_flutter/configs/Dimens.dart';
import 'package:mbank_app_flutter/configs/Palette.dart';
import 'package:mbank_app_flutter/network/apiResponse/productResponse/productAppResponse/ProductAppResponse.dart';
import 'package:mbank_app_flutter/network/apiResponse/productResponse/serviceAppResponse/ServiceAppResponse.dart';
import 'package:mbank_app_flutter/network/repository/ProductAndServiceRepository.dart';
import 'package:flutter_widget_from_html/flutter_widget_from_html.dart';
import 'package:mbank_app_flutter/ui/productAndServices/bloc/productAndServiceBloc.dart';

import '../../../network/base/ApiResponseState.dart';
import '../../custom/appToolbar/AppToolbar.dart';

class ServiceView extends StatefulWidget {
  const ServiceView({super.key});

  @override
  State<ServiceView> createState() => _ServiceViewState();
}

class _ServiceViewState extends State<ServiceView> {
  @override
  Widget build(BuildContext context) {
    return MultiRepositoryProvider(
      providers: [
        RepositoryProvider<ProductAndServicesRepository>(
          create: (context) => ProductAndServicesRepository(),
        )
      ],
      child: MultiBlocProvider(
        providers: [
          BlocProvider<ProductAndServicesBloc>(
              create: (context) => ProductAndServicesBloc(
                productAndServicesRepository:
                context.read<ProductAndServicesRepository>(),
              )
          ),
        ],
        child: const ServiceViewPage(),
      ),
    );
  }
}

class ServiceViewPage extends StatefulWidget {
  const ServiceViewPage({super.key});

  @override
  State<ServiceViewPage> createState() =>
      _ServiceViewPageState();
}

class _ServiceViewPageState extends State<ServiceViewPage> {

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    context.read<ProductAndServicesBloc>().add(FetchServiceDetails());
  }

  @override
  Widget build(BuildContext context) {
    return   Padding(
      padding: const EdgeInsets.all(padding),
      child: BlocBuilder<ProductAndServicesBloc, ApiResponseState>(
        builder: (context, state) {
          if (state.status == Status.loading) {
            return const Center(child: CircularProgressIndicator());
          } else if (state.status == Status.completed) {
            return serviceDetails(state.data);
          } else if (state.status == Status.error) {
            return Text(
                "Oops! Something Went Wrong ${state.message}");
          }
          return Container(); // Fallback if no condition matches
        },
      ),
    );
  }

  Widget serviceDetails(
      ServiceAppResponse serviceAppResponse) {
    return Padding(
      padding: const EdgeInsets.all(halfPadding),
      child: Container(
          height: MediaQuery.of(context).size.height,
          width: MediaQuery.of(context).size.width,
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.secondary,
            borderRadius: BorderRadius.circular(10.0),
            boxShadow: [
              BoxShadow(
                spreadRadius: 0,
                blurRadius: 5,
                color: Theme.of(context).shadowColor,
              ),
            ],
          ),
          child: ListView.builder(
              itemCount: serviceAppResponse.details!.length,
              itemBuilder: (context, index) {
                return Padding(
                  padding: const EdgeInsets.all(padding),
                  child: SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          serviceAppResponse.details?[index].title ?? '',
                          style: const TextStyle(fontSize: 20),
                        ),
                        HtmlWidget(
                          serviceAppResponse.details?[index].info ?? '',
                        ),
                      ],
                    ),
                  ),
                );
              })),
    );
  }
}
