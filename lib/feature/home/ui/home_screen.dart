import 'package:ecommerce/feature/home/ui/widgets/sale_list_veiw.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [
        SliverToBoxAdapter(
          child: Container(
            alignment: Alignment.bottomLeft,
            height: 200,
            width: double.infinity,
            decoration: BoxDecoration(
              image: DecorationImage(
              image: NetworkImage("https://img.freepik.com/free-psd/3d-illustration-people-with-mobile-smartphone-use-highspeed-internet_1150-65881.jpg"),
                fit: BoxFit.fill,
              ),
            ),
            child: Padding(
              padding: const EdgeInsets.only(bottom: 10,left: 30),
              child: Text(
                'Street clothes',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 40,
                  fontWeight: FontWeight.bold,
                  
                ),
              ),
            ),
          ),
        ),
        SliverToBoxAdapter(child: SizedBox(height: 10)),
         SliverToBoxAdapter(child: SaleListView(title: "Sale", type: ' 20% ',)),
         SliverToBoxAdapter(child: SaleListView(title: "New", type: ' New ',)),
      ],
    );
  }
}