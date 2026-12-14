

import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;

import '/store/domain/entities/product.dart';

@immutable
class ProductRepository {
  final List<Product> _produtos = [];
  void add(Product product) => _produtos.add(product);

  Future<List<Product>> all() async {
    final Uri uri = Uri.parse("https://dummyjson.com/products");
    final http.Response response = await http.get(uri);

    final List<Product> products =  [];
    if (response.statusCode == 200) {
      final Map productsAsMap = jsonDecode(response.body);
      for (Map prd in productsAsMap["products"]) {
        Product p = Product (
          id: prd["id"],
          nome: prd["title"],
          preco: prd["price"],
          categoria: prd["category"],
          avaliacao: prd["rating"],
          imagemUrl: prd["thumbnail"],

        );
        products.add(p);
      }
    }
    return products;
  }

  Future<Object?> getProducts() async {
    return null;
  }
}



