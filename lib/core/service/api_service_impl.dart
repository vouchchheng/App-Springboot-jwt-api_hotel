import 'dart:convert';
import 'dart:ui';
import 'package:app/constants/constants_uri.dart';
import 'package:app/core/service/api_service.dart';
import 'package:app/models/login/LoginRequest.dart';
import 'package:app/models/login/LoginResponse.dart';
import 'package:http/http.dart' as httpClient;

class ApiServiceImpl extends ApiService {
  @override
  Future<LoginResponse> login({LoginRequest? body}) async {
    if (body == null) return LoginResponse();

    var url = Uri.parse(ConstantsUri.login);
    var response = await httpClient.post(
      url,
      headers: {
        'Content-Type': 'application/json; charset=UTF-8',
        'Accept': 'application/json',
      },
      body: jsonEncode(body.toJson()),
    );

    if (response.statusCode == 200) {
      var loginresponse = LoginResponse.fromJson(jsonDecode(response.body));
      return loginresponse;
    }

    return LoginResponse();
  }
}