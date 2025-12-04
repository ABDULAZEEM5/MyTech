import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mytech/const/constans/appcolors.dart';
import 'package:mytech/controller/onboarding_conterller.dart';
import 'package:mytech/data/statistic/onboardingdata.dart';

class Animated extends StatelessWidget {
  const Animated({super.key});

  @override
  Widget build(BuildContext context) {
    OnboardingConterller controller = Get.put(OnboardingConterller());
    return Container(
      margin: EdgeInsets.only(bottom: 40),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        spacing: 5,
        children: List.generate(
          onboardinglist.length,
          (i) => AnimatedContainer(
            curve: Curves.linearToEaseOut,
            width: controller.currentpage == i ? 18 : 10,
            height: 10,
            decoration: BoxDecoration(
              color: controller.currentpage == i
                  ? Appcolors.primarycolor
                  : Appcolors.scondecolor,
              borderRadius: BorderRadius.circular(5),
            ),
            duration: Duration(milliseconds: 50),
          ),
        ),
      ),
    );
  }
}
