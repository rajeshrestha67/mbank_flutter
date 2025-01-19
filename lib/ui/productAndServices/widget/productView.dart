import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mbank_app_flutter/configs/Dimens.dart';
import 'package:mbank_app_flutter/configs/Palette.dart';
import 'package:mbank_app_flutter/network/apiResponse/productResponse/productAppResponse/ProductAppResponse.dart';
import 'package:mbank_app_flutter/network/repository/ProductAndServiceRepository.dart';
import 'package:flutter_widget_from_html/flutter_widget_from_html.dart';
import 'package:mbank_app_flutter/ui/productAndServices/bloc/productAndServiceBloc.dart';

import '../../../network/base/ApiResponseState.dart';
import '../../custom/appToolbar/AppToolbar.dart';

class ProductView extends StatefulWidget {
  const ProductView({super.key});

  @override
  State<ProductView> createState() => _ProductViewState();
}

class _ProductViewState extends State<ProductView> {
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
        child: const ProductViewPage(),
      ),
    );
  }
}

class ProductViewPage extends StatefulWidget {
  const ProductViewPage({super.key});

  @override
  State<ProductViewPage> createState() =>
      _ProductViewPageState();
}

class _ProductViewPageState extends State<ProductViewPage> {

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    context.read<ProductAndServicesBloc>().add(FetchProductDetails());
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
            return productDetails(state.data);
          } else if (state.status == Status.error) {
            return Text(
                "Oops! Something Went Wrong ${state.message}");
          }
          return Container(); // Fallback if no condition matches
        },
      ),
    );
  }

  Widget productDetails(
      ProductAppResponse productAppResponse) {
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
              itemCount: productAppResponse.details!.length,
              itemBuilder: (context, index) {
                return Padding(
                  padding: const EdgeInsets.all(padding),
                  child: SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          productAppResponse.details?[index].title ?? '',
                          style: const TextStyle(fontSize: 20),
                        ),
                        HtmlWidget(
                          productAppResponse.details?[index].info ?? '',
                        ),
                      ],
                    ),
                  ),
                );
              })),
    );
  }
}
