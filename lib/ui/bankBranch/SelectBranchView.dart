import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get.dart';
import 'package:mbank_app_flutter/configs/Dimens.dart';
import 'package:mbank_app_flutter/configs/Palette.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:mbank_app_flutter/network/apiResponse/BankBranchResponse.dart';
import 'package:mbank_app_flutter/network/apiResponse/BankBranchResponseDetails.dart';
import 'package:mbank_app_flutter/network/base/ApiResponseState.dart';
import 'package:mbank_app_flutter/network/repository/BankBranchRepository.dart';
import 'package:mbank_app_flutter/ui/bankBranch/bloc/BankBranchBloc.dart';
import 'package:mbank_app_flutter/ui/bankBranch/bloc/BankBranchEvent.dart';
import 'package:mbank_app_flutter/ui/custom/appToolbar/DefaultToolBar.dart';

import '../../configs/Strings.dart';
import '../../network/ErrorHandler.dart';


class SelectBranchView extends StatefulWidget {
  final Function(BankBranchResponseDetails) bankBranchDetails;

  const SelectBranchView({Key? key,required this.bankBranchDetails}) : super(key: key);

  @override
  State<SelectBranchView> createState() => _SelectBranchViewState();
}

class _SelectBranchViewState extends State<SelectBranchView> {

  @override
  Widget build(BuildContext context) {
    return RepositoryProvider(
        create: (context)=>BankBranchRepository(),
    child: BlocProvider<BankBranchBloc>(
        create: (context)=>BankBranchBloc(
          bankBranchRepository:
          context.read<BankBranchRepository>(),
        )..add(BankBranchRequest()),
      child: SelectBankBranchPage(onBranchSeleted: widget.bankBranchDetails),
    ),
    );
  }

}

class SelectBankBranchPage extends StatefulWidget {
  final Function(BankBranchResponseDetails) onBranchSeleted;

  const SelectBankBranchPage({Key? key, required this.onBranchSeleted}) : super(key: key);


  @override
  State<SelectBankBranchPage> createState() => _SelectBankBranchPageState();
}

class _SelectBankBranchPageState extends State<SelectBankBranchPage> {
  String selectedBranch='';
  // var selectBeneficiaryBranch = [
  //   'Head Office',
  //   'Dahachok Service Center',
  //   'Shubhatara Service Center',
  //   'Newroad Service Center',
  //   'Dhunibesi Service Center',
  // ];
  List<BankBranchResponseDetails> bankBranchResponseDetails = [];



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child:Column(
          children: [
            const DefaultToolBar(titleName: "Select Branch",),
            const SizedBox(
              height: 10,
            ),
            searchView(context),
            const SizedBox(
              height: 10,
            ),
            BlocBuilder<BankBranchBloc,ApiResponseState>(
              builder: (context, state){
                if (state.status == Status.loading) {
                  return const CircularProgressIndicator();
                } else if (state.status == Status.completed) {
                  return mainView(state.data);
                } else if (state.status == Status.error) {
                  ErrorHandler.handleError(state.exception);
                  return Container();
                } else {
                  return Container();
                }
              },
            ),
          ],
        )
      ),
    );
  }

  Widget searchView(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Container(
        margin: const EdgeInsets.all(10.0),
        height: 50,
        decoration: BoxDecoration(
            borderRadius: const BorderRadius.all(Radius.circular(12)),
            // color: Palette.liteGrey,
            color: Theme.of(context).colorScheme.secondary,
        ),
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children:  [
              Icon(
                Icons.search_outlined,
                color: Palette.primaryColor,
                size: 20,
              ),
              const SizedBox(
                width: 10,
              ),
              Expanded(
                child: TextField(
                  textAlign: TextAlign.start,
                  maxLines: 1,
                  decoration: InputDecoration(
                      border: InputBorder.none,
                      labelStyle:
                      TextStyle(fontSize: 12, color: Palette.primaryColor),
                      contentPadding: EdgeInsets.zero,
                      isDense: true,
                      hintStyle: const TextStyle(
                        fontSize: 12,
                        // color: Colors.grey,
                        fontFamily: "OpenSans",
                        fontWeight: FontWeight.w300,
                      ),
                      hintText: AppLocalizations.of(context)!.search),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
  Widget mainView(BankBranchResponse data){
    bankBranchResponseDetails=data.details!;
    return Expanded(
      child: ListView.builder(
          shrinkWrap: true,
          itemCount: bankBranchResponseDetails.length,
          itemBuilder: (BuildContext context,int index){
            return GestureDetector(
              onTap: (){
                setState(() {
                  selectedBranch=bankBranchResponseDetails[index].name??"";
                  widget.onBranchSeleted(bankBranchResponseDetails[index]);
                  Navigator.of(context).pop();


                });
              },
              child: Card(
                // color: Palette.liteGrey,
                color: Theme.of(context).colorScheme.secondary,
                child: Padding(
                  padding: const EdgeInsets.all(halfMargin),
                  child: Center(
                    child: Text(
                      bankBranchResponseDetails[index].name?? "",
                      style: const TextStyle(fontSize: regularTextSize),
                    ),
                  ),
                ),
              ),
            );
          }
      ),
    );
  }
}

