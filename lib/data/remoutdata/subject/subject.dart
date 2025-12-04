import 'package:mytech/const/classes/crud.dart';
import 'package:mytech/linkurl.dart';

class SubjectData {
  Crud crud;
  SubjectData(this.crud);
  getdata(Map data) async {
    var respons = await crud.postdata(Applinkurl.subject, data);
    return respons.fold((l) => l, (r) => r);
  }
}
