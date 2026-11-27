import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

import '../models/product.dart';

class ProductController extends ChangeNotifier {
  //URL de l'api
  final String apiURL = 'https://dummyjson.com/products';

  List<Product> products = [];
  bool isLoading = false;
  String? errorMessage;
  Future<void> fetchProducts() async {
    isLoading = true;
    errorMessage = null;
    notifyListeners();
    try {
      // requete HTTP GET
      final response = await http.get(Uri.parse(apiURL));
      if (response.statusCode == 200) {
        final Map<String, dynamic> data = jsonDecode(response.body);
        final List<dynamic> productList = data['products'];
        products = productList.map((item) {
          return Product.fromJson(item);
        }).toList();
      } else {
        throw Exception('Erreur server: ${response.statusCode}');
      }
    } catch (e) {
      errorMessage = "impossible charger les donnée";
      debugPrint('Error : $e');
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }
}
