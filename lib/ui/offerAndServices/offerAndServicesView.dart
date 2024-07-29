import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mbank_app_flutter/configs/Dimens.dart';
import 'package:mbank_app_flutter/configs/Palette.dart';
import 'package:mbank_app_flutter/network/apiResponse/OfferAndServicesResponse.dart';
import 'package:mbank_app_flutter/network/repository/OfferAndServicesRepository.dart';
import 'package:mbank_app_flutter/ui/offerAndServices/bloc/offerAndServices_bloc.dart';
import '../../network/base/ApiResponseState.dart';
import '../custom/appToolbar/AppToolbar.dart';
import 'package:flutter_widget_from_html/flutter_widget_from_html.dart';

class OfferAndServicesView extends StatefulWidget {
  const OfferAndServicesView({super.key});

  @override
  State<OfferAndServicesView> createState() => _OfferAndServicesViewState();
}

class _OfferAndServicesViewState extends State<OfferAndServicesView> {
  @override
  Widget build(BuildContext context) {
    return MultiRepositoryProvider(
      providers: [
        RepositoryProvider<OfferAndServicesRepository>(
          create: (context) => OfferAndServicesRepository(),
        )
      ],
      child: MultiBlocProvider(
        providers: [
          BlocProvider<OfferAndServicesBloc>(
            create: (context) => OfferAndServicesBloc(
              offerAndServicesRepository:
                  context.read<OfferAndServicesRepository>(),
            )..add(FetchOfferAndServicesDetails()),
          ),
        ],
        child: const OfferAndServicesViewPage(),
      ),
    );
  }
}

class OfferAndServicesViewPage extends StatefulWidget {
  const OfferAndServicesViewPage({super.key});

  @override
  State<OfferAndServicesViewPage> createState() =>
      _OfferAndServicesViewPageState();
}

class _OfferAndServicesViewPageState extends State<OfferAndServicesViewPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        color: Colors.green.shade100,
        child: Column(
          children: [
            AppToolbarView(titleName: 'Offer And Services'),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(padding),
                child: BlocBuilder<OfferAndServicesBloc, ApiResponseState>(
                  builder: (context, state) {
                    if (state.status == Status.loading) {
                      return const Center(child: CircularProgressIndicator());
                    } else if (state.status == Status.completed) {
                      return offerAndServicesDetails(state.data);
                    } else if (state.status == Status.error) {
                      return Text(
                          "Oops! Something Went Wrong ${state.message}");
                    }
                    return Container(); // Fallback if no condition matches
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget offerAndServicesDetails(
      OfferAndServicesResponse offerAndServicesResponse) {
    return Padding(
      padding: const EdgeInsets.all(halfPadding),
      child: Container(
          height: MediaQuery.of(context).size.height,
          width: MediaQuery.of(context).size.width,
          decoration: BoxDecoration(
            color: Palette.white,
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
              itemCount: offerAndServicesResponse.details!.length,
              itemBuilder: (context, index) {
                return Padding(
                  padding: const EdgeInsets.all(padding),
                  child: SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          offerAndServicesResponse.details?[index].title ?? '',
                          style: const TextStyle(fontSize: 20),
                        ),
                        HtmlWidget(
                          offerAndServicesResponse.details?[index].info ?? '',
                        ),
                      ],
                    ),
                  ),
                );
              })),
    );
  }
}
