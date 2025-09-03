import 'package:ecommerce/core/assets/colors/colors.dart';
import 'package:flutter/material.dart';

class CustomBottom extends StatelessWidget {
  const CustomBottom({super.key, required this.text, required this.onTap});
  final String text;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20.0),
      child: InkWell(
        onTap: () => onTap(),
        child: Container(
          margin: const EdgeInsets.only(top: 20),
          width: double.infinity,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(60),
            color: AppColors.primary,
          ),
          height: 50,
          child: Center(
            child: Text(
              text,
              style: TextStyle(color: AppColors.onPrimary, fontSize: 16),
            ),
          ),
        ),
      ),
    );
  }
}
