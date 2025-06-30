import 'package:flutter/material.dart';
import 'package:mbank_app_flutter/configs/Palette.dart';
import 'package:mbank_app_flutter/support/utils/extensions/Extensions.dart';
import 'package:mbank_app_flutter/support/utils/managers/ImageManager.dart';
import 'package:mbank_app_flutter/ui/BankingServices/bankTransfer/ExpressBankTransfer/model/ExpressBankTrasnsferBankListDetails.dart';

class ExpressBankTransferBankListItemView extends StatelessWidget {
  final ExpressBankTrasnsferBankListDetails banksListDetails;

  const ExpressBankTransferBankListItemView({super.key, required this.banksListDetails});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Row(
        children: [
          (banksListDetails.logoUrl == null || banksListDetails.logoUrl == "")
              ? CircleAvatar(
            radius: 20, // Avatar size
            backgroundColor: Palette.primaryColor, // Background color
            child: Text(
              (banksListDetails.institutionName ?? "").getLetterInitials(), // Using the extension
              style: const TextStyle(
                color: Colors.white,
                fontSize: 13,
                fontWeight: FontWeight.bold,
              ),
            ),
          ) : ImageManager().loadUserImage(banksListDetails.logoUrl ?? "",24) ,
          const SizedBox(width: 8),
          Flexible(
            child: Text(
              banksListDetails.institutionName ?? "",
              style: const TextStyle(color: Colors.black),
            ),
          ),
        ],
      ),
    );
  }
}
