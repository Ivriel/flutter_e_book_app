import 'package:flutter/material.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';

import '../../../themes.dart';

class RecentBook extends StatelessWidget {
  const RecentBook({
    super.key, required this.image, required this.title,required this.percent,required this.textCompleted
  });

  final String image;
  final String title;
  final double percent;
  final String textCompleted;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 160,
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        border: Border.all(color: borderColorRecentBook),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Image.asset(image, width: 90),
          const SizedBox(width: 18),
          Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(title,
                  style: semiBoldText14.copyWith(color: blackColor2)),
              CircularPercentIndicator(
                  radius: 30,
                  reverse: true,
                  lineWidth: 7,
                  animation: true,
                  circularStrokeCap: CircularStrokeCap.round,
                  percent: percent,
                  progressColor: greenColor),
                  Text(textCompleted,style: mediumText12.copyWith(color: greyColorRecentBook),)
            ],
          ),
        ],
      ),
    );
  }
}
