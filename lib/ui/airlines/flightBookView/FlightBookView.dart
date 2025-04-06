import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mbank_app_flutter/configs/Dimens.dart';
import 'package:mbank_app_flutter/configs/Palette.dart';
import 'package:mbank_app_flutter/network/ErrorHandler.dart';
import 'package:mbank_app_flutter/network/apiResponse/customerDetailResponse/AccountDetail.dart';
import 'package:mbank_app_flutter/network/base/GlobalApiResponseState.dart';
import 'package:mbank_app_flutter/support/decoration/TextStyleManager.dart';
import 'package:mbank_app_flutter/support/exceptions/AppException.dart';
import 'package:mbank_app_flutter/support/utils/dialogs/LoadingDialog.dart';
import 'package:mbank_app_flutter/support/utils/extensions/BuildContextExtensions.dart';
import 'package:mbank_app_flutter/support/utils/extensions/widget_extensions/ScaffoldWrapper.dart';
import 'package:mbank_app_flutter/ui/airlines/bloc/airlines_bloc.dart';
import 'package:mbank_app_flutter/ui/airlines/flightBookView/widget/PassengerItemView.dart';
import 'package:mbank_app_flutter/ui/airlines/repository/AirlinesRepository.dart';
import 'package:mbank_app_flutter/ui/custom/appToolbar/CurvedToolbar.dart';
import 'package:mbank_app_flutter/ui/custom/customButton/AppButton.dart';
import 'package:mbank_app_flutter/ui/widgets/accounts/AccountSpinnerView.dart';

class FlightBookView extends StatefulWidget {
  const FlightBookView({super.key});

  @override
  State<FlightBookView> createState() => _FlightBookViewState();
}

class _FlightBookViewState extends State<FlightBookView> {
  @override
  Widget build(BuildContext context) {
    return ScaffoldWrapper(
      body: SafeArea(
          child: MultiRepositoryProvider(
              providers: [RepositoryProvider<AirlinesRepository>(create: (context) => AirlinesRepository())],
              child: MultiBlocProvider(providers: [
                BlocProvider<AirlinesBloc>(create: (context) => AirlinesBloc(repository: context.read<AirlinesRepository>())),
              ], child: FlightBookPage()))),
    );
  }
}

class FlightBookPage extends StatefulWidget {
  const FlightBookPage({super.key});

  @override
  State<FlightBookPage> createState() => _FlightBookPageState();
}

class _FlightBookPageState extends State<FlightBookPage> {
  late AccountDetail selectedAccount;

  @override
  Widget build(BuildContext context) {
    return MultiBlocListener(
      listeners: [
        BlocListener<AirlinesBloc, GlobalApiResponseState>(
          listener: (context, state) {
            switch (state.status) {
              case GlobalApiStatus.loading:
                LoadingDialog.show(context, key: const ObjectKey(""));
                break;
              case GlobalApiStatus.completed:
                LoadingDialog.hide(context);

                break;

              case GlobalApiStatus.error:
                LoadingDialog.hide(context);
                ErrorHandler.handleError(state.exception ?? AppException("Something went wrong"));
                break;

              default:
                LoadingDialog.hide(context);
            }
          },
        ),
      ],
      child: detailView(),
    );
  }

  Widget detailView() {
    return Stack(
      children: [
        CurvedToolBar(titleName: "Confirmation"),
        Padding(
          padding: const EdgeInsets.only(top: curvedToolbarBottomMargin, left: halfPadding, right: halfPadding),
          child: Card(
            child: Padding(
              padding: const EdgeInsets.all(halfPadding),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  accountView(),
                  Text("Passenger details", style: regularTextStyle(Palette.textColor, true)),
                  passengerDetailListView(),
                  const SizedBox(height: padding),
                  proceedBtn()
                ],
              ),
            ),
          ),
        )
      ],
    );
  }

  Widget proceedBtn() {
    return AppButton(text: context.localizations.proceed, onPressed: () {});
  }

  Widget accountView() {
    return Padding(
      padding: const EdgeInsets.all(10.0),
      child: Container(
        color: Theme.of(context).colorScheme.secondary,
        child: AccountSpinnerView(
          onAccountSelected: (AccountDetail accountDetails) {
            //setState(() {
            selectedAccount = accountDetails;
            //});
          },
        ),
      ),
    );
  }

  Widget passengerDetailListView() {
    return Expanded(
      child: ListView.builder(
        itemCount: 5,
        itemBuilder: (context, index) {
          return InkWell(
            child: PassengerItemView(),
          );
        },
      ),
    );
  }
}
