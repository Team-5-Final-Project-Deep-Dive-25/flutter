import 'package:ecommerce/feature/auth/ui/login_in_screen.dart';
import 'package:ecommerce/feature/auth/ui/widgets/bottom.dart';
import 'package:ecommerce/feature/auth/ui/widgets/text_field.dart';
import 'package:ecommerce/feature/home/ui/main_Screen.dart';
import 'package:flutter/material.dart';

class SignUpScreen extends StatelessWidget {
  const SignUpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: const Text('Sign Up',style: TextStyle(fontSize: 24,fontWeight: FontWeight.bold)),
      ),
      body:  Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CustomTextField(hintText: "name",),
            SizedBox(height: 17,),
            CustomTextField(hintText: "email",),
            SizedBox(height: 17,),
            CustomTextField(hintText: "password",),
            SizedBox(height: 17,),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                SizedBox(height: 17,),
                InkWell(
                  onTap: (){
                    Navigator.push(context, MaterialPageRoute(builder: (context)=>LoginScreen()));
                  },
                  child: Padding(
                    padding: const EdgeInsets.only(right: 20.0),
                    child: Text('Already have an account?'),
                  ),)

              ],
            ),
            CustomBottom(text: "SIGN UP",onTap: (){
                    Navigator.push(context, MaterialPageRoute(builder: (context)=>MainScreen()));
                  },),
          ],
        ),
      ),
    );
  }
}