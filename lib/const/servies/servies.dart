
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Myserives extends GetxService {
  late SharedPreferences sharedPre;

  Future<Myserives> intinl() async {
    sharedPre = await SharedPreferences.getInstance();
  //  Get.lazyPut(()=>Crud(),fenix: true);
    return this;
  }
}
  intinMyservice() async {
    await Get.putAsync(() => Myserives().intinl());
  }

