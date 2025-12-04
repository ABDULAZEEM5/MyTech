import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mytech/const/constans/appcolors.dart';
import 'package:mytech/const/constans/appimages.dart';
import 'package:mytech/const/functions/handeldatarequset.dart';
import 'package:mytech/const/functions/validate.dart';
import 'package:mytech/controller/auth/verfiyemail_conterller.dart';
import 'package:mytech/viwe/weight/auth/costumboutton.dart';
import 'package:mytech/viwe/weight/auth/coustomtitle.dart';
import 'package:mytech/viwe/weight/auth/logintextformfiled.dart';
import 'package:mytech/viwe/weight/auth/logoimag.dart';

class Verfierdemail extends StatelessWidget {
  const Verfierdemail({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(Verfiyconteroller());
    return GestureDetector(
        onTap: () {
        FocusScope.of(context).unfocus();
      },
      child: Scaffold(
        body: Container(
            width: double.infinity,
            height: double.infinity,
            decoration: BoxDecoration(
                gradient: LinearGradient(
                    begin: Alignment.topRight,
                    end: Alignment.bottomLeft,
                    tileMode: TileMode.clamp,
                    colors: [
                  Appcolors.scondecolor,
                  Appcolors.white,
                  Appcolors.scondecolor,
                ])),
            child: GetBuilder<Verfiyconteroller>(
                builder: (controller) => HandleautherRequset(
                      statusRequset: controller.statusRequset,
                      widget: ListView(
                        children: [
                          Form(
                            key: controller.formState,
                            child: Column(
                              children: [
                                Logoimage(image: Appimages.logo),
                                Coustmtitle(
                                  child: Text("Verify email",
                                      style:
                                          Theme.of(context).textTheme.titleLarge),
                                ),
                                Coustemlogintextformfiled(
                                    mycontoller: controller.email,
                                    isnumber: false,
                                    validate: (val) {
                                      return getvalidate(val!, 5, 30, "email");
                                    },
                                    hintText: "enter your email",
                                    icon: Icons.email_outlined,
                                    lable: "email",
                                    onTap: () {}),
                                const SizedBox(height: 40),
                                CoustomloginButton(
                                    text: 'check',
                                    onPressed: () {
                                      controller.getdata();
                                    }),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ))),
      ),
    );
  }
}
