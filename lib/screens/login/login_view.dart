import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../services/auth_service.dart';

class LoginView extends StatelessWidget {

  LoginView({super.key});

  final usernameC = TextEditingController();
  final passwordC = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [

                TextField(
                  controller: usernameC,
                  decoration: InputDecoration(
                    hintText: 'Username',
                  ),
                ),

                TextField(
                  controller: passwordC,
                  decoration: InputDecoration(
                    hintText: 'Password',
                  ),
                ),

                SizedBox(height: 20),

                ElevatedButton(
                  onPressed: () async {

                    bool success = await AuthService.login(
                      usernameC.text,
                      passwordC.text,
                    );

                    if (success) {
                      Get.snackbar(
                        'Success',
                        'Login berhasil',

                        backgroundColor: Colors.green,
                        colorText: Colors.white,
                      );
                      Get.offAllNamed('/character');
                    } else {
                      Get.snackbar(
                        'Failed',
                        'Login gagal',

                        backgroundColor: Colors.red,
                        colorText: Colors.white,
                      );
                    }
                  },
                  child: Text('Login'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}