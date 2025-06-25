import 'package:flutter/material.dart';
import 'package:mbank_app_flutter/configs/Dimens.dart';
import 'package:mbank_app_flutter/network/apiResponse/customerDetailResponse/AccountDetail.dart';
import 'package:mbank_app_flutter/support/decoration/TextStyleManager.dart';
import 'package:mbank_app_flutter/support/utils/extensions/BuildContextExtensions.dart';

import '../../../configs/Palette.dart';

class AccountListItem extends StatelessWidget {
  final AccountDetail accountDetail;

  const AccountListItem({Key? key, required this.accountDetail}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top:halfPadding, left: halfPadding,right: halfPadding),
      child: Container(
        margin: const EdgeInsets.only(top: halfMargin),
        padding: const EdgeInsets.symmetric(horizontal: halfPadding),
        width: double.infinity,
        decoration: BoxDecoration(
          borderRadius: const BorderRadius.all(Radius.circular(12)),
          color: context.surfaceColor,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: double.infinity,
              // color: context.primaryColor.withOpacity(0.2),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(top: 8.0, left: 15, right: 15),
                    child: Text(
                      accountDetail.primary.toString().toLowerCase() == "true" ? "Primary Account" : accountDetail.accountType ?? "",
                      style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Palette.black),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(top: 8.0, left: 15, right: 15),
                    child: Text(
                      AppLocalizations.of(context)!.accountNo + accountDetail.accountNumber.toString(),
                      style: smallTextStyle(Palette.textColor),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(top: 8.0, left: 15, right: 15, bottom: 8.0),
                    child: Text(
                      AppLocalizations.of(context)!.branch + accountDetail.branchCode.toString(),
                      style: smallTextStyle(Palette.textColor),
                    ),
                  ),
                ],
              ),
            ),
            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.only(bottomRight: Radius.circular(12), bottomLeft: Radius.circular(12)),
              ),
              child: Padding(
                padding: const EdgeInsets.only(left: 8.0, right: 8.0, top: 8.0, bottom: 20),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        children: [
                          //account types
                          Padding(
                            padding: const EdgeInsets.only(top: 10.0),
                            child: Row(
                              children: [
                                Center(
                                    child: Image.asset(
                                  'assets/icons/ic_bank_transfer.png',
                                  height: 20,
                                  width: 20,
                                  // color: Palette.primaryColor,
                                  color: Theme.of(context).iconTheme.color,
                                )),
                                const SizedBox(width: 8),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      AppLocalizations.of(context)!.accountType,
                                      style: TextStyle(
                                          // color: Palette.grey,
                                          color: Theme.of(context).textTheme.bodySmall!.color,
                                          fontSize: 12,
                                          fontWeight: FontWeight.normal),
                                    ),
                                    const SizedBox(height: 5),
                                    Text(
                                      accountDetail.accountType.toString(),
                                      style: const TextStyle(
                                        fontSize: 14,
                                        fontWeight: FontWeight.normal,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                          //accrued interest
                          Padding(
                            padding: const EdgeInsets.only(top: 10.0),
                            child: Row(
                              children: [
                                Center(
                                    child: Image.asset(
                                  'assets/icons/ic_accrued_interest.png',
                                  height: 20,
                                  width: 20,
                                  // color: Palette.primaryColor,
                                  color: Theme.of(context).iconTheme.color,
                                )),
                                const SizedBox(
                                  width: 8,
                                ),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      AppLocalizations.of(context)!.accruedInterest,
                                      style: TextStyle(
                                          // color: Palette.grey,
                                          color: Theme.of(context).textTheme.bodySmall!.color,
                                          fontSize: 12,
                                          fontWeight: FontWeight.normal),
                                    ),
                                    const SizedBox(
                                      height: 5,
                                    ),
                                    Text(
                                      AppLocalizations.of(context)!.npr + accountDetail.accruedInterest.toString(),
                                      style: const TextStyle(fontSize: 14, fontWeight: FontWeight.normal),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                          //actual balance
                          Padding(
                            padding: const EdgeInsets.only(top: 10.0),
                            child: Row(
                              children: [
                                Center(
                                    child: Image.asset(
                                  'assets/icons/ic_actual_balance.png',
                                  height: 20,
                                  width: 20,
                                  color: Palette.primaryColor,
                                )),
                                const SizedBox(
                                  width: 8,
                                ),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      AppLocalizations.of(context)!.actualBalance,
                                      style: TextStyle(
                                          // color: Palette.grey,
                                          color: Theme.of(context).textTheme.bodySmall!.color,
                                          fontSize: 12,
                                          fontWeight: FontWeight.normal),
                                    ),
                                    const SizedBox(
                                      height: 5,
                                    ),
                                    Text(
                                      AppLocalizations.of(context)!.npr + accountDetail.actualBalance.toString(),
                                      style: const TextStyle(fontSize: 14, fontWeight: FontWeight.normal),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    Expanded(
                      child: Column(
                        children: [
                          //client code
                          Padding(
                            padding: const EdgeInsets.only(top: 10.0),
                            child: Row(
                              children: [
                                Center(
                                    child: Image.asset(
                                  'assets/icons/ic_client_code.png',
                                  height: 20,
                                  width: 20,
                                  color: Palette.primaryColor,
                                )),
                                const SizedBox(
                                  width: 8,
                                ),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      AppLocalizations.of(context)!.clientCode,
                                      style: TextStyle(
                                          // color: Palette.grey,
                                          color: Theme.of(context).textTheme.bodySmall!.color,
                                          fontSize: 12,
                                          fontWeight: FontWeight.normal),
                                    ),
                                    const SizedBox(
                                      height: 5,
                                    ),
                                    Text(
                                      accountDetail.clientCode.toString(),
                                      style: const TextStyle(fontSize: 14, fontWeight: FontWeight.normal),
                                    ),
                                  ],
                                ),
                                const SizedBox(
                                  width: 5,
                                ),
                                const Icon(
                                  Icons.share,
                                  color: Palette.grey,
                                  size: 20,
                                )
                              ],
                            ),
                          ),
                          //interest rate
                          Padding(
                            padding: const EdgeInsets.only(top: 10.0),
                            child: Row(
                              children: [
                                Center(
                                    child: Image.asset(
                                  'assets/icons/Ic_interest_rate.png',
                                  height: 20,
                                  width: 20,
                                  color: Palette.primaryColor,
                                )),
                                const SizedBox(
                                  width: 8,
                                ),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      AppLocalizations.of(context)!.interestRate,
                                      style: TextStyle(
                                          // color: Palette.grey,
                                          color: Theme.of(context).textTheme.bodySmall!.color,
                                          fontSize: 12,
                                          fontWeight: FontWeight.normal),
                                    ),
                                    const SizedBox(
                                      height: 5,
                                    ),
                                    Text(
                                      accountDetail.interestRate.toString(),
                                      style: const TextStyle(fontSize: 14, fontWeight: FontWeight.normal),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                          //available balance
                          Padding(
                            padding: const EdgeInsets.only(top: 10.0),
                            child: Row(
                              children: [
                                Center(
                                    child: Image.asset(
                                  'assets/icons/ic_available_balance.png',
                                  height: 20,
                                  width: 20,
                                  color: Palette.primaryColor,
                                )),
                                const SizedBox(
                                  width: 8,
                                ),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      AppLocalizations.of(context)!.availableBalance,
                                      style: TextStyle(
                                          // color: Palette.grey,
                                          color: Theme.of(context).textTheme.bodySmall!.color,
                                          fontSize: 12,
                                          fontWeight: FontWeight.normal),
                                    ),
                                    const SizedBox(
                                      height: 5,
                                    ),
                                    Text(
                                      AppLocalizations.of(context)!.npr + accountDetail.availableBalance.toString(),
                                      style: const TextStyle(fontSize: 14, fontWeight: FontWeight.normal),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    )
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
