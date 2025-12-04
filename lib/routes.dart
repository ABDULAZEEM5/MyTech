import 'package:get/get_navigation/src/routes/get_route.dart';
import 'package:mytech/const/constans/approutes.dart';
import 'package:mytech/const/middelware/middlewar.dart';
import 'package:mytech/viwe/screen/auth/login.dart';
import 'package:mytech/viwe/screen/auth/resetpassword.dart';
import 'package:mytech/viwe/screen/auth/signup.dart';
import 'package:mytech/viwe/screen/auth/successcearta_count.dart';
import 'package:mytech/viwe/screen/auth/successresetpass.dart';
import 'package:mytech/viwe/screen/auth/verfierdemail.dart';
import 'package:mytech/viwe/screen/home/homescreen.dart';
import 'package:mytech/viwe/screen/mainpage/courses.dart';
import 'package:mytech/viwe/screen/mainpage/coursesDetails.dart';
import 'package:mytech/viwe/screen/mainpage/schedule.dart';
import 'package:mytech/viwe/screen/mainpage/scheduledetails.dart';
import 'package:mytech/viwe/screen/mainpage/subject.dart';
import 'package:mytech/viwe/screen/mainpage/subjectdetails.dart';
import 'package:mytech/viwe/screen/mainpage/tsak.dart';
import 'package:mytech/viwe/screen/onboarding/onboarding.dart';

List<GetPage<dynamic>>? routes = [
  GetPage(name: "/", page: () => Onboarding(), middlewares: [Mymiddleware()]),
  GetPage(name: Approutes.login, page: () => Login()),
  GetPage(name: Approutes.signup, page: () => Signup()),
  GetPage(name: Approutes.resetpass, page: () => Resetpassword()),
  GetPage(name: Approutes.successpage, page: () => Successpage()),
  GetPage(name: Approutes.verfierdemail, page: () => Verfierdemail()),
  GetPage(name: Approutes.successceartaCount, page: () => SuccessceartaCount()),
  GetPage(name: Approutes.courses, page: () => Courses()),
  GetPage(name: Approutes.coursesdetails, page: () => Coursesdetails()),
  GetPage(name: Approutes.tsak, page: () => Mytask()),
  GetPage(name: Approutes.homepage, page: () => Homescreen()),
  GetPage(name: Approutes.schedule, page: () => Schedule()),
  GetPage(name: Approutes.scheduledetails, page: () => Scheduledetails()),
  GetPage(name: Approutes.subject, page: () => Subject()),
  GetPage(name: Approutes.subjectdetails, page: () => Subjectdetails()),
];
