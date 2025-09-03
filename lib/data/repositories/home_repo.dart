import 'package:cartflow/data/models/home_model.dart';
import 'package:cartflow/data/services/home_services.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:hive/hive.dart';

class HomeRepo {
  final ProductService _service;
  final Box _productBox = Hive.box('productsBox');

  HomeRepo(this._service);

  Future<List<ProductModel>> getProducts() async {
    try {
      
      var connectivityResult = await Connectivity().checkConnectivity();
      bool isOnline = connectivityResult != ConnectivityResult.none;

      if (isOnline) {
        
        final products = await _service.fetchProducts();

       
        final jsonList = products.map((e) => e.toJson()).toList();
        await _productBox.put('cachedProducts', jsonList);

        return products;
      } else {
        
        final cached = _productBox.get('cachedProducts', defaultValue: []);

        if (cached.isNotEmpty) {
          return (cached as List)
              .map((e) =>
                  ProductModel.fromJson(Map<String, dynamic>.from(e)))
              .toList();
        } else {
          throw Exception("No internet and no cached data available");
        }
      }
    } catch (e) {
      throw Exception("ProductRepository error: $e");
    }
  }
}
