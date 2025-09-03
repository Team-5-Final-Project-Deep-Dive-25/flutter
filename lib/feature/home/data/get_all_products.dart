import 'package:ecommerce/core/api/api_service.dart';
import 'package:ecommerce/core/models/all_product.dart';
import 'package:ecommerce/feature/home/data/state_product.dart';
import 'package:flutter/material.dart';

class GetAllProducts with ChangeNotifier {
  StateProduct state = StateProductLoading();
  
  Future<void> fetchProducts() async {
    try {
      final response = await ApiService().fetchProducts();
      if (response.statusCode == 200) {
        print(response.data);
        final List<dynamic> data = response.data['data'];
        state = StateProductLoaded(
          data.map((item) => AllProduct.fromJson(item)).toList(),
        );
        notifyListeners();
      } else {
        state = StateProductError('Failed to load products');
        throw Exception('Failed to load products');
      }
    } catch (e) {
      state = StateProductError(e.toString());
      print(e);
    }
    notifyListeners();
  }
}
