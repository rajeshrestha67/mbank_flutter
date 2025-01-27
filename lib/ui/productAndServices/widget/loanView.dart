import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_widget_from_html_core/flutter_widget_from_html_core.dart';
import 'package:mbank_app_flutter/configs/Dimens.dart';
import 'package:mbank_app_flutter/configs/Palette.dart';
import 'package:mbank_app_flutter/network/apiResponse/productResponse/LoanAppResponse/LoanAppResponse.dart';
import 'package:mbank_app_flutter/network/apiResponse/productResponse/productAppResponse/ProductAppResponse.dart';
import 'package:mbank_app_flutter/network/repository/ProductAndServiceRepository.dart';
import 'package:mbank_app_flutter/ui/productAndServices/bloc/productAndServiceBloc.dart';

import '../../../network/base/ApiResponseState.dart';
import '../../custom/appToolbar/AppToolbar.dart';

class LoanView extends StatefulWidget {
  const LoanView({super.key});

  @override
  State<LoanView> createState() => _LoanViewState();
}

class _LoanViewState extends State<LoanView> {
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
        child: const LoanViewPage(),
      ),
    );
  }
}

class LoanViewPage extends StatefulWidget {
  const LoanViewPage({super.key});

  @override
  State<LoanViewPage> createState() =>
      _LoanViewPageState();
}

class _LoanViewPageState extends State<LoanViewPage> {

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    context.read<ProductAndServicesBloc>().add(FetchLoanDetails());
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
            return loanDetails(state.data);
          } else if (state.status == Status.error) {
            return Text(
                "Oops! Something Went Wrong ${state.message}");
          }
          return Container(); // Fallback if no condition matches
        },
      ),
    );
  }

  Widget loanDetails(
      LoanAppResponse loanAppResponse) {

    List<InlineSpan> parseHtml(String html) {
      List<InlineSpan> spans = [];
      final tagRegex = RegExp(r"<(/?)(\w+)(.*?)>([^<]*)");
      final matches = tagRegex.allMatches(html);

      for (final match in matches) {
        final tag = match.group(2);
        final content = match.group(4);

        if (content != null && content.isNotEmpty) {
          switch (tag) {
            case "h1":
              spans.add(TextSpan(
                text: content.trim(),
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.blue,
                ),
              ));
              break;

            case "p":
              spans.add(TextSpan(
                text: "\n$content\n",
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.black,
                ),
              ));
              break;

            default:
              spans.add(TextSpan(
                text: content.trim(),
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey,
                ),
              ));
          }
        }
      }
      return spans;
    }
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
              itemCount: loanAppResponse.details!.length,
              itemBuilder: (context, index) {
                return Padding(
                  padding: const EdgeInsets.all(padding),
                  child: SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          loanAppResponse.details?[index].title ?? '',
                          style: const TextStyle(fontSize: 20),
                        ),
                        HtmlWidget(loanAppResponse.details?[index].info ?? ''),
                      ],
                    ),
                  ),
                );
              })),
    );
  }
}
