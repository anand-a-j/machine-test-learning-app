import 'package:flutter/material.dart';
import 'package:trogon_learning/core/extension/common.dart';

import '../../../../core/constants/app_constants.dart';
import '../../model/home_response.dart';

class DashboardUserGreeting extends StatelessWidget {
  const DashboardUserGreeting({super.key, required this.homeData});

  final HomeResponse? homeData;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppConsts.pSide),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            homeData?.user.greeting ?? "",
            style: context.bodyMedium?.copyWith(
              fontWeight: FontWeight.w500,
              color: context.onPrimary,
            ),
          ),
          Row(
            spacing: 10,
            children: [
              Container(
                height: 31,
                width: 87,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  color: context.onPrimary,
                ),
                child: Center(
                  child: Text(
                    "Day ${homeData?.user.streakDays.toString() ?? ""} ${homeData?.user.streakIcon}",
                    style: context.bodyMedium?.copyWith(
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ),
              Container(
                height: 31,
                width: 31,

                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  color: context.onPrimary,
                ),
                child: Center(
                  child: Icon(
                    Icons.notifications_outlined,
                    color: context.secondary,
                    weight: 100,
                    grade: -25,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
