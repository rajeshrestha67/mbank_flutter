import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mbank_app_flutter/configs/Dimens.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:mbank_app_flutter/network/base/ApiResponseState.dart';
import 'package:mbank_app_flutter/support/ConfigConstants/AppConstants.dart';
import 'package:mbank_app_flutter/support/decoration/TextStyleManager.dart';
import 'package:mbank_app_flutter/ui/BankingServices/LoadWallet/LoadWalletInputView/LoadWalletInputView.dart';
import 'package:mbank_app_flutter/ui/BankingServices/LoadWallet/LoadWalletServiceView/Model/LoadWalletResponse.dart';
import 'package:mbank_app_flutter/ui/BankingServices/LoadWallet/LoadWalletServiceView/Model/LoadWalletResponseDetails.dart';
import 'package:mbank_app_flutter/ui/BankingServices/LoadWallet/LoadWalletServiceView/bloc/LoadWalletViewBloc.dart';
import 'package:mbank_app_flutter/ui/BankingServices/LoadWallet/LoadWalletServiceView/bloc/LoadWalletViewEvent.dart';
import 'package:mbank_app_flutter/ui/BankingServices/LoadWallet/LoadWalletServiceView/bloc/Repository/LoadWalletViewRepository'
    '.dart';
import 'package:mbank_app_flutter/ui/custom/appToolbar/CurvedToolbar.dart';

class LoadwalletView extends StatefulWidget {
  const LoadwalletView({super.key});

  @override
  State<LoadwalletView> createState() => _LoadwalletViewState();
}

class _LoadwalletViewState extends State<LoadwalletView> {

  @override
  Widget build(BuildContext context) {
    return MultiRepositoryProvider(
        providers: [
          RepositoryProvider<LoadWalletRespository>(
              create: (context) => LoadWalletRespository()
          ),
        ],
        child: MultiBlocProvider(
          providers: [
            BlocProvider<LoadWalletViewBloc>(
              create: (context) => LoadWalletViewBloc(
                loadWalletRespository: context.read<LoadWalletRespository>(),
              )..add(
                  FetchLoadWalletEvent(),
                ),
            ),
          ],
          child: const LoadwalletViews(),
        ));
  }
}


class LoadwalletViews extends StatefulWidget {
  const LoadwalletViews({super.key});

  @override
  State<LoadwalletViews> createState() => _LoadwalletviewsState();
}

class _LoadwalletviewsState extends State<LoadwalletViews> {
  List<LoadWalletResponseDetails> loadWalletList = [];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Stack(
          children: [
            CurvedToolBar(titleName: AppLocalizations.of(context)!.loadWallet),
            Padding(
              padding: const EdgeInsets.only(
                  top: curvedToolbarBottomMargin,
                  left: padding,
                  right: padding),
              child: BlocListener<LoadWalletViewBloc, ApiResponseState>(
                listener: (context, state) {
                  if (state.status == Status.loading) {
                  } else if (state.status == Status.completed) {
                    final loadWalletResponse = state.data as LoadWalletResponse;
                    setState(() {
                      loadWalletList.addAll(loadWalletResponse.details ?? []);
                    });
                  } else if (state.status == Status.error) {
                  }
                },
                child: Container(
                  height: MediaQuery.of(context).size.height,
                  child: Card(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      elevation: 4,
                      child: loadWallet()
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
  Widget loadWallet() {
    return GridView.builder(
      shrinkWrap: true,
      // physics: const NeverScrollableScrollPhysics(), // Prevents inner scrolling
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3, // Number of columns in the grid
        crossAxisSpacing: 10, // Horizontal space between grid items
        mainAxisSpacing: 10, // Vertical space between grid items
        // childAspectRatio: 3 / 2, // Width/Height ratio
      ),
      itemCount: loadWalletList.length,
      itemBuilder: (BuildContext context, int index) {
        return GestureDetector(
          onTap: () {
            Navigator.of(context).push(MaterialPageRoute(
                builder: (context) => LoadWalletInputView(loadWalletResponseDetails: loadWalletList[index],)));
          },
          child: loadWalletListBuild(loadWalletList[index]),
        );
      },
    );
  }
  Widget loadWalletListBuild(LoadWalletResponseDetails details) {
    final textColor = Theme.of(context).textTheme.bodySmall!.color;

    return Padding(
      padding: const EdgeInsets.all(12.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.network(
            AppConstants.baseUrl + AppConstants.serviceImage + (details.icon ?? ""),
            height: 40,
            width: 40,
            fit: BoxFit.contain,
            errorBuilder: (context, error, stackTrace) => const Icon(Icons.broken_image, size: 60),
          ),
          const SizedBox(height: 10),
          Text(
            details.name ?? "",
            style: regularTextStyle(textColor!, true),
            textAlign: TextAlign.center,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }

}
