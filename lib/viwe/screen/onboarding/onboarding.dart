import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mytech/const/constans/appcolors.dart';
import 'package:mytech/controller/onboarding_conterller.dart';
import 'package:mytech/viwe/weight/onboarding/animate.dart';
import 'package:mytech/viwe/weight/onboarding/pageviweonboarding.dart';

class Onboarding extends StatelessWidget {
  const Onboarding({super.key});

  @override
  Widget build(BuildContext context) {
    OnboardingConterller controller1 = Get.put(OnboardingConterller());
    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
      },
      child: Scaffold(
        bottomNavigationBar: GestureDetector(
          onTap: () {
            controller1.nextpage();
          },
          child: Container(
            height: 50,
            width: 300,
            margin: EdgeInsets.symmetric(horizontal: 50, vertical: 40),
            decoration: BoxDecoration(
              color: Appcolors.primarycolor,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  "Next",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                  textAlign: TextAlign.center,
                ),
                SizedBox(width: 5),
                Icon(Icons.arrow_forward, color: Appcolors.white),
              ],
            ),
          ),
        ),
        body: GetBuilder<OnboardingConterller>(
          builder: (controller) =>
              Column(children: [Pageviweonboarding(), Animated()]),
        ),
      ),
    );
  }
}
