// import 'dart:nativewrappers/_internal/vm/lib/async_patch.dart';
import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mbank_app_flutter/configs/Dimens.dart';
import 'package:mbank_app_flutter/configs/Palette.dart';
import 'package:mbank_app_flutter/network/ErrorHandler.dart';
import 'package:mbank_app_flutter/network/apiResponse/DefaultResponse/DefaultResponse.dart';
import 'package:mbank_app_flutter/network/apiResponse/customerDetailResponse/AccountDetail.dart';
import 'package:mbank_app_flutter/network/base/GlobalApiResponseState.dart';
import 'package:mbank_app_flutter/support/NavigationService.dart';
import 'package:mbank_app_flutter/support/decoration/TextStyleManager.dart';
import 'package:mbank_app_flutter/support/exceptions/AppException.dart';
import 'package:mbank_app_flutter/support/utils/ToastUtils.dart';
import 'package:mbank_app_flutter/support/utils/dialogs/LoadingDialog.dart';
import 'package:mbank_app_flutter/support/utils/extensions/BuildContextExtensions.dart';
import 'package:mbank_app_flutter/support/utils/extensions/Extensions.dart';
import 'package:mbank_app_flutter/support/utils/extensions/widget_extensions/ScaffoldWrapper.dart';
import 'package:mbank_app_flutter/ui/confirmDialog/ConfirmView.dart';
import 'package:mbank_app_flutter/ui/custom/CustomEditTextField/AppTextField.dart';
import 'package:mbank_app_flutter/ui/custom/appToolbar/CurvedToolbar.dart';
import 'package:mbank_app_flutter/ui/custom/customButton/AppButton.dart';
import 'package:mbank_app_flutter/ui/custom/spinner/AppSpinner.dart';
import 'package:mbank_app_flutter/ui/paymentAuthentication/PaymentAuthenticationView.dart';
import 'package:mbank_app_flutter/ui/services/BusSewa/BusSewaPayementView/BusSewaShowBoardingPointView.dart';
import 'package:mbank_app_flutter/ui/services/BusSewa/Model/BusSewaRequestPojo.dart';
import 'package:mbank_app_flutter/ui/services/BusSewa/Model/BusSewaSeatBooking/BusSewaSeatBookingDetails.dart';
import 'package:mbank_app_flutter/ui/services/BusSewa/bloc/BusSewaBloc.dart';
import 'package:mbank_app_flutter/ui/services/BusSewa/bloc/BusSewaEvent.dart';
import 'package:mbank_app_flutter/ui/services/BusSewa/bloc/BusSewaState.dart';
import 'package:mbank_app_flutter/ui/services/BusSewa/bloc/Repository/BusSewaRespository.dart';
import 'package:mbank_app_flutter/ui/transactionSuccessView/TransactionSuccessView.dart';
import 'package:mbank_app_flutter/ui/widgets/accounts/AccountSpinnerView.dart';

class BusSewaPaymentView extends StatefulWidget {
  final BusSewaSeatBookingDetails bookingSeatDetails;
  final BusSewaRequestPojo? busSewaRequestpjo;
  const BusSewaPaymentView({super.key, required this.bookingSeatDetails, this.busSewaRequestpjo});

  @override
  State<BusSewaPaymentView> createState() => _BusSewaPaymentViewState();
}

class _BusSewaPaymentViewState extends State<BusSewaPaymentView> {
  @override
  Widget build(BuildContext context) {
    return ScaffoldWrapper(
        body: SafeArea(
          child: MultiRepositoryProvider(
            providers: [RepositoryProvider<BusSewaRepository>(create: (context) => BusSewaRepository())],
            child: MultiBlocProvider(
              providers: [
                BlocProvider<BusSewaBloc>(
                  create: (context) => BusSewaBloc(
                    busSewaRepository: context.read<BusSewaRepository>(),
                  ),
                )
              ],
              child: BusSewaPaymentViews(bookingSeatDetails: widget.bookingSeatDetails, busSewaRequestpjo: widget.busSewaRequestpjo,),
            ),
          ),
        ));
  }
}
class BusSewaPaymentViews extends StatefulWidget {
  final BusSewaSeatBookingDetails bookingSeatDetails;
  final BusSewaRequestPojo? busSewaRequestpjo;
  const BusSewaPaymentViews({super.key, required this.bookingSeatDetails, this.busSewaRequestpjo});

