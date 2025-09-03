import 'package:cartflow/data/models/home_model.dart';
import 'package:cartflow/data/repositories/home_repo.dart';
import 'package:flutter/material.dart';


class ProductViewModel extends ChangeNotifier {
  final HomeRepo _repository;

  ProductViewModel(this._repository);

  List<ProductModel> products = [];
  bool isLoading = false;
  String? error;

  Future<void> loadProducts() async {
    isLoading = true;
    error = null;
    notifyListeners();

    try {
      products = await _repository.getProducts();
    } catch (e) {
      error = "Failed to fetch products";
    }

    isLoading = false;
    notifyListeners();
  }
}
