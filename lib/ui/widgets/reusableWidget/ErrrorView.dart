import 'package:flutter/material.dart';

class ErrorView extends StatelessWidget {
  const ErrorView({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        children: [
          const Image(
            image: AssetImage("assets/images/noDataFound.png"),
            width: 250,
          ),
          Text(
            "no data found",
            style: TextStyle(
              fontWeight: FontWeight.w500,
              fontSize: 28,
              color: Theme.of(context).textTheme.bodyLarge!.color
            ),
          ),
        ],
      ),
    );
  }
}
