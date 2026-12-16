
class Product {
  final int id;
  final String nome;
  final String categoria;
  final double preco;
  final double avaliacao;
  final String imagemUrl;

  // Novos atributos
  final String descricao;
  final String marca;
  final int estoque;
  final List<String> imagens;
  final int quantidadeAvaliacoes;

  Product({
    required this.id,
    required this.nome,
    required this.categoria,
    required this.preco,
    required this.avaliacao,
    required this.imagemUrl,
    this.descricao = '',
    this.marca = '',
    this.estoque = 0,
    this.imagens = const [],
    this.quantidadeAvaliacoes = 0,
  });
}
