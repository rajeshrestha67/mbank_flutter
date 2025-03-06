import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mbank_app_flutter/configs/Dimens.dart';
import 'package:mbank_app_flutter/network/ErrorHandler.dart';
import 'package:mbank_app_flutter/network/apiResponse/CategoryResponse.dart';
import 'package:mbank_app_flutter/network/base/GlobalApiResponseState.dart';
import 'package:mbank_app_flutter/network/base/NetworkService.dart';
import 'package:mbank_app_flutter/support/utils/dialogs/LoadingDialog.dart';
import 'package:mbank_app_flutter/ui/custom/spinner/AppSpinner.dart';
import 'package:mbank_app_flutter/ui/services/GenericSearchListView/GenericSearchListView.dart';
import 'package:mbank_app_flutter/ui/services/GenericSearchListView/bloc/GenericSearchListBloc.dart';
import 'package:mbank_app_flutter/ui/services/GenericSearchListView/bloc/GenericSearchListEvent.dart';
import 'package:mbank_app_flutter/ui/services/GenericSearchListView/bloc/Repository/GenericSearchListRepository.dart';
import 'package:mbank_app_flutter/ui/services/Khanepani/GetKhanepaniBill/KhanepaniCounter/KhanepaniCounterView.dart';
import 'package:mbank_app_flutter/ui/services/Khanepani/GetKhanepaniBill/Model/KhanepaniBillResponse.dart';
import 'package:mbank_app_flutter/ui/services/Khanepani/GetKhanepaniBill/Model/SelectCounterMode/KhanepaniGetCounterResponseDetails.dart';
import 'package:mbank_app_flutter/ui/services/Khanepani/GetKhanepaniBill/Model/SelectMonthModel/SelectMonthModel.dart';
import 'package:mbank_app_flutter/ui/services/Khanepani/GetKhanepaniBill/bloc/KhanePaniBloc.dart';
import 'package:mbank_app_flutter/ui/services/Khanepani/GetKhanepaniBill/bloc/KhanepaniEvent.dart';
import 'package:mbank_app_flutter/ui/services/Khanepani/GetKhanepaniBill/bloc/KhanepaniState.dart';
import 'package:mbank_app_flutter/ui/services/Khanepani/GetKhanepaniBill/bloc/Repository/KhanepaniRepository.dart';
import 'package:mbank_app_flutter/ui/custom/CustomEditTextField/AppTextField.dart';
import 'package:mbank_app_flutter/ui/custom/appToolbar/CurvedToolbar.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:mbank_app_flutter/ui/custom/customButton/AppButton.dart';

class KhanePaniView extends StatefulWidget {
  final Services services;
  const KhanePaniView({Key? key, required this.services}) : super(key: key);

  @override
  State<KhanePaniView> createState() => _KhanePaniViewState();
}

class _KhanePaniViewState extends State<KhanePaniView> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: MultiRepositoryProvider(
            providers: [
              RepositoryProvider<KhanepaniRepository>(
                  create: (context) => KhanepaniRepository()
              ),
            ],
            child: MultiBlocProvider(
              providers: [
                BlocProvider<KhanepaniBloc>(
                  create: (context) => KhanepaniBloc(
                    khanepaniRepository: context.read<KhanepaniRepository>(),
                  ),
                )
              ],
              child:KhanePaniViews(services: widget.services,),
            )
        ),
      ),
    );
  }
}
class KhanePaniViews extends StatefulWidget {
  final Services services;
  const KhanePaniViews({Key? key, required this.services}) : super(key: key);

  @override
  State<KhanePaniViews> createState() => _KhanePaniViewsState();
}

class _KhanePaniViewsState extends State<KhanePaniViews> {
  late AppLocalizations localizations;

  bool counterError = false;
  bool scNumberError = false;
  bool monthError = false;

  final formKey = GlobalKey<FormState>();
  final counterKey = GlobalKey<FormFieldState>();
  final scNumberKey = GlobalKey<FormFieldState>();
  final monthKey = GlobalKey<FormFieldState>();

  TextEditingController counterController = TextEditingController();
  TextEditingController customerIdController = TextEditingController();
  TextEditingController monthController = TextEditingController();

  late Services services;
  KhanepaniGetCounterResponseDetails? selectedCounterDetails;
  SelectMonthModelPojo? selectedMonthDetails;