  @override
  State<BusSewaPaymentViews> createState() => _BusSewaPaymentViewsState();
}

class _BusSewaPaymentViewsState extends State<BusSewaPaymentViews> {
  TextEditingController fullNameController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController mobileNumberController = TextEditingController();
  TextEditingController remarksController = TextEditingController();

  bool fullNameError = false;
  final fullNameKey = GlobalKey<FormFieldState>();

  bool emailError = false;
  final emailKey = GlobalKey<FormFieldState>();

  bool mobileNumberError = false;
  final mobileNumberKey = GlobalKey<FormFieldState>();

  bool remarksError = false;
  final remarksKey = GlobalKey<FormFieldState>();

  final formKey = GlobalKey<FormState>();

  late AppLocalizations localizations;

  late AccountDetail selectedAccount;
  bool selectedAccountError = false;

  String? selectedBoardingPoint;

  late int remainingSeconds;
  Timer? timer;

  @override
  void initState() {
    super.initState();
    remainingSeconds = int.tryParse(widget.bookingSeatDetails.timeout ?? "0") ?? 0;
    startTimer();
  }
  void dispose() {
    timer?.cancel();
    super.dispose();
  }
  void startTimer() {
    timer = Timer.periodic(const Duration(seconds: 1), (Timer t) {
      if (remainingSeconds <= 0) {
        t.cancel();
        setState(() {
          remainingSeconds = 0;
        });
        Navigator.pop(context);
      } else {
        setState(() {
          remainingSeconds--;
        });
      }
    });
  }
  String formatTime(int seconds) {
    final minutes = seconds ~/ 60;
    final secs = seconds % 60;
    return '${minutes.toString().padLeft(2, '0')}:${secs.toString().padLeft(2, '0')}';
  }
  Widget build(BuildContext context) {
    localizations = AppLocalizations.of(context)!;
    return BlocListener<BusSewaBloc, GlobalApiResponseState>(
      listener: (context, state) {
        switch (state.status) {
          case GlobalApiStatus.loading:
            LoadingDialog.show(context, key: UniqueKey());
            break;
          case GlobalApiStatus.completed:
            LoadingDialog.hide(context);
            if (state is BusSewapaymentApiSuccessState<DefaultResponse>) {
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
        CurvedToolBar(titleName: "BusSewa Payment"),
        Padding(
          padding: const EdgeInsets.only(top: curvedToolbarBottomMargin),
          child: Card(
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(cardRadius)),
            child: Padding(
              padding: const EdgeInsets.all(extraSmallPadding),
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    const SizedBox(height: halfMargin),
                    AccountSpinnerView(onAccountSelected: (AccountDetail accountDetails) {
                      selectedAccount = accountDetails;
                      selectedAccountError = false;
                    }),
                    const SizedBox(height: halfMargin),
                    InfoView(),
                    const SizedBox(height: halfMargin),
                    ContactPersonDetail()
                  ],
                ),
              ),
            ),
          ),
        )
      ],
    );
  }

  Widget InfoView(){
    return Container(
      width: double.infinity,
      child: Card(
        color: Palette.white,
        // width: double.infinity,
        child: Padding(
          padding: EdgeInsets.all(halfPadding),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(widget.busSewaRequestpjo?.busSewaTripDetails?.operator ?? "",
                maxLines: 2,
                style: regularTextStyle(Palette.black,false),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    decoration: BoxDecoration(
                      color: Colors.grey.shade100,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    padding: EdgeInsets.all(extraSmallPadding), // Optional padding
                    child: Text(
                      widget.busSewaRequestpjo?.busSewaTripDetails?.busType ?? "",
                      style: extraSmallTextStyle(Palette.black),
                    ),
                  ),
                  Text(formatTime(remainingSeconds),
                    maxLines: 1,
                    style: regularTextStyle(Palette.red,false),
                  ),
                ],
              ),
              SizedBox(height: halfMargin,),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    children: [
                      Text("Seat(s) Occupied",
                        style: regularTextStyle(Palette.black,false),
                        textAlign: TextAlign.center,
                      ),
                      Text(widget.busSewaRequestpjo?.selectedSeatsList?.length.toString() ?? "0",
                        style: smallTextStyle(Palette.black),
                      ),
                    ],
                  ),
                  Column(
                    children: [
                      Text("Seat(s) Number",
                        style: regularTextStyle(Palette.black,false),
                        textAlign: TextAlign.center,
                      ),
                      Text(widget.busSewaRequestpjo?.selectedSeatsList?.join(",") ?? "",
                        style: smallTextStyle(Palette.black,),
                      ),
                    ],
                  )
                ],
              ),
              SizedBox(height: halfMargin,),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                // crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Column(
                    children: [
                      Text("Route",
                        style: regularTextStyle(Palette.black,false),
                        textAlign: TextAlign.center,
                      ),
                      Text("${widget.busSewaRequestpjo?.fromLocation} to ${widget.busSewaRequestpjo?.toLocation}",
                        style: smallTextStyle(Palette.black,),
                      ),
                    ],
                  ),
                  Column(
                    children: [
                      Text("Date",
                        style: regularTextStyle(Palette.black,false),
                        textAlign: TextAlign.center,
                      ),
                      Text("${widget.busSewaRequestpjo?.date}",
                        style: smallTextStyle(Palette.black,),
                      ),
                    ],
                  )
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
  Widget ContactPersonDetail() {
    return Container(
      width: double.infinity,
      child: Card(
        color: Palette.white,
        child: Padding(
          padding: EdgeInsets.all(halfPadding),
          child: Form(
            key: formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("Contact Person Details",
                  style: semiMediumTextStyle(Palette.black,false),
                ),
                SizedBox(height: halfMargin,),
                Text("Ticket will be sent to below input details",
                  style: regularTextStyle(Palette.black,false),
                ),
                SizedBox(height: halfMargin,),
                GestureDetector(
                  onTap: showBoardingSelectorView,
                  child:
                  AppSpinner(title: (selectedBoardingPoint?.isNotEmpty ?? false)
                      ? selectedBoardingPoint ?? ""
                      : context.localizations.selectBoardingPoint,),
                ),
                SizedBox(height: halfMargin,),
                fullNameField(),
                SizedBox(height: halfMargin,),
                emailField(),
                SizedBox(height: halfMargin,),
                mobileNumberField(),
                SizedBox(height: halfMargin,),
                remarksField(),
                SizedBox(height: halfMargin,),
                proceedBtn()
              ],
            ),
          ),
        ),
      ),
    );
  }

  void showBoardingSelectorView() {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(5)),
      ),
      builder: (context) {
        return BusSewaShowBoardingView(
          onSelectBoardingPoint: (selectedPointName) {
            setState(() {
              selectedBoardingPoint = selectedPointName;
            });
          }, bookingSeatDetails: widget.bookingSeatDetails,
        );
      },
    );
  }
  Widget fullNameField() {
    return AppTextField(
      label:context.localizations.fullName,
      keyboardType: TextInputType.text,
      controller: fullNameController,
      maxLines: 1,
      hasError: fullNameError,
      formFieldKey: fullNameKey,
      onChanged: (value) {},
      validator: (value) {
        if (value == null || value.isEmpty) {
          return context.localizations.fullName;
        }
        return null;
      },
    );
  }
  Widget emailField() {
    return AppTextField(
      label:context.localizations.email,
      keyboardType: TextInputType.text,
      controller: emailController,
      maxLines: 1,
      hasError: emailError,
      formFieldKey: emailKey,
      onChanged: (value) {},
      validator: (value) {
        if (value == null || value.isEmpty) {
          return context.localizations.email;
        }
        if (!value.isEmailValid) {
          return context.localizations.validEmail;
        }
        return null;
      },
    );
  }
  Widget mobileNumberField() {
    return AppTextField(
      label:context.localizations.mobileNumber,
      keyboardType: TextInputType.number,
      controller: mobileNumberController,
      maxLines: 1,
      hasError: mobileNumberError,
      formFieldKey: mobileNumberKey,
      onChanged: (value) {},
      validator: (value) {
        if (value == null || value.isEmpty) {
          return context.localizations.mobileNumberIsRequired;
        }
        return null;
      },
      inputFormatters: [
        LengthLimitingTextInputFormatter(10), // Limit input to 10 digits
        FilteringTextInputFormatter.digitsOnly, // Allow only digits
      ],
    );
  }
  Widget remarksField() {
    return AppTextField(
      label:context.localizations.remarks,
      keyboardType: TextInputType.text,
      controller: remarksController,
      maxLines: 2,
      hasError: remarksError,
      formFieldKey: remarksKey,
      onChanged: (value) {},
      validator: (value) {
        if (value == null || value.isEmpty) {
          return context.localizations.remarks;
        }
        return null;
      },
    );
  }
  bool validateData() {
    if (selectedBoardingPoint == null || selectedBoardingPoint!.isEmpty) {
      Toastutils.showToast(localizations.selectBoardingPoint);
      return false;
    }
    if (!formKey.currentState!.validate()) {
      return false;
    }
    return true;
  }
  Widget proceedBtn() {
    return AppButton(
      text:  context.localizations.proceed,
      onPressed: ()  {
        if (validateData()) {
          widget.busSewaRequestpjo?.ticketId = widget.bookingSeatDetails.ticketSrlNo ?? "";
          widget.busSewaRequestpjo?.bookingHashValue = widget.bookingSeatDetails.bookingHashValue ?? "";
          widget.busSewaRequestpjo?.boardingPoint = selectedBoardingPoint ?? "";
          widget.busSewaRequestpjo?.contactName = fullNameController.text;
          widget.busSewaRequestpjo?.contactEmail = emailController.text;
          widget.busSewaRequestpjo?.contactNumber = mobileNumberController.text;
          widget.busSewaRequestpjo?.remarks = remarksController.text;
          showConfirmView();
        }
      },
    );
  }
  void showConfirmView() {
    Map<String, String> data = {
      "Service Name": widget.busSewaRequestpjo?.services.service ?? "",
      "Account Number": selectedAccount.mainCode ?? "",
      "Full Name": fullNameController.text,
      "Contact": mobileNumberController.text ?? "",
      "Email": emailController.text ?? "",
      "Bus": widget.busSewaRequestpjo?.busSewaTripDetails?.operator ?? "",
      "Route": "${widget.busSewaRequestpjo?.fromLocation} - ${widget.busSewaRequestpjo?.toLocation}",
      'Boarding Point':  widget.busSewaRequestpjo?.boardingPoint ?? "",
      "Selected Seats":  widget.busSewaRequestpjo?.selectedSeatsList?.join(",") ?? "",
      "Ticket Id": widget.busSewaRequestpjo?.ticketId ?? "",
      "Total Amount": "${context.localizations.currency} ${widget.busSewaRequestpjo?.totalTicketPrice()}",
      "Remarks": remarksController.text.toString()
    };
    final String message = context.localizations.doYouWantToContinue;
    navigateToPage(
        context,
        ConfirmView(
          key: const ObjectKey("Confirm data"),
          title: "Confirmation",
          message: message,
          data: data,
          confirmed: proceedToAuthorization,
        ));
  }
  void proceedToAuthorization(bool confirmed) {
    if (confirmed) {
      Navigator.push(
        context,
        MaterialPageRoute(
            builder: (context) =>
                PaymentAuthenticationView(mPinResult: mPinAuthenticated)),
      );
    }
  }
  void mPinAuthenticated(String mPin) {
    if (mPin.isNotEmpty) {
      if (widget.busSewaRequestpjo != null) {
        context.read<BusSewaBloc>().add(BusSewaPaymentRequest(
          busSewaRequestPojo: widget.busSewaRequestpjo!,
          mPin: mPin,
          accountNumber: selectedAccount.accountNumber ?? "",
        ));
      }
    }
  }
  void successfullView(DefaultResponse responseData){
    String message = responseData.message ?? "";
    String transId = responseData.details_TransactionIdentifier ?? "";
    Map<String, String> data = {
      'Transaction Id': transId,
      "Service Name": widget.busSewaRequestpjo?.services.service ?? "",
      "Account Number": selectedAccount.mainCode ?? "",
      "Full Name": fullNameController.text,
      "Contact": mobileNumberController.text ?? "",
      "Bus": widget.busSewaRequestpjo?.busSewaTripDetails?.operator ?? "",
      "Route": "${widget.busSewaRequestpjo?.fromLocation} - ${widget.busSewaRequestpjo?.toLocation}",
      "Total Amount": "${context.localizations.currency} ${widget.busSewaRequestpjo?.totalTicketPrice()}",
      "Remarks": remarksController.text.toString()
    };
    navigateToPage(context, TransactionSuccessView(
      data: data,
      transactionId: transId,
      message: message,
    ));
  }
}

