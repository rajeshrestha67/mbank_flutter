import 'package:flutter/material.dart';
import 'package:mbank_app_flutter/configs/Dimens.dart';
import 'package:mbank_app_flutter/support/utils/SharedPreferenceManager.dart';
import 'package:mbank_app_flutter/ui/BankingServices/LoadFund/ChooseNLoadOptionView/ChooseNLoadOptionModel.dart';
import 'package:mbank_app_flutter/ui/BankingServices/LoadFund/ChooseNLoadOptionView/widget/nLoadOptionsListItem.dart';
import 'package:mbank_app_flutter/ui/BankingServices/LoadFund/LoadFundView/LoadFundViews/LoadFundView.dart';
import 'package:mbank_app_flutter/ui/custom/appToolbar/CurvedToolbar.dart';
import 'package:mbank_app_flutter/l10n/app_localizations.dart';

class ChooseNLoadOptionView extends StatefulWidget {
  const ChooseNLoadOptionView({super.key});

  @override
  State<ChooseNLoadOptionView> createState() => _ChooseNLoadOptionViewState();
}

class _ChooseNLoadOptionViewState extends State<ChooseNLoadOptionView> {

  List<ChooseNLoadOptionModelPojo> loadFundOptions = [];

  bool isListInitialized = false;

  void initState() {
    super.initState();
    fetchLoadFundOptions();
  }
  void fetchLoadFundOptions() async {
    // Fetch the options asynchronously
    List<ChooseNLoadOptionModelPojo> options = await ChooseNLoadOptionModelPojo.getLoadFund();

    // Update the UI with the fetched data
    setState(() {
      loadFundOptions = options;
    });
  }

  @override
  Widget build(BuildContext context) {
    // if (!isListInitialized) {
    //   initializeNLoadOptionsModelList(context);
    //   isListInitialized = true;
    //
    // }
    return Scaffold(
      body: SafeArea(
        child: Stack(
          children: [
            CurvedToolBar(titleName: AppLocalizations.of(context)!.loadFund),
            Padding(
              padding: const EdgeInsets.only(
                  top: curvedToolbarBottomMargin,
                  left: padding,
                  right: padding),
              child: Container(child: mainView()),
            ),
          ],
        ),
      ),
    );
  }
  Widget mainView() {
    return SingleChildScrollView(
      child: Container(
        child: ListView.builder(
            shrinkWrap: true,
            itemCount: loadFundOptions.length,
            itemBuilder: (BuildContext context, int index) {
              ChooseNLoadOptionModelPojo nLoadDataModel =
              loadFundOptions[index];
              return GestureDetector(
                onTap: () {
                  _nextPageView(nLoadDataModel, context);
                },
                child: nLoadOptionsListItem(choosenLoadOptionsModel: nLoadDataModel),
              );
            }),
      ),
    );
  }
  void _nextPageView(ChooseNLoadOptionModelPojo data, BuildContext context) {
    Widget viewPage;
    switch (data.id) {
      case 0:
        viewPage =  LoadFundView(loadFundOptionDetails: data,);
        break;
      case 1:
        viewPage =  LoadFundView(loadFundOptionDetails: data,);
        break;
      case 2:
        viewPage =  LoadFundView(loadFundOptionDetails: data,);
        break;
      case 3:
        viewPage =  LoadFundView(loadFundOptionDetails: data,);
        break;
      default:
        viewPage =  Container();
    }
    Navigator.push(context, MaterialPageRoute(builder: (context) {
      return viewPage;
    }));
  }
}
