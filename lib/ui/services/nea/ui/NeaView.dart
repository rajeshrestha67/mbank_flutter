import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mbank_app_flutter/configs/Dimens.dart';
import 'package:mbank_app_flutter/configs/Palette.dart';
import 'package:mbank_app_flutter/network/ErrorHandler.dart';
import 'package:mbank_app_flutter/network/apiResponse/CategoryResponse.dart';
import 'package:mbank_app_flutter/network/apiResponse/RecentTransactionApiResponse.dart';
import 'package:mbank_app_flutter/network/base/GlobalApiResponseState.dart';
import 'package:mbank_app_flutter/network/base/NetworkService.dart';
import 'package:mbank_app_flutter/support/exceptions/AppException.dart';
import 'package:mbank_app_flutter/support/utils/ToastUtils.dart';
import 'package:mbank_app_flutter/support/utils/dialogs/LoadingDialog.dart';
import 'package:mbank_app_flutter/ui/custom/CustomEditTextField/AppTextField.dart';
import 'package:mbank_app_flutter/ui/custom/appToolbar/CurvedToolbar.dart';
import 'package:mbank_app_flutter/l10n/app_localizations.dart';
import 'package:mbank_app_flutter/ui/custom/customButton/AppButton.dart';
import 'package:mbank_app_flutter/ui/custom/spinner/AppSpinner.dart';
import 'package:mbank_app_flutter/ui/paymentAuthentication/PaymentAuthenticationView.dart';
import 'package:mbank_app_flutter/ui/recentTransaction/RecentTransactionPojo.dart';
import 'package:mbank_app_flutter/ui/recentTransaction/RecentTransactionView.dart';
import 'package:mbank_app_flutter/ui/services/GenericSearchListView/GenericSearchListView.dart';
import 'package:mbank_app_flutter/ui/services/GenericSearchListView/bloc/GenericSearchListBloc.dart';
import 'package:mbank_app_flutter/ui/services/GenericSearchListView/bloc/GenericSearchListEvent.dart';
import 'package:mbank_app_flutter/ui/services/GenericSearchListView/bloc/Repository/GenericSearchListRepository.dart';
import 'package:mbank_app_flutter/ui/services/nea/ui/NeaDetailsView.dart';
import 'package:mbank_app_flutter/ui/services/nea/bloc/nea_bloc.dart';
import 'package:mbank_app_flutter/ui/services/nea/bloc/nea_event.dart';
import 'package:mbank_app_flutter/ui/services/nea/bloc/nea_state.dart';
import 'package:mbank_app_flutter/ui/services/nea/bloc/repository/NeaRepository.dart';
import 'package:mbank_app_flutter/ui/services/nea/model/NeaBillDetailResponse.dart';
import 'package:mbank_app_flutter/ui/services/nea/model/NeaCountersResponse.dart';
import 'package:mbank_app_flutter/ui/services/nea/model/pojo/NeaDetailPojo.dart';

class NeaView extends StatefulWidget {
  final CategoryDetails categoryDetails;

  const NeaView({Key? key, required this.categoryDetails}) : super(key: key);

  @override
  State<NeaView> createState() => _NeaViewState();
}

class _NeaViewState extends State<NeaView> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: MultiRepositoryProvider(
            providers: [
              RepositoryProvider<NeaRepository>(create: (context) => NeaRepository()),
            ],
            child: MultiBlocProvider(
              providers: [
                BlocProvider<NeaBloc>(
                  create: (context) => NeaBloc(repository: context.read<NeaRepository>()),
                )
              ],
              child: NeaInputDetailsView(
                categoryDetails: widget.categoryDetails,
              ),
            )),
      ),
    );
  }
}

class NeaInputDetailsView extends StatefulWidget {
  final CategoryDetails categoryDetails;

  const NeaInputDetailsView({Key? key, required this.categoryDetails}) : super(key: key);

  @override
  State<NeaInputDetailsView> createState() => _NeaInputDetailsViewState();
}

class _NeaInputDetailsViewState extends State<NeaInputDetailsView> {
  late Services neaService;
  late AppLocalizations localizations;

  final formKey = GlobalKey<FormState>();
  final scNumberKey = GlobalKey<FormFieldState>();
  final consumerIdKey = GlobalKey<FormFieldState>();

