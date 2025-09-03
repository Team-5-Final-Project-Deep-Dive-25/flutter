import 'package:ecommerce/core/assets/colors/colors.dart';
import 'package:flutter/material.dart';

class SaleListViewItem extends StatelessWidget {
  const SaleListViewItem({super.key, required this.count, required this.imageUrl});
  final String imageUrl;
  final String count;
  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: Alignment.topLeft,
      margin: EdgeInsets.symmetric(horizontal: 10),
      height: 200,
      width: 150,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        image: DecorationImage(
          image: AssetImage(imageUrl),
          fit: BoxFit.cover,
        ),
      ),
      child: Container(
        width: 50,
        height: 30,
        margin: EdgeInsets.only(top: 5,left: 5),
        decoration: BoxDecoration(
          color:count== " New " ?const Color.fromARGB(255, 72, 71, 71): AppColors.primary,
          borderRadius: BorderRadius.circular(60),
        ),
        child: Center(child: Text(count, style: TextStyle(color: Colors.white, fontSize: 16))),
      ),
    );
  }
}