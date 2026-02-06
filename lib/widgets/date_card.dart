import 'package:flutter/material.dart';

class DateCard extends StatelessWidget {
  const DateCard({
    super.key,
    required this.dateCardHeight,
    required this.dateCardWidth,
    this.month = "Jan",
    this.day = "01",
  });
  final double dateCardHeight;
  final double dateCardWidth;
  final String month;
  final String day;
  @override
  Widget build(BuildContext context) {
    return Container(
      height: dateCardHeight,
      width: dateCardWidth,

      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10.0),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            day,
            style: TextStyle(
              color: Colors.black,
              fontSize: dateCardHeight * 0.27,
              fontWeight: FontWeight.bold,
            ),
          ),
          Text(
            month,
            style: TextStyle(
              color: Colors.black87,
              fontSize: dateCardHeight * 0.30,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}
