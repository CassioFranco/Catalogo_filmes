import 'package:flutter/foundation.dart';
import '../models/filme.dart';



class FilmeProvider extends ChangeNotifier {


  final List<Filme> _filmes = [
    const Filme(
      id: '1',
      titulo: 'Interestelar',
      descricao:
          'Um grupo de exploradores viaja através de um buraco de minhoca no espaço, '
          'na tentativa de garantir a sobrevivência da humanidade. Uma jornada épica '
          'sobre amor, tempo e sacrifício.',
      genero: 'Ficção Científica',
      ano: 2014,
      nota: 8.6,
      imagemUrl: 'https://image.tmdb.org/t/p/w500/gEU2QniE6E77NI6lCU6MxlNBvIE.jpg',
      duracao: '2h 49min',
    ),
    const Filme(
      id: '2',
      titulo: 'O Poderoso Chefão',
      descricao:
          'O patriarca envelhecido de uma dinastia do crime organizado transfere o '
          'controle de seu império clandestino ao seu filho relutante. Uma saga '
          'inesquecível sobre família, poder e traição.',
      genero: 'Drama / Crime',
      ano: 1972,
      nota: 9.2,
      imagemUrl: 'https://image.tmdb.org/t/p/w500/3bhkrj58Vtu7enYsLMdL73rAkOu.jpg',
      duracao: '2h 55min',
    ),
    const Filme(
      id: '3',
      titulo: 'Matrix',
      descricao:
          'Um hacker descobre que a realidade que conhecemos é uma simulação criada '
          'por máquinas inteligentes. Ele se junta a rebeldes para lutar contra '
          'o sistema que escraviza a humanidade.',
      genero: 'Ficção Científica / Ação',
      ano: 1999,
      nota: 8.7,
      imagemUrl: 'https://image.tmdb.org/t/p/w500/f89U3ADr1oiB1s9GkdPOEpXUk5H.jpg',
      duracao: '2h 16min',
    ),
    const Filme(
      id: '4',
      titulo: 'Parasita',
      descricao:
          'A família Kim, que vive na pobreza, se infiltra gradualmente na vida '
          'da abastada família Park. Uma crítica afiada sobre desigualdade social '
          'embrulhada num thriller vibrante.',
      genero: 'Thriller / Drama',
      ano: 2019,
      nota: 8.5,
      imagemUrl: 'https://image.tmdb.org/t/p/w500/7IiTTgloJzvGI1TAYymCfbfl3vT.jpg',
      duracao: '2h 12min',
    ),
    const Filme(
      id: '5',
      titulo: 'Coringa',
      descricao:
          'Arthur Fleck, um comediante fracassado, mergulha na loucura e se transforma '
          'no Coringa, o infame vilão de Gotham. Uma exploração sombria da saúde '
          'mental e do colapso social.',
      genero: 'Drama / Suspense',
      ano: 2019,
      nota: 8.4,
      imagemUrl: 'https://image.tmdb.org/t/p/w500/udDclJoHjfjb8Ekgsd4FDteOkCU.jpg',
      duracao: '2h 02min',
    ),
    const Filme(
      id: '6',
      titulo: 'A Origem',
      descricao:
          'Um ladrão que rouba segredos corporativos através do uso da tecnologia de '
          'compartilhamento de sonhos recebe a tarefa inversa de plantar uma ideia '
          'na mente de um CEO.',
      genero: 'Ficção Científica / Ação',
      ano: 2010,
      nota: 8.8,
      imagemUrl: 'https://image.tmdb.org/t/p/w500/edv5CZvWj09upOsy2Y6IwDhK8bt.jpg',
      duracao: '2h 28min',
    ),
    const Filme(
      id: '7',
      titulo: 'Clube da Luta',
      descricao:
          'Um insone sem nome e um vendedor de sabão formam um clube de luta subterrâneo '
          'que evolui para algo muito mais perturbador. Um manifesto provocativo sobre '
          'identidade masculina e consumismo.',
      genero: 'Drama / Thriller',
      ano: 1999,
      nota: 8.8,
      imagemUrl: 'https://image.tmdb.org/t/p/w500/pB8BM7pdSp6B6Ih7QZ4DrQ3PmJK.jpg',
      duracao: '2h 19min',
    ),
    const Filme(
      id: '8',
      titulo: 'Pulp Fiction',
      descricao:
          'As vidas de dois assassinos de aluguel, um boxeador, a esposa de um gângster '
          'e dois assaltantes de lanchonetes se entrelaçam em quatro histórias de '
          'crime e redenção.',
      genero: 'Crime / Drama',
      ano: 1994,
      nota: 8.9,
      imagemUrl: 'https://image.tmdb.org/t/p/w500/d5iIlFn5s0ImszYzBPb8JPIfbXD.jpg',
      duracao: '2h 34min',
    ),
    const Filme(
      id: '9',
      titulo: 'Oppenheimer',
      descricao:
          'A história do físico J. Robert Oppenheimer e seu papel no desenvolvimento '
          'da bomba atômica durante a Segunda Guerra Mundial. Um épico sobre ciência, '
          'poder e consequência moral.',
      genero: 'Drama Histórico / Biografia',
      ano: 2023,
      nota: 8.3,
      imagemUrl: 'https://image.tmdb.org/t/p/w500/8Gxv8gSFCU0XGDykEGv7zR1n2ua.jpg',
      duracao: '3h 00min',
    ),
    const Filme(
      id: '10',
      titulo: 'Duna',
      descricao:
          'O jovem Paul Atreides assume o controle de um planeta desértico e perigoso, '
          'o único fornecedor de uma substância valiosa. Uma odisseia épica de política, '
          'religião e sobrevivência.',
      genero: 'Ficção Científica / Aventura',
      ano: 2021,
      nota: 8.0,
      imagemUrl: 'https://image.tmdb.org/t/p/w500/d5NXSklpcvweasySMovLErrorVn.jpg',
      duracao: '2h 35min',
    ),
  ];

  final List<Filme> _favoritos = [];


  List<Filme> get filmes => List.unmodifiable(_filmes);

  List<Filme> get favoritos => List.unmodifiable(_favoritos);

  int get totalFavoritos => _favoritos.length;


  bool isFavorito(Filme filme) => _favoritos.contains(filme);

  void addFavorito(Filme filme) {
    if (!isFavorito(filme)) {
      _favoritos.add(filme);
      notifyListeners(); 
    }
  }


  void removeFavorito(Filme filme) {
    final removido = _favoritos.remove(filme);
    if (removido) {
      notifyListeners(); 
    }
  }


  void toggleFavorito(Filme filme) {
    if (isFavorito(filme)) {
      removeFavorito(filme);
    } else {
      addFavorito(filme);
    }
  }

  void limparFavoritos() {
    _favoritos.clear();
    notifyListeners();
  }
}
