// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:flutter_gen/gen_l10n/app_localizations.dart';
// import 'package:mbank_app_flutter/configs/Dimens.dart';
// import 'package:mbank_app_flutter/configs/Palette.dart';
// import 'package:mbank_app_flutter/network/ErrorHandler.dart';
// import 'package:mbank_app_flutter/network/apiResponse/customerDetailResponse/AccountDetail.dart';
// import 'package:mbank_app_flutter/network/base/GlobalApiResponseState.dart';
// import 'package:mbank_app_flutter/support/decoration/TextStyleManager.dart';
// import 'package:mbank_app_flutter/support/exceptions/AppException.dart';
// import 'package:mbank_app_flutter/support/utils/ToastUtils.dart';
// import 'package:mbank_app_flutter/support/utils/dialogs/LoadingDialog.dart';
// import 'package:mbank_app_flutter/support/utils/extensions/BuildContextExtensions.dart';
// import 'package:mbank_app_flutter/ui/BankingServices/loan/bloc/LoanRepository.dart';
// import 'package:mbank_app_flutter/ui/BankingServices/loan/bloc/loan_bloc.dart';
// import 'package:mbank_app_flutter/ui/BankingServices/loan/bloc/loan_event.dart';
// import 'package:mbank_app_flutter/ui/BankingServices/loan/bloc/loan_state.dart';
// import 'package:mbank_app_flutter/ui/BankingServices/loan/loanStatement/LoanStatementItemRow.dart';
// import 'package:mbank_app_flutter/ui/BankingServices/loan/model/loanSchedule/LoanScheduleDetails.dart';
// import 'package:mbank_app_flutter/ui/BankingServices/loan/model/loanSchedule/ScheduleLoanDetails.dart';
// import 'package:mbank_app_flutter/ui/BankingServices/loan/model/loanStatement/LoanStatementDetails.dart';
// import 'package:mbank_app_flutter/ui/BankingServices/loan/model/loanStatement/LoanStatementResponse.dart';
// import 'package:mbank_app_flutter/ui/widgets/reusableWidget/NoDataFoundView.dart';
//
// import '../model/loanSchedule/ScheduleLoanDetailResponse.dart';
//
// class LoanScheduleDetail extends StatelessWidget {
//   final AccountDetail selectedAccount;
//
//   const LoanScheduleDetail({
//     super.key,
//     required this.selectedAccount,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     return MultiRepositoryProvider(
//       providers: [
//         RepositoryProvider<LoanRepository>(create: (context) => LoanRepository()),
//       ],
//       child: MultiBlocProvider(
//         providers: [
//           BlocProvider<LoanBloc>(
//             create: (context) => LoanBloc(loanRepository: context.read<LoanRepository>())
//               ..add(
//                 FetchScheduleLoanDetailEvent(accountNumber: selectedAccount.accountNumber ?? ""),
//               ),
//           ),
//         ],
//         child: ScheduleView(
//           selectedAccountNumber: selectedAccount.accountNumber ?? "",
//         ),
//       ),
//     );
//   }
// }
//
// class ScheduleView extends StatefulWidget {
//   final String selectedAccountNumber;
//
//   const ScheduleView({
//     super.key,
//     required this.selectedAccountNumber,
//   });
//
//   @override
//   State<ScheduleView> createState() => _ScheduleViewState();
// }
//
// class _ScheduleViewState extends State<ScheduleView> {
//   LoanStatementResponse? loanStatementResponse;
//   late AppLocalizations localizations;
//
//   ScheduleLoanDetails? scheduleLoanDetails;
//   List<LoanScheduleDetails> loanScheduleDetailsList = [];
//
//   @override
//   Widget build(BuildContext context) {
//     localizations = AppLocalizations.of(context)!;
//     return loanScheduleListView();
//   }
//
//   Widget loanScheduleListView() {
//
//   }
//
//
// }