  TextEditingController scNumberController = TextEditingController();
  TextEditingController consumerIdController = TextEditingController();

  NeaCountersDetails? selectedCounterDetails;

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
    return BlocListener<NeaBloc, GlobalApiResponseState>(
      listener: (context, state) {
        switch (state.status) {
          case GlobalApiStatus.loading:
            LoadingDialog.show(context, key: UniqueKey());
            break;

          case GlobalApiStatus.completed:
            LoadingDialog.hide(context);
            if (state is NeaDetailsFetchSuccessState) {
              showNeaDetailView(state.data);
            }
            break;

          case GlobalApiStatus.error:
            LoadingDialog.hide(context);
            ErrorHandler.handleError(state.exception ?? AppException("Something went wrong"));
            break;

          default:
            LoadingDialog.hide(context);
        }
      },
      child: Stack(
        children: [
          CurvedToolBar(titleName: widget.categoryDetails.name ?? ""),
          Padding(
            padding: const EdgeInsets.only(left: halfPadding, right: halfPadding, top: curvedToolbarBottomMargin),
            child: Card(
              child: Padding(
                padding: const EdgeInsets.all(padding),
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      noticeView(),
                      inputView(),
                      const SizedBox(height: padding),
                      RecentTransactionView(
                        recentTransactionPojo: RecentTransactionPojo(serviceOf: "SERVICE", associatedId: neaService.id),
                        recentTransactionItem: recentItem,
                      )
                    ],
                  ),
                ),
              ),
            ),
          )
        ],
      ),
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
    return Form(
      key: formKey,
      child: Column(
        children: [
          const SizedBox(height: padding),
          selectCounterView(),
          const SizedBox(height: padding),
          scNumberView(),
          const SizedBox(height: padding),
          consumerIdView(),
          const SizedBox(height: padding),
          getDetailsBtn(),
        ],
      ),
    );
  }

  void recentItem(RecentTransactionDetails item) {
    setState(() {
      scNumberController.text = item.serviceTo.toString();
      consumerIdController.text = item.requestDetail?.customerId ?? "";
    });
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
                    create: (context) => GenericSearchListBloc<NeaCountersDetails>(
                      repository: GenericSearchListRepository(
                          networkService: NetworkService(), fromJson: (json) => NeaCountersDetails.fromJson(json)), // Provide your repository here
                    )..add(NeaCounterListFetchEvent()), // Trigger the initial fetch event
                    child: GenericSearchListView<NeaCountersDetails>(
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
          child: AppSpinner(title: selectedCounterDetails?.office ?? localizations.selectCounter),
        ),
      ],
    );
  }

  void selectCounterDetailsResult(NeaCountersDetails counterDetails) {
    setState(() {
      this.selectedCounterDetails = counterDetails;
    });
  }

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
            context.read<NeaBloc>().add(
                  NeaFetchDetailsEvent(
                      neaDetailPojo: NeaDetailPojo(
                    scNumberController.text.toString(),
                    selectedCounterDetails?.officeCode ?? "",
                    consumerIdController.text.toString(),
                    neaService.uniqueIdentifier ?? "",
                  )),
                );
          }
        });
  }

  bool validateData() {
    if (!formKey.currentState!.validate()) {
      return false;
    }
    if (selectedCounterDetails == null) {
      Toastutils.showToast("Please select counter");
      return false;
    }
    return true;
  }

  void showNeaDetailView(NeaBillDetailResponse data) {
    if (selectedCounterDetails != null) {
      Navigator.push(
        context,
        MaterialPageRoute(
            builder: (context) => NeaDetailsView(
                  neaBillDetails: data,
                  neaService: neaService,
                  neaCounter: selectedCounterDetails!,
                  customerId: consumerIdController.text.toString(),
                  scNumber: scNumberController.text.toString(),
                )),
      );
    }
  }

  void navigateToAuthenticationView() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => PaymentAuthenticationView(mPinResult: mPinAuthenticated)),
    );
  }

  void mPinAuthenticated(String mPin) {
    if (mPin.isNotEmpty) {
      //hit api
    }
  }

  void navigateToSuccessView() {}
}
