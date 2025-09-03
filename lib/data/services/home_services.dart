import 'package:cartflow/data/models/home_model.dart';
import 'package:dio/dio.dart';

class ProductService {
  final Dio _dio = Dio();

  Future<List<ProductModel>> fetchProducts() async {
    try {
      final response = await _dio.get('https://fakestoreapi.com/products');
      return (response.data as List)
          .map((e) => ProductModel.fromJson(e))
          .toList();
    } catch (e) {
      throw Exception("Failed to load products: $e");
    }
  }
}
