import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:mbank_app_flutter/configs/Dimens.dart';

class CustomPieChart extends StatefulWidget {
  final String title;
  final double totalAmount;
  final double percentage;
  final Color backgroundColor;
  final Color chartColor;

  const CustomPieChart({super.key,
    required this.title,
    required this.totalAmount,
    required this.percentage,
    required this.backgroundColor,
    required this.chartColor});

  @override
  _CustomPieChartState createState() => _CustomPieChartState();
}

class _CustomPieChartState extends State<CustomPieChart>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();

    final safePercentage = (widget.percentage.isNaN || widget.percentage < 0)
        ? 0.0
        : widget.percentage;

    _animationController = AnimationController(
      duration: const Duration(seconds: 1),
      vsync: this,
    );

    _animation = Tween<double>(begin: 0, end: safePercentage).animate(_animationController)
      ..addListener(() {
        setState(() {});
      });

    _animationController.forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      // height: 240,
      // width: MediaQuery.of(context).size.width * .45,
      decoration: BoxDecoration(
        color: widget.backgroundColor,
        borderRadius: BorderRadius.circular(12),
        boxShadow: const [
          BoxShadow(spreadRadius: 3, blurRadius: 3, color: Colors.black12),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(halfPadding),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              height: 120,
              child: Stack(
                children: [
                  PieChart(
                    PieChartData(
                      sections: [
                        PieChartSectionData(
                            color: widget.chartColor,
                            value: _animation.value,
                            radius: 10,
                            title: ''
                        ),
                        PieChartSectionData(
                            color: Colors.white,
                            value: 100 - _animation.value,
                            radius: 10,
                            title: ''
                        ),
                      ],
                      sectionsSpace: 0,
                      startDegreeOffset: -90,
                    ),
                  ),
                  Positioned.fill(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text("${widget.percentage.toString()}%",
                            style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 18,
                                color: Colors.white)),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 8,),
            Text(
              widget.title,
              style: const TextStyle(fontSize: 15, color: Colors.white),
            ),
            Text(
              "NPR. ${widget.totalAmount.toString()}",
              style: const TextStyle(fontWeight: FontWeight.bold,
                  fontSize: 15,
                  color: Colors.white),
            ),
          ],
        ),
      ),
    );
  }
}
