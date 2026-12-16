import 'package:http/http.dart';

abstract class ProductListEvent {}
class LoadProductListEvent extends ProductListEvent {}

class ProductListSearch extends ProductListEvent {
  final String text;

  ProductListSearch({required this.text});
}