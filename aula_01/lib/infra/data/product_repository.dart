import 'dart:convert';
 import 'package:flutter/foundation.dart'; 
import 'package:http/http.dart' as http; 
import '/store/domain/entities/product.dart';

class ProductRepository {
  Future<List<Product>> all() async {
    final Uri uri = Uri.parse(
      'https://dummyjson.com/products',
    );

    final http.Response response = await http.get(uri);

    if (response.statusCode != 200) {
      throw Exception('Falha ao carregar produtos');
    }

    final Map<String, dynamic> productsAsMap =
        jsonDecode(response.body);

    final List<dynamic> productsJson =
        productsAsMap['products'];

    return productsJson.map((prd) {
      return Product(
        id: prd['id'],
        nome: prd['title'],
        preco: prd['price'],
        categoria: prd['category'],
        avaliacao: prd['rating'],
        imagemUrl: prd['thumbnail'],
      );
    }).toList();
  }

  Future<List<Product>> getProducts() async {
    return await all();
  }
}
