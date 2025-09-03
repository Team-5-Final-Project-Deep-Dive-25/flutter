import 'package:ecommerce/feature/auth/ui/forget_password_screen.dart';
import 'package:ecommerce/feature/auth/ui/widgets/bottom.dart';
import 'package:ecommerce/feature/auth/ui/widgets/text_field.dart';
import 'package:ecommerce/feature/home/ui/home_screen.dart';
import 'package:ecommerce/feature/home/ui/main_Screen.dart';
import 'package:flutter/material.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(centerTitle: true, title: const Text('Login',style: TextStyle(fontSize: 24,fontWeight: FontWeight.bold),)),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CustomTextField(hintText: "email"),
            SizedBox(height: 17),
            CustomTextField(hintText: "password"),
            SizedBox(height: 17),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                SizedBox(height: 17),
                InkWell(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => ForgetPasswordScreen()),
                    );
                  },
                  child: Padding(
                    padding: const EdgeInsets.only(right: 20.0),
                    child: Text('forgot your password?'),
                  ),
                ),
              ],
            ),
            CustomBottom(
              text: "Login",
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => MainScreen()),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
