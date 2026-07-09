import 'package:app/modules/login/login_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class LoginView extends StatelessWidget {
  const LoginView({super.key});

  @override
  Widget build(BuildContext context) {
    final LoginController controller = Get.put(LoginController());

    return Scaffold(
      backgroundColor: Colors.white,
      body: Padding(
        padding: const EdgeInsets.symmetric(vertical: 35, horizontal: 16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const SizedBox(
              width: double.infinity,
              child: Text(
                "Login App",
                textAlign: TextAlign.center,
                style: TextStyle(fontWeight: FontWeight.w700, fontSize: 22),
              ),
            ),
            const SizedBox(height: 24),

            // Username Field
            TextField(
              controller: controller.usernameController,
              decoration: const InputDecoration(
                hintText: "Username",
                enabledBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.blue),
                ),
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.lightBlue),
                ),
              ),
            ),
            const SizedBox(height: 16),

            // Password Field with Dynamic Eye Visibility
            Obx(() {
              return TextField(
                controller: controller.passwordController,
                obscureText: controller.isPasswordHidden.value,
                decoration: InputDecoration(
                  hintText: "Password",
                  enabledBorder: const OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.blue),
                  ),
                  focusedBorder: const OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.lightBlue),
                  ),
                  // Conditionally show/hide the eye icon button
                  suffixIcon: controller.showEyeIcon.value
                      ? IconButton(
                          icon: Icon(
                            controller.isPasswordHidden.value
                                ? Icons.visibility_off
                                : Icons.visibility,
                            color: Colors.grey,
                          ),
                          onPressed: () {
                            controller.togglePasswordVisibility();
                          },
                        )
                      : null, // Returns nothing when the field is empty
                ),
              );
            }),
            const SizedBox(height: 24),

            // Login Button
            Obx(() {
              return GestureDetector(
                onTap: controller.isLoading.value
                    ? null
                    : () => controller.onLogin(),
                child: Container(
                  decoration: BoxDecoration(
                    color: controller.isLoading.value
                        ? Colors.blueAccent.withOpacity(0.6)
                        : Colors.blueAccent,
                    borderRadius: const BorderRadius.all(Radius.circular(20)),
                  ),
                  padding: const EdgeInsets.symmetric(vertical: 15),
                  width: double.infinity,
                  child: Center(
                    child: controller.isLoading.value
                        ? const SizedBox(
                            height: 20,
                            width: 20,
                            child: CircularProgressIndicator(
                              color: Colors.white,
                              strokeWidth: 2.5,
                            ),
                          )
                        : const Text(
                            "Login",
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                  ),
                ),
              );
            }),
          ],
        ),
      ),
    );
  }
}
