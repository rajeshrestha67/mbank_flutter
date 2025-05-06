import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mbank_app_flutter/configs/Dimens.dart';
import 'package:mbank_app_flutter/configs/Palette.dart';
import 'package:mbank_app_flutter/network/ErrorHandler.dart';
import 'package:mbank_app_flutter/network/apiResponse/CategoryResponse.dart';
import 'package:mbank_app_flutter/network/apiResponse/DefaultResponse/DefaultResponse.dart';
import 'package:mbank_app_flutter/network/apiResponse/customerDetailResponse/AccountDetail.dart';
import 'package:mbank_app_flutter/network/base/GlobalApiResponseState.dart';
import 'package:mbank_app_flutter/support/ConfigConstants/AppConstants.dart';
import 'package:mbank_app_flutter/support/NavigationService.dart';
import 'package:mbank_app_flutter/support/decoration/TextStyleManager.dart';
import 'package:mbank_app_flutter/support/exceptions/AppException.dart';
import 'package:mbank_app_flutter/support/utils/SharedPreferenceManager.dart';
import 'package:mbank_app_flutter/support/utils/dialogs/LoadingDialog.dart';
import 'package:mbank_app_flutter/support/utils/extensions/BuildContextExtensions.dart';
import 'package:mbank_app_flutter/support/utils/extensions/Extensions.dart';
import 'package:mbank_app_flutter/support/utils/extensions/widget_extensions/ScaffoldWrapper.dart';
import 'package:mbank_app_flutter/ui/custom/CustomEditTextField/AppTextField.dart';
import 'package:mbank_app_flutter/ui/custom/appToolbar/CurvedToolbar.dart';
import 'package:mbank_app_flutter/ui/custom/customButton/AppButton.dart';
import 'package:mbank_app_flutter/ui/custom/divider/DottedDivider.dart';
import 'package:mbank_app_flutter/ui/paymentAuthentication/PaymentAuthenticationView.dart';
import 'package:mbank_app_flutter/ui/services/CableCar/Model/CableCarDetails/CableCarResponseDataValues.dart';
import 'package:mbank_app_flutter/ui/services/CableCar/Model/CableCarRequestPojo.dart';
import 'package:mbank_app_flutter/ui/services/CableCar/bloc/CableCarBloc.dart';
import 'package:mbank_app_flutter/ui/services/CableCar/bloc/CableCarEvent.dart';
import 'package:mbank_app_flutter/ui/services/CableCar/bloc/CableCarState.dart';
import 'package:mbank_app_flutter/ui/services/CableCar/bloc/Repository/CableCarRepository.dart';
import 'package:mbank_app_flutter/ui/transactionSuccessView/TransactionSuccessView.dart';
import 'package:mbank_app_flutter/ui/widgets/accounts/AccountSpinnerView.dart';

class CableCarPaymentView extends StatefulWidget {
  final Services services;
  final List<CableCarResponseDataValues> cableTravellersList;
  final String isOneWay;
  final String searchId;
  const CableCarPaymentView({super.key, required this.services, required this.cableTravellersList, required this.isOneWay,
  required this.searchId});

  @override
  State<CableCarPaymentView> createState() => _CableCarPaymentViewState();
}

class _CableCarPaymentViewState extends State<CableCarPaymentView> {
  @override
  Widget build(BuildContext context) {
    return ScaffoldWrapper(
      body: SafeArea(
        child: MultiRepositoryProvider(
            providers: [
              RepositoryProvider<CableCarRepository>(create: (context) => CableCarRepository()),
            ],
            child: MultiBlocProvider(
              providers: [
                BlocProvider<CableCarBloc>(
                    create: (context) => CableCarBloc(
                          cableCarRepository: context.read<CableCarRepository>(),
                        ))
              ],
              child:  CableCarPaymentViews(services: widget.services, cableTravellersList: widget.cableTravellersList,
                isOneWay: widget.isOneWay, searchId: widget.searchId,),
            )
        ),
      ),
    );
  }
}
class CableCarPaymentViews extends StatefulWidget {
  final Services services;
  final List<CableCarResponseDataValues> cableTravellersList;
  final String isOneWay;
  final String searchId;
  const CableCarPaymentViews({super.key, required this.services, required this.cableTravellersList, required this.isOneWay,required
  this.searchId});

  @override
  State<CableCarPaymentViews> createState() => _CableCarPaymentViewsState();
}

class _CableCarPaymentViewsState extends State<CableCarPaymentViews> {
  TextEditingController contactNameController = TextEditingController();
  TextEditingController contactNumberController = TextEditingController();
  TextEditingController emailController = TextEditingController();

  final formKey = GlobalKey<FormState>();

  bool contactNameError = false;
  final contactNameKey = GlobalKey<FormFieldState>();
  bool contactNumberError = false;
  final contactNumberKey = GlobalKey<FormFieldState>();
  bool emailError = false;
  final emailKey = GlobalKey<FormFieldState>();

  late AccountDetail selectedAccount;
  bool selectedAccountError = false;

  double? amount;

  @override
  void initState(){
    super.initState();
    displayDetails();
  }

  void displayDetails() async {
    final userNumber = await SharedPreferenceManager.getUserNumber();
    setState(() {
      contactNumberController.text = userNumber;
      // contactNameController.text = selectedAccount.accountHolderName ?? "";
    });
  }

  Widget build(BuildContext context) {
    return BlocListener<CableCarBloc, GlobalApiResponseState>(
      listener: (context, state) {
        switch (state.status) {
          case GlobalApiStatus.loading:
            LoadingDialog.show(context, key: UniqueKey());
            break;
          case GlobalApiStatus.completed:
            if (state is CableCarPaymentApiSuccessState<DefaultResponse>) {
              LoadingDialog.hide(context);
              final response = state.data;
              if (response != null){
                successfullView(response);
              }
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
      child: formView(),
    );
  }
  Widget formView() {
    return Stack(
      children: [
        CurvedToolBar(titleName: ""),
        Padding(
          padding: const EdgeInsets.only(top: curvedToolbarBottomMargin),
          child: Padding(
            padding: EdgeInsets.all(extraSmallPadding),
            child: Card(
              color: Palette.white,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(cardRadius)),
              child: Padding(
                padding: const EdgeInsets.all(smallPadding),
                child: SingleChildScrollView(
                  child: inputFormView(),
                ),
              ),
            ),
          ),
        )
      ],
    );
  }
  Widget inputFormView() {
    return Form(
      key: formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: halfPadding),
          AccountSpinnerView(onAccountSelected: (AccountDetail accountDetails) {
            selectedAccount = accountDetails;
            selectedAccountError = false;
            WidgetsBinding.instance.addPostFrameCallback((_) {
              setState(() {
                contactNameController.text = accountDetails.accountHolderName ?? "";
              });
            });
          }),
          SizedBox(height: padding,),
          ticketDetails(),
          SizedBox(height: padding,),
          Text("Contact Personal Details",style: regularTextStyle(Palette.textColor, true),),
          SizedBox(height: padding,),
          contactNameField(),
          SizedBox(height: smallPadding,),
          contactNumberField(),
          SizedBox(height: smallPadding,),
          emailField(),
          SizedBox(height: padding,),
          proceedBtn(),
        ],
      ),
    );
  }
  Widget ticketDetails() {
    final passengers = widget.cableTravellersList
        .map((e) => '${e.count} ${e.passengerTypeDesc ?? ''}')
        .join(', ');
    amount = widget.cableTravellersList
        .fold<double>(0, (sum, e) => sum + ((e.price ?? 0) * (e.count?.toDouble() ?? 0)));

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text("Review Ticket Details",style: semiMediumTextStyle(Palette.textColor, true),),
        const SizedBox(height: padding,),
        Row(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CachedNetworkImage(
              height: 50,
              width: 50,
              imageUrl: AppConstants.baseUrl +
                  AppConstants.serviceImage +
                  (widget.services.icon ?? ''),
              placeholder: (context, url) =>
                  Image.asset('assets/icons/ic_image_placeholder.png'),
              errorWidget: (context, url, error) =>
                  Image.asset('assets/icons/ic_image_placeholder.png'),
            ),
            const SizedBox(width: halfPadding,),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(widget.services.service ?? "",style: regularTextStyle(Palette.textColor, true),),
                  const SizedBox(height: extraSmallPadding,),
                  Text(passengers,style: smallTextStyle(Palette.textColor),),
                ],
              ),
            ),
            const SizedBox(width: halfPadding,),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text("Amount",style: regularTextStyle(Palette.textColor,false),),
                  const SizedBox(height: extraSmallPadding,),
                  Text("${context.localizations.npr} $amount",style: regularTextStyle(Palette.textColor,
                      true),),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: smallPadding,),
        Text(widget.isOneWay,style:  regularTextStyle(Palette.textColor, true),),
        const SizedBox(height: padding,),
        DottedDivider(),
      ],
    );
  }
  Widget contactNameField() {
    return AppTextField(
      label:"Contact Name",
      keyboardType: TextInputType.text,
      controller: contactNameController,
      maxLines: 1,
      hasError: contactNameError,
      formFieldKey: contactNameKey,
      onChanged: (value) {},
      validator: (value) {
        if (value == null || value.isEmpty) {
          return "Contact Name";
        }
        return null;
      },
    );
  }
  Widget contactNumberField() {
    return AppTextField(
      label:"Contact Number",
      keyboardType: TextInputType.number,
      controller: contactNumberController,
      maxLines: 1,
      hasError: contactNumberError,
      formFieldKey: contactNumberKey,
      onChanged: (value) {},
      validator: (value) {
        if (value == null || value.isEmpty) {
          return "Enter Contact Number";
        }
        return null;
      },
      inputFormatters: [
        LengthLimitingTextInputFormatter(10), // Limit input to 10 digits
        FilteringTextInputFormatter.digitsOnly, // Allow only digits
      ],
    );
  }
  Widget emailField() {
    return AppTextField(
      label:"Email (Optional)",
      keyboardType: TextInputType.text,
      controller: emailController,
      maxLines: 1,
      hasError: emailError,
      formFieldKey: emailKey,
      onChanged: (value) {},
      validator: (value) {
        if (value == null || value.isNotEmpty) {
          if (!value!.isEmailValid) {
            return context.localizations.validEmail;
          }
        }
        return null;
      },
    );
  }
  bool validateData() {
    if (!formKey.currentState!.validate()) {
      return false;
    }
    return true;
  }
  Widget proceedBtn() {
    return AppButton(
      text: context.localizations.proceed,
      onPressed: () async {
        if (validateData()) {
          navigateToPage(context, PaymentAuthenticationView(mPinResult: mPinAuthenticated));

        }
      },
    );
  }
  void mPinAuthenticated(String mPin) {
    if (mPin.isNotEmpty) {
      List<CableCarDetailTicket> tickets = [];

      for (var selected in widget.cableTravellersList) {
        final ticket = CableCarDetailTicket(
          passengerCount: selected.count.toString(),
          passengerType: selected.passengerType ?? "",
          tripPrice: selected.price ?? 0.0,
          tripType: selected.tripType ?? "",
        );
        tickets.add(ticket);
      }

      final paymentRequest = CableCarRequestPojo(
        customerContact: contactNumberController.text,
        customerEmail: emailController.text,
        customerName: contactNameController.text,
        searchId: widget.searchId,
        totalAmount: (amount ?? 0).toString(),
        tickets:  tickets,
      );

      context.read<CableCarBloc>().add(
          RequestCableCarPayment(accountNumber: selectedAccount.accountNumber ?? "",
              serviceIdentifier: widget.services.uniqueIdentifier ?? "",
              mPin: mPin,
              cableCarRequestPojo:paymentRequest));
    }
  }
  void successfullView(DefaultResponse responseData){
    String message = responseData.message ?? "";
    String transId = responseData.transactionIdentifier ?? "";
    Map<String, String> data = {
      'Transaction Id': transId,
      'Service Name': "${widget.services.service}",
      'Username': contactNameController.text,
      'Amount': "${context.localizations.currency} $amount",
    };
    navigateToPage(context, TransactionSuccessView(
      data: data,
      transactionId: transId,
      message: message,
      isPdfTicket: widget.services.ticketStatus,
      uniqueIdentifier: widget.services.uniqueIdentifier,
      fileName: widget.services.service,
    ));
  }
}
