import 'package:ecommerce/feature/auth/ui/widgets/bottom.dart';
import 'package:ecommerce/feature/auth/ui/widgets/text_field.dart';
import 'package:ecommerce/feature/home/ui/home_screen.dart';
import 'package:ecommerce/feature/home/ui/main_Screen.dart';
import 'package:flutter/material.dart';

class ForgetPasswordScreen extends StatelessWidget {
  const ForgetPasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: const Text('Forgot Password',style: TextStyle(fontSize: 24,fontWeight: FontWeight.bold)),
      ),
      body: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CustomTextField(hintText: "email"),
            SizedBox(height: 17),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                SizedBox(height: 17),
                ],
            ),
            CustomBottom(
              text: "SEND",
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => MainScreen()),
                );
              },
            ),
          ],
        ),
      
    );
  }
}