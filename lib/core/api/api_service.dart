import 'package:dio/dio.dart';
import 'package:ecommerce/core/models/register_model.dart';

class ApiService {
  final Dio _dio = Dio();

  ApiService() {
    _dio.options.baseUrl = 'https://backend-gules-six-47.vercel.app/api';
  }
  
  Future<Response> fetchProducts() {
    return _dio.get('/products');
  }
  Future<Response> getUserProfile(String userId) {
    return _dio.get('/users/$userId');
  }

  Future<Response> login(String email, String password) {
    return _dio.post('/login', data: {
      'email': email,
      'password': password,
    });
  }

  Future<Response> register(RegisterModel registerModel) {
    return _dio.post('/register', data: registerModel.toJson());
  }
}
