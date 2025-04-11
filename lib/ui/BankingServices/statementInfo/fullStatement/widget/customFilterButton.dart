import 'package:flutter/material.dart';
import 'package:mbank_app_flutter/configs/Dimens.dart';

class CustomFilterButton extends StatelessWidget {
  final String title;
  final bool isSelected; // Add this parameter
  final VoidCallback onTap;

  const CustomFilterButton({
    Key? key,
    required this.title,
    required this.onTap,
    this.isSelected = false, // Default value is false
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: halfPadding, horizontal: padding),
        decoration: BoxDecoration(
          color: isSelected
              ? Theme.of(context).primaryColor // Highlight color
              : Theme.of(context).colorScheme.onPrimaryContainer,
          borderRadius: BorderRadius.circular(8.0),
          boxShadow: [
            if (isSelected)
              BoxShadow(
                spreadRadius: 0,
                blurRadius: 4,
                color: Theme.of(context).shadowColor,
              ),
          ],
        ),
        child: Center(
          child: Text(
            title,
            style: TextStyle(
              color: isSelected
                  ? Colors.white // Text color when selected
                  : Colors.black,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }
}
