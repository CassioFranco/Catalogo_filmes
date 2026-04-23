
class Filme {
  final String id;
  final String titulo;
  final String descricao;
  final String genero;
  final int ano;
  final double nota;
  final String imagemUrl;
  final String duracao;

  const Filme({
    required this.id,
    required this.titulo,
    required this.descricao,
    required this.genero,
    required this.ano,
    required this.nota,
    required this.imagemUrl,
    required this.duracao,
  });


  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'titulo': titulo,
      'descricao': descricao,
      'genero': genero,
      'ano': ano,
      'nota': nota,
      'imagemUrl': imagemUrl,
      'duracao': duracao,
    };
  }

  factory Filme.fromMap(Map<String, dynamic> map) {
    return Filme(
      id: map['id'] as String,
      titulo: map['titulo'] as String,
      descricao: map['descricao'] as String,
      genero: map['genero'] as String,
      ano: map['ano'] as int,
      nota: (map['nota'] as num).toDouble(),
      imagemUrl: map['imagemUrl'] as String,
      duracao: map['duracao'] as String,
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) || (other is Filme && other.id == id);

  @override
  int get hashCode => id.hashCode;

  @override
  String toString() => 'Filme(id: $id, titulo: $titulo)';
}
