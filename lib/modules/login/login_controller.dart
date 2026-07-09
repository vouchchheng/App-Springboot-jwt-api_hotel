import 'package:app/core/service/api_service_impl.dart';
import 'package:app/models/login/LoginRequest.dart';
import 'package:flutter/material.dart'; 
import 'package:get/get.dart';

class LoginController extends GetxController {
  var apiService = ApiServiceImpl();

  final usernameController = TextEditingController();
  final passwordController = TextEditingController();

  var isLoading = false.obs;
  var isPasswordHidden = true.obs;

  var showEyeIcon = false.obs;

  @override
  void onInit() {
    super.onInit();


    passwordController.addListener(() {
      if (passwordController.text.isNotEmpty) {
        showEyeIcon.value = true;
      } else {
        showEyeIcon.value = false;
        isPasswordHidden.value = true;
      }
    });
  }

  @override
  void onClose() {
    // Clean up controllers when the controller is destroyed
    usernameController.dispose();
    passwordController.dispose();
    super.onClose();
  }

  void togglePasswordVisibility() {
    isPasswordHidden.value = !isPasswordHidden.value;
  }

  onLogin() async {
    String username = usernameController.text.trim();
    String password = passwordController.text.trim();

    if (username.isEmpty) {
      Get.snackbar("Error", "Username is required!");
      return;
    }
    if (password.isEmpty) {
      Get.snackbar("Error", "Password is required!");
      return;
    }

    try {
      isLoading.value = true;
      var loginResponse = await apiService.login(
        body: LoginRequest(
          phoneNumber: username,
          password: password,
        ),
      );

      if (loginResponse.accessToken != null) {
        Get.snackbar("Success", "Login Successfully!");
      } else {
        Get.snackbar("Error", "Login Unsuccessfully!");
      }
    } catch (e) {
      Get.snackbar("Error", "An error occurred: $e");
    } finally {
      isLoading.value = false;
    }
  }
}