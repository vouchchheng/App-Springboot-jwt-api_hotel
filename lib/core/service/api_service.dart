import 'package:app/models/login/LoginRequest.dart';

abstract class ApiService {

  Future<dynamic> login({LoginRequest? body});

}