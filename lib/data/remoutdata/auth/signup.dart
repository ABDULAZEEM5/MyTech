
import 'package:mytech/const/classes/crud.dart';
import 'package:mytech/linkurl.dart';

class Signupdata {
Crud crud;
 Signupdata(this.crud) ;
 getsigndata(Map data) async {
  var respons=await crud.postdata(Applinkurl.signup, data);
  return respons.fold((l) => l, (r) => r);
 }

  
}