import 'package:flutter/material.dart';
import 'package:mbank_app_flutter/configs/Dimens.dart';
import 'package:mbank_app_flutter/configs/Palette.dart';
import 'package:mbank_app_flutter/network/apiResponse/CategoryResponse.dart';
import 'package:mbank_app_flutter/ui/custom/CustomEditTextField/AppTextField.dart';
import 'package:mbank_app_flutter/ui/custom/appToolbar/CurvedToolbar.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:mbank_app_flutter/ui/custom/customButton/AppButton.dart';

class NeaView extends StatefulWidget {
  final CategoryDetails categoryDetails;

  const NeaView({Key? key, required this.categoryDetails}) : super(key: key);

  @override
  State<NeaView> createState() => _NeaViewState();
}

class _NeaViewState extends State<NeaView> {
  late Services neaService;
  late AppLocalizations localizations;

  final formKey = GlobalKey<FormState>();
  final scNumberKey = GlobalKey<FormFieldState>();
  final consumerIdKey = GlobalKey<FormFieldState>();

  TextEditingController scNumberController = TextEditingController();
  TextEditingController consumerIdController = TextEditingController();

  @override
  void initState() {
    super.initState();
    if (widget.categoryDetails.services != null) {
      neaService = widget.categoryDetails.services![0];
    }
  }

  @override
  Widget build(BuildContext context) {
    localizations = AppLocalizations.of(context)!;
    return Scaffold(
      body: SafeArea(
          child: Stack(
        children: [
          CurvedToolBar(titleName: widget.categoryDetails.name ?? ""),
          Padding(
            padding: const EdgeInsets.only(left: halfPadding, right: halfPadding, top: curvedToolbarBottomMargin),
            child: Card(
              child: Padding(
                padding: const EdgeInsets.all(padding),
                child: Column(
                  children: [
                    noticeView(),
                    inputView(),
                  ],
                ),
              ),
            ),
          )
        ],
      )),
    );
  }

  Widget noticeView() {
    return Container(
        decoration: decorationForNotice(),
        child: Padding(
          padding: const EdgeInsets.all(halfPadding),
          child: Text("Notice:\n${neaService.instructions ?? ""}"),
        ));
  }

  BoxDecoration decorationForNotice() {
    return BoxDecoration(
      color: Palette.backgroundColorForEvents(),
      borderRadius: const BorderRadius.all(Radius.circular(6)),
      border: Border.all(
        color: Palette.green,
        width: 1.0,
      ),
    );
  }

  Widget inputView() {
    return Column(
      children: [
        const SizedBox(height: padding),
        scNumberView(),
        const SizedBox(height: padding),
        consumerIdView(),
        const SizedBox(height: padding),
        getDetailsBtn()
      ],
    );
  }

  /* Widget selectCounterView() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        GestureDetector(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) {
                  return BlocProvider(
                    create: (context) => GenericSearchListBloc<KhanepaniGetCounterResponseDetails>(
                      repository: GenericSearchListRepository(networkService: NetworkService(),
                          fromJson: (json) => KhanepaniGetCounterResponseDetails.fromJson(json)
                      ), // Provide your repository here
                    )..add(GenericSelectCounterListFetchEvent()), // Trigger the initial fetch event
                    child: GenericSearchListView<KhanepaniGetCounterResponseDetails>(
                      onItemSelected: (item) {
                        selectCounterDetailsResult(item);
                      },
                      listType: localizations.selectCounter,
                    ),
                  );
                },
              ),
            );
          },
          child: AppSpinner(
              title: selectedCounterDetails?.name ?? localizations.selectCounter),
        ),
      ],
    );
  }
  void selectCounterDetailsResult(KhanepaniGetCounterResponseDetails counterDetails) {
    setState(() {
      this.selectedCounterDetails = counterDetails;
    });
  }*/

  Widget scNumberView() {
    return AppTextField(
      label: localizations.scNumber,
      keyboardType: TextInputType.text,
      controller: scNumberController,
      maxLines: 1,
      formFieldKey: scNumberKey,
      onChanged: (value) {},
      validator: (value) {
        if (value == null || value.isEmpty) {
          return localizations.scNumberIsRequired;
        }
        return null;
      },
    );
  }

  Widget consumerIdView() {
    return AppTextField(
      label: localizations.consumerID,
      keyboardType: TextInputType.text,
      controller: consumerIdController,
      maxLines: 1,
      formFieldKey: consumerIdKey,
      onChanged: (value) {},
      validator: (value) {
        if (value == null || value.isEmpty) {
          return localizations.consumerIdIsRequired;
        }
        return null;
      },
    );
  }

  Widget getDetailsBtn() {
    return AppButton(
        text: localizations.proceed,
        onPressed: () {
          if (validateData()) {
            /*context.read<BankBloc>().add(
              ValidateAndFetchIpsChargeEvent(
                chargePojo: chargePojo,
                accountValidationPojo: accountPojo,
              ),
            );*/
          }
        });
  }

  bool validateData() {
    if (!formKey.currentState!.validate()) {
      return false;
    }
    /*if (selectedCounter == null) {
      Toastutils.showToast("Please select counter");
      return false;
    }*/
    return true;
  }
}
