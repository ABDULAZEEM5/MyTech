import 'package:flutter/material.dart';
import 'package:get/get_state_manager/src/simple/get_view.dart';
import 'package:mytech/controller/onboarding_conterller.dart';
import 'package:mytech/data/statistic/onboardingdata.dart';

class Pageviweonboarding extends GetView<OnboardingConterller> {
  const Pageviweonboarding({super.key});

  @override
  Widget build(BuildContext context) {
    return  Flexible(
              child: PageView.builder(
                scrollDirection: Axis.horizontal,
                onPageChanged: (v) {
                  controller.onchange(v);
                },
                controller: controller.pagecontroller,
                itemCount: onboardinglist.length,
                itemBuilder: (context, i) => Column(
                  children: [
                    SizedBox(height: 70),
                    Text(
                      onboardinglist[i].title,
                      style: TextStyle(
                        fontSize: 20,
                        fontFamily: "cairo",
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 30),
                    SizedBox(
                      height: 330,
                      child: Image.asset(onboardinglist[i].image),
                    ),
                    SizedBox(height: 20),
                    Text(
                      onboardinglist[i].body,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 15,
                        fontFamily: "cairo",
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ),
            );
  }
}