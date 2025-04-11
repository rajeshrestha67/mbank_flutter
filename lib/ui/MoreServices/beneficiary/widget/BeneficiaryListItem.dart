import 'package:flutter/material.dart';
import 'package:mbank_app_flutter/configs/Dimens.dart';
import 'package:mbank_app_flutter/configs/Palette.dart';
import 'package:mbank_app_flutter/configs/Strings.dart';
import 'package:mbank_app_flutter/network/apiResponse/BeneficiaryResponseDetails.dart';

/*
class BeneficiaryListItemView extends StatelessWidget {
  final BeneficiaryResponseDetails beneficiaryItem;
  final Function(String, BeneficiaryResponseDetails) beneficiaryEvent;

  const BeneficiaryListItemView(
      {Key? key, required this.beneficiaryItem, required this.beneficiaryEvent})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(halfMargin),
      child: Container(
        decoration: const BoxDecoration(
            borderRadius: BorderRadius.all(Radius.circular(containerRadius)),
            color: Palette.liteGrey),
        child: Padding(
          padding: const EdgeInsets.all(halfMargin),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(halfMargin),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        beneficiaryItem.name ?? "",
                        style: const TextStyle(
                            fontSize: mediumTextSize,
                            fontFamily: Strings.fontFamily,
                            fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 5),
                      Text(
                        beneficiaryItem.accountNumber ?? "",
                        style: const TextStyle(
                            fontSize: regularTextSize,
                            fontFamily: Strings.fontFamily,
                            fontWeight: FontWeight.normal),
                      ),
                      const SizedBox(height: 5),
                      Text(
                        beneficiaryItem.bankBranchName ?? "",
                        style: const TextStyle(
                            fontSize: regularTextSize,
                            fontFamily: Strings.fontFamily,
                            fontWeight: FontWeight.normal),
                      ),
                      const SizedBox(height: 5),
                      Text(
                        beneficiaryItem.bankName ?? "",
                        style: const TextStyle(
                            fontSize: regularTextSize,
                            fontFamily: Strings.fontFamily,
                            fontWeight: FontWeight.normal),
                      ),
                    ],
                  ),
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  const SizedBox(
                    width: 5,
                  ),
                  GestureDetector(
                      onTap: () {
                        //Toastutils.showToast("Edit beneficiary");
                        beneficiaryEvent("edit",beneficiaryItem);
                      },
                      child: const Icon(
                        Icons.edit,
                        size: 25,
                      )),
                  const SizedBox(width: 10),
                  GestureDetector(
                      onTap: () {
                        beneficiaryEvent("delete",beneficiaryItem);
                      },
                      child: const Icon(
                        Icons.delete,
                        size: 25,
                      )),
                  const SizedBox(width: 5),
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}
*/

class BeneficiaryListItemView extends StatefulWidget {
  final BeneficiaryDetails beneficiaryItem;
  final Function(String, BeneficiaryDetails) beneficiaryEvent;

  const BeneficiaryListItemView(
      {Key? key, required this.beneficiaryItem, required this.beneficiaryEvent})
      : super(key: key);

  @override
  State<BeneficiaryListItemView> createState() =>
      _BeneficiaryListItemViewState();
}

class _BeneficiaryListItemViewState extends State<BeneficiaryListItemView> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(halfMargin),
      child: Container(
        decoration: BoxDecoration(
            borderRadius: const BorderRadius.all(Radius.circular(containerRadius)),
            // color: Palette.liteGrey,
            color: Theme.of(context).colorScheme.secondary,
        ),
        child: Padding(
          padding: const EdgeInsets.all(halfMargin),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(halfMargin),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        widget.beneficiaryItem.name ?? "",
                        style: const TextStyle(
                            fontSize: mediumTextSize,
                            fontFamily: Strings.fontFamily,
                            fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 5),
                      Text(
                        widget.beneficiaryItem.accountNumber?.substring(3) ?? "",
                        // widget.beneficiaryItem.accountNumber ?? "".substring(3),
                        style: const TextStyle(
                            fontSize: regularTextSize,
                            fontFamily: Strings.fontFamily,
                            fontWeight: FontWeight.normal),
                      ),
                      const SizedBox(height: 5),
                      Text(
                        widget.beneficiaryItem.bankBranchName ?? "",
                        style: const TextStyle(
                            fontSize: regularTextSize,
                            fontFamily: Strings.fontFamily,
                            fontWeight: FontWeight.normal),
                      ),
                      const SizedBox(height: 5),
                      Text(
                        widget.beneficiaryItem.bankName ?? "",
                        style: const TextStyle(
                            fontSize: regularTextSize,
                            fontFamily: Strings.fontFamily,
                            fontWeight: FontWeight.normal),
                      ),
                    ],
                  ),
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  const SizedBox(
                    width: 5,
                  ),
                  GestureDetector(
                      onTap: () {
                        //Toastutils.showToast("Edit beneficiary");
                        widget.beneficiaryEvent("edit", widget.beneficiaryItem);
                      },
                      child: const Icon(
                        Icons.edit,
                        size: 25,
                      ),
                  ),
                  const SizedBox(width: 10),
                  GestureDetector(
                      onTap: () {
                        widget.beneficiaryEvent(
                            "delete", widget.beneficiaryItem);
                      },
                      child: const Icon(
                        Icons.delete,
                        color: Palette.red,
                        size: 25,
                      )),
                  const SizedBox(width: 5),
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}
