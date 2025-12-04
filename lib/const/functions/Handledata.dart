import 'package:mytech/const/classes/statusRequset.dart';

handledata(response) {
  if (response is StatusRequset) {
    return response;
  } else {
    return StatusRequset.success;
  }
}
