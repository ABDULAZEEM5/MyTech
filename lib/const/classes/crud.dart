import 'dart:convert';
import 'package:dartz/dartz.dart';
import 'package:http/http.dart' as http;
import 'package:mytech/const/classes/statusRequset.dart';
import 'package:mytech/const/functions/checkinternet.dart';

class Crud {
  Future<Either<StatusRequset, Map>> postdata(String linkurl, Map data) async {
    try {
      if (await checkinternet()) {
        var respons = await http.post(Uri.parse(linkurl), body: data);
        if (respons.statusCode == 200 || respons.statusCode == 201) {
          Map responsbody = jsonDecode(respons.body);
          return right(responsbody);
        } else {
          return left(StatusRequset.serverfailuer);
        }
      } else {
        return left(StatusRequset.offlinefailure);
      }
    } catch (_) {
      return left(StatusRequset.serverfailuer);
    }
  }
}
