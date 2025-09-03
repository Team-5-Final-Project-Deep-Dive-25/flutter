import 'package:ecommerce/feature/auth/ui/sign_up_screen.dart';
import 'package:ecommerce/feature/home/data/get_all_products.dart';
import 'package:ecommerce/feature/home/ui/main_Screen.dart';
import 'package:ecommerce/feature/home/ui/widgets/sale_list_veiw.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() {
  MultiProvider(
      providers: [
        Provider<GetAllProducts>(create: (_) => GetAllProducts()),
      ],
      child: SaleListView()
  );
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData.light(),
      home: const SignUpScreen(),
    );
  }
}
