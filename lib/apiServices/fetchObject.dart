// ------------------- API Call Function -------------------
import 'package:api_testing/Model/apiModel.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;


Future<List<MyObject>> fetchObjects() async {
  final url = Uri.parse("https://api.restful-api.dev/objects");
  final response = await http.get(url);

  if (response.statusCode == 200) {
    final List<dynamic> jsonList = json.decode(response.body);
    return jsonList.map((e) => MyObject.fromjson(e)).toList();
  } else {
    throw Exception("Failed to load objects");
  }
}