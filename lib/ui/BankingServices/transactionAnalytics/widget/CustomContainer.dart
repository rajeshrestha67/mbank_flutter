import 'package:flutter/material.dart';
import 'package:mbank_app_flutter/configs/Dimens.dart';
import 'package:mbank_app_flutter/configs/Palette.dart';

class CustomContainer extends StatelessWidget {
  final String title;
  final double amount;
  final double totalAmount;

  const CustomContainer({super.key, required this.title, required this.amount, required this.totalAmount});

  @override
  Widget build(BuildContext context) {
    double linearWidth = MediaQuery.of(context).size.width;
    double linearHeight = 8.0;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: halfPadding),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title),
          const SizedBox(height: 8),
          Row(
            children: [
              const Icon(Icons.arrow_downward_rounded),
              const SizedBox(width: 20),
              Text(
                "NPR. ${amount.toString()}",
                style: const TextStyle(fontWeight: FontWeight.w500),
              ),
            ],
          ),
          const SizedBox(height: 8),
          SizedBox(
            height: linearHeight,
            width: linearWidth,
            child: TweenAnimationBuilder<double>(
              duration: const Duration(milliseconds: 1500),
              curve: Curves.easeInOut,
              tween: Tween<double>(begin: 0, end: amount / totalAmount),
              builder: (context, value, _) => LinearProgressIndicator(
                value: value,
                backgroundColor: Palette.grey,
                valueColor: const AlwaysStoppedAnimation<Color>(Color(0xffa4dc81)),
              ),
            ),
          ),
          const SizedBox(height: 12),
        ],
      ),
    );
  }
}
