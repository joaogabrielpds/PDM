
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'product_details_page.dart';
import '../features/chat/presentitation/bloc/product_list_bloc.dart';
import '../features/chat/presentitation/bloc/product_list_event.dart';
import '../features/chat/presentitation/bloc/product_list_state.dart';
import '../infra/data/product_repository.dart';

class ProductListPage extends StatefulWidget {
  const ProductListPage({super.key});

  @override
  State<ProductListPage> createState() => _ProductListPageState();
}

class _ProductListPageState extends State<ProductListPage> {
  final TextEditingController ctrlSearch = TextEditingController();

  @override
  void dispose() {
    ctrlSearch.dispose();
    super.dispose();
  }

  void limparPesquisa(BuildContext context) {
    ctrlSearch.clear();

    context.read<ProductListBloc>().add(
      LoadProductListEvent(),
    );

    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => ProductListBloc(ProductRepository())
        ..add(LoadProductListEvent()),

      child: Builder(
        builder: (context) {
          return Scaffold(
            appBar: AppBar(
              title: const Text(
                'Catálogo de Produtos',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              centerTitle: false,
              elevation: 0,
              backgroundColor: Colors.white,
              foregroundColor: Colors.black87,
            ),

            body: BlocBuilder<ProductListBloc, ProductListState>(
              builder: (context, state) {
                
                if (state is ProductListLoadingState) {
                  return const Center(
                    child: CircularProgressIndicator(),
                  );
                }

                if (state is ProductListLoadedState) {
                  return Column(
                    children: [

                      // Barra de pesquisa
                      Padding(
                        padding: const EdgeInsets.all(12),

                        child: SearchBar(
                          controller: ctrlSearch,
                          hintText: 'Pesquisar produtos...',
                          leading: const Icon(Icons.search),

                          // Botão para apagar a pesquisa
                          trailing: [
                            IconButton(
                              icon: const Icon(
                                Icons.close,
                                color: Colors.grey,
                              ),
                              tooltip: 'Limpar pesquisa',

                              onPressed: () {
                                limparPesquisa(context);
                              },
                            ),
                          ],

                          // Pesquisa na API
                          onChanged: (value) {
                            if (value.trim().isEmpty) {
                              context.read<ProductListBloc>().add(
                                LoadProductListEvent(),
                              );
                            } else {
                              context.read<ProductListBloc>().add(
                                ProductListSearch(text: value),
                              );
                            }
                          },
                        ),
                      ),

                      // Lista de produtos
                      Expanded(
                        child: state.products.isEmpty
                            ? const Center(
                                child: Text(
                                  'Nenhum produto encontrado.',
                                ),
                              )
                            : ListView.builder(
                                itemCount: state.products.length,

                                itemBuilder: (context, index) {
                                  final product = state.products[index];

                                  return Card(
                                    margin: const EdgeInsets.symmetric(
                                      horizontal: 16,
                                      vertical: 8,
                                    ),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    elevation: 4,

                                    child: ListTile(
                                      contentPadding:
                                          const EdgeInsets.all(16),
                                          onTap: () {
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (context) => ProductDetailsPage(
                                            product: product,
                                          ),
                                        ),
                                      );
                                      },

                                      leading: ClipRRect(
                                        borderRadius:
                                            BorderRadius.circular(8),

                                        child: Image.network(
                                          product.imagemUrl,
                                          width: 75,
                                          height: 75,
                                          fit: BoxFit.cover,

                                          errorBuilder: (
                                            context,
                                            error,
                                            stackTrace,
                                          ) {
                                            return Container(
                                              width: 75,
                                              height: 75,
                                              color: Colors.grey.shade200,
                                              child: const Icon(
                                                Icons.image_not_supported,
                                                size: 30,
                                                color: Colors.grey,
                                              ),
                                            );
                                          },
                                        ),
                                      ),

                                      title: Text(
                                        product.nome,
                                        style: const TextStyle(
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),

                                      subtitle: Padding(
                                        padding:
                                            const EdgeInsets.only(top: 6),
                                        child: Text(product.categoria),
                                      ),

                                      trailing: Text(
                                        'R\$ ${product.preco.toStringAsFixed(2)}',
                                        style: const TextStyle(
                                          fontWeight: FontWeight.bold,
                                          fontSize: 15,
                                          color: Colors.green,
                                        ),
                                      ),
                                    ),
                                  );
                                },
                              ),
                      ),
                    ],
                  );
                }

                // Tratamento de erros
                if (state is ProductListFailureState) {
                  return Center(
                    child: Padding(
                      padding: const EdgeInsets.all(24),

                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Icon(
                            Icons.error_outline,
                            size: 64,
                            color: Colors.red,
                          ),

                          const SizedBox(height: 16),

                          const Text(
                            'Ops! Algo deu errado.',
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),

                          const SizedBox(height: 8),

                          Text(
                            state.message,
                            textAlign: TextAlign.center,
                          ),

                          const SizedBox(height: 20),

                          ElevatedButton.icon(
                            onPressed: () {
                              context.read<ProductListBloc>().add(
                                LoadProductListEvent(),
                              );
                            },

                            icon: const Icon(Icons.refresh),
                            label: const Text('Tentar novamente'),
                          ),
                        ],
                      ),
                    ),
                  );
                }

                return const Center(
                  child: CircularProgressIndicator(),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
