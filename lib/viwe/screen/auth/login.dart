import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mytech/const/constans/appcolors.dart';
import 'package:mytech/const/constans/appimages.dart';
import 'package:mytech/const/constans/approutes.dart';
import 'package:mytech/const/functions/exitapp.dart';
import 'package:mytech/const/functions/handeldatarequset.dart';
import 'package:mytech/const/functions/validate.dart';
import 'package:mytech/controller/auth/signin_controller.dart';
import 'package:mytech/viwe/weight/auth/costumboutton.dart';
import 'package:mytech/viwe/weight/auth/coustomtext.dart';
import 'package:mytech/viwe/weight/auth/coustomtitle.dart';
import 'package:mytech/viwe/weight/auth/logintextformfiled.dart';
import 'package:mytech/viwe/weight/auth/logoimag.dart';

class Login extends StatelessWidget {
  const Login({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(Loginconteroller());
    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
      },
      child: Scaffold(
        body: PopScope(
          canPop: false,
          // ignore: deprecated_member_use
          onPopInvoked: (p) {
            exitapp();
          },
          child: Container(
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
                ],
              ),
            ),
            child: GetBuilder<Loginconteroller>(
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
                            child: Text(
                              "Login",
                              style: Theme.of(context).textTheme.titleLarge,
                            ),
                          ),
                          Coustmtitle(
                            child: Text(
                              "please sign in to contniue",
                              style: Theme.of(context).textTheme.bodyMedium,
                            ),
                          ),
                          Coustemlogintextformfiled(
                            isnumber: false,
                            validate: (val) {
                              return getvalidate(val!, 5, 30, "email");
                            },
                            mycontoller: controller.email,
                            hintText: "enter your email",
                            icon: Icons.email_outlined,
                            lable: "email",
                            onTap: () {},
                          ),
                          Coustemlogintextformfiled(
                            isnumber: false,
                            validate: (val) {
                              return getvalidate(val!, 5, 15, "password");
                            },
                            mycontoller: controller.password,
                            obscureText: controller.t,
                            hintText: "enter your password",
                            icon: controller.t == true
                                ? Icons.visibility_off
                                : Icons.visibility,
                            lable: "password",
                            onTap: () {
                              controller.changeviwepass();
                            },
                          ),
                          InkWell(
                            onTap: () {
                              Get.toNamed(Approutes.verfierdemail);
                            },
                            child: Coustmtitle(
                              child: Text(
                                "Forget password",

                                style: TextStyle(
                                  color: Appcolors.primarycolor,fontWeight: FontWeight.bold,
                                  fontSize: 14,
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(height: 30),
                          CoustomloginButton(
                            text: 'Sign in',
                            onPressed: () {
                              controller.getdata();
                            },
                          ),
                          Coustmtext(
                            onTap: () {
                              controller.gotosignup();
                            },
                            textboutton: "Sign up",
                            text: "Don't have an account ?  ",
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
