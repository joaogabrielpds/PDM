
import 'package:flutter_bloc/flutter_bloc.dart';

import 'product_list_event.dart';
import 'product_list_state.dart';
import '../../../../infra/data/product_repository.dart';

class ProductListBloc extends Bloc<ProductListEvent, ProductListState> {
  final ProductRepository repository;

  ProductListBloc(this.repository)
      : super(ProductListInitialState()) {

    // Carregar produtos inicialmente
    on<LoadProductListEvent>((event, emit) async {
      emit(ProductListLoadingState());

      try {
        final products = await repository.getProducts();

        emit(
          ProductListLoadedState(
            products: products,
          ),
        );
      } catch (e) {
        emit(
          ProductListFailureState(
            message: 'Erro ao carregar produtos: $e',
          ),
        );
      }
    });

    // Pesquisar produtos sem recarregar a tela
    on<ProductListSearch>((event, emit) async {
      try {
        final products = await repository.search(event.text);

        emit(
          ProductListLoadedState(
            products: products,
          ),
        );
      } catch (e) {
        emit(
          ProductListFailureState(
            message: 'Erro ao pesquisar produtos: $e',
          ),
        );
      }
    });
  }
}
