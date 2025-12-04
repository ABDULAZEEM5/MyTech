import 'package:flutter/material.dart';
import 'package:get/get_navigation/src/root/get_material_app.dart';
import 'package:mytech/binding.dart';
import 'package:mytech/const/constans/appthemes.dart';
import 'package:mytech/const/servies/servies.dart';
import 'package:mytech/routes.dart';


void main()async {
  WidgetsFlutterBinding.ensureInitialized();
   await intinMyservice();
  runApp(const MyApp());

}

class MyApp extends StatelessWidget {
  const MyApp({super.key});


  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      theme: myEnaglishtheme,
      getPages: routes,
         initialBinding: Mybinding(),
    );
  }
}
