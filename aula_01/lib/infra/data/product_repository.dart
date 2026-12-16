
import 'dart:convert';

import 'package:http/http.dart' as http;

import '/store/domain/entities/product.dart';

class ProductRepository {

  // Converter JSON da API em Product
  Product _fromJson(Map<String, dynamic> prd) {
    return Product(
      id: prd['id'] as int,
      nome: prd['title'] as String,
      preco: (prd['price'] as num).toDouble(),
      categoria: prd['category'] as String,
      avaliacao: (prd['rating'] as num).toDouble(),
      imagemUrl: prd['thumbnail'] as String,

      // Informações adicionais
      descricao: prd['description'] ?? '',
      marca: prd['brand'] ?? 'Não informada',
      estoque: prd['stock'] ?? 0,

      imagens: List<String>.from(
        prd['images'] ?? [],
      ),

      quantidadeAvaliacoes: prd['reviews'] is List
          ? (prd['reviews'] as List).length
          : 0,
    );
  }

  // Carregar todos os produtos
  Future<List<Product>> all() async {
    final Uri uri = Uri.parse(
      'https://dummyjson.com/products',
    );

    final response = await http.get(uri);

    if (response.statusCode != 200) {
      throw Exception('Falha ao carregar produtos');
    }

    final Map<String, dynamic> data =
        jsonDecode(response.body);

    final List<dynamic> productsJson = data['products'];

    return productsJson.map((prd) {
      return _fromJson(prd as Map<String, dynamic>);
    }).toList();
  }

  // Obter produtos
  Future<List<Product>> getProducts() async {
    return all();
  }

  // Pesquisar produtos
  Future<List<Product>> search(String text) async {
    final Uri uri = Uri.https(
      'dummyjson.com',
      '/products/search',
      {'q': text},
    );

    final response = await http.get(uri);

    if (response.statusCode != 200) {
      throw Exception('Falha ao pesquisar produtos');
    }

    final Map<String, dynamic> data =
        jsonDecode(response.body);

    final List<dynamic> productsJson = data['products'];

    return productsJson.map((prd) {
      return _fromJson(prd as Map<String, dynamic>);
    }).toList();
  }

  // Buscar um produto específico pelo ID
  Future<Product> getProductById(int id) async {
    final Uri uri = Uri.parse(
      'https://dummyjson.com/products/$id',
    );

    final response = await http.get(uri);

    if (response.statusCode != 200) {
      throw Exception('Falha ao carregar detalhes do produto');
    }

    final Map<String, dynamic> data =
        jsonDecode(response.body);

    return _fromJson(data);
  }
}