  @override
  void initState() {
    super.initState();
    services = widget.services;
  }

  Widget build(BuildContext context) {
    localizations = AppLocalizations.of(context)!;
    return Stack(
        children: [
          CurvedToolBar(titleName: services.service),
          Padding(
            padding: const EdgeInsets.only(
                top: curvedToolbarBottomMargin,
                left: padding,
                right: padding),
            child: BlocListener<KhanepaniBloc, GlobalApiResponseState>(
              listener: (context, state) {
                if (state.status == GlobalApiStatus.loading) {
                  LoadingDialog.hide(context);
                } else if (state.status == GlobalApiStatus.completed) {
                if (state is KhanepaniBillApiSuccessState<KhanepaniBillResponse>) {

                }
              } else if (state.status == GlobalApiStatus.error) {
                  LoadingDialog.hide(context);
                  if (state.exception != null) {
                    ErrorHandler.handleError(state.exception!); // Handle error properly
                  }
                }
              },
              child: Container(
                height: MediaQuery.of(context).size.height,
                child: Card(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    elevation: 4,
                    child: Padding(
                      padding: const EdgeInsets.all(padding),
                        child: inputFormView()
                    )
                ),
              ),
            ),
          ),
        ],
      );
  }

  Widget inputFormView() {
    return SingleChildScrollView(
      child: Form(
        key: formKey,
        child: Column(
          children: [
            const SizedBox(height: margin),
            selectCounterView(),
            const SizedBox(height: margin),
            customerNumberField(),
            const SizedBox(height: margin),
            monthField(),
            const SizedBox(height: margin),
            proceedBtn(),
          ],
        ),
      ),
    );
  }
  Widget proceedBtn() {
    return AppButton(
      text: localizations.proceed,
      onPressed: () async {
        if (validateData()) {
          context.read<KhanepaniBloc>().add(
            KhanepaniViewEventRequest(
                customerCode: "3581",
                counter: '6:attariya-khanepani',
                monthId: '11'
            ),
          );
        }
      },
      // ),
    );
  }
  bool validateData() {
    if (!formKey.currentState!.validate()) {
      return false;
    }
    return true;
  }
  Widget selectCounterViews() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        GestureDetector(
          onTap: () {
            Navigator.push(context, MaterialPageRoute(builder: (context) {
              return KhanepaniCounterListView(
                counterDetailsResult: selectCounterDetailsResult,
              );
            }));
          },
          child: AppSpinner(
              title: selectedCounterDetails?.name ?? localizations.selectCounter),
        ),
        /*Visibility(
            visible: (selectedBankDetails == null),
            child: const Padding(
              padding: EdgeInsets.only(left: 10),
              child: Text(
                "Please select destination bank",
                style: TextStyle(color: Palette.red),
              ),
            ))*/
      ],
    );
  }
  Widget selectCounterView() {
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
  }
  Widget customerNumberField() {
    return AppTextField(
      label:localizations.enterCustomerId,
      keyboardType: TextInputType.text,
      controller: monthController,
      maxLines: 1,
      hasError: monthError,
      formFieldKey: monthKey,
      onChanged: (value) {},
      validator: (value) {
        if (value == null || value.isEmpty) {
          return localizations.enterCustomerId;
        }
        return null;
      },
      // onEditingComplete: (){
      //   print("object");
      // },
    );
  }
  Widget monthField() {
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
                    create: (context) => GenericSearchListBloc<SelectMonthModelPojo>(
                      repository: GenericSearchListRepository(networkService: NetworkService(),
                          fromJson: (json) => SelectMonthModelPojo.fromJson(json)
                      ), // Provide your repository here
                    )..add(GenericSelectMonthListFetchEvent()), // Trigger the initial fetch event
                    child: GenericSearchListView<SelectMonthModelPojo>(
                      onItemSelected: (item) {
                        selectMonthsDetailsResult(item);
                      },
                      listType: localizations.selectMonth,
                    ),
                  );
                },
              ),
            );
          },
          child: AppSpinner(
              title: selectedMonthDetails?.name ?? localizations.selectMonth),
        ),
      ],
    );
  }
  void selectMonthsDetailsResult(SelectMonthModelPojo details) {
    setState(() {
      selectedMonthDetails = details;
    });
  }
}
