import 'package:ecommerce/core/models/all_product.dart';

abstract class StateProduct {}

class StateProductInitial extends StateProduct {}

class StateProductLoading extends StateProduct {}

class StateProductLoaded extends StateProduct {
  final List<AllProduct> products;

  StateProductLoaded(this.products);
}

class StateProductError extends StateProduct {
  final String message;

  StateProductError(this.message);
}
