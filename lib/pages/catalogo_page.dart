import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/filme.dart';
import '../providers/filme_provider.dart';
import 'favoritos_page.dart';


class CatalogoPage extends StatelessWidget {
  const CatalogoPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF141414),
      appBar: _buildAppBar(context),
      body: _buildBody(),
    );
  }


  PreferredSizeWidget _buildAppBar(BuildContext context) {
    return AppBar(
      backgroundColor: const Color(0xFF141414),
      title: Row(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
            decoration: BoxDecoration(
              color: const Color(0xFFE50914),
              borderRadius: BorderRadius.circular(4),
            ),
            child: const Text(
              'CINE',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w900,
                color: Colors.white,
                letterSpacing: 1.5,
              ),
            ),
          ),
          const SizedBox(width: 8),
          const Text(
            'Catálogo',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w300,
              color: Colors.white,
              letterSpacing: 0.5,
            ),
          ),
        ],
      ),
      actions: [

        Consumer<FilmeProvider>(
          builder: (context, provider, _) {
            return Stack(
              alignment: Alignment.center,
              children: [
                IconButton(
                  icon: const Icon(Icons.favorite, color: Color(0xFFE50914)),
                  tooltip: 'Meus Favoritos',
                  onPressed: () => _navegarParaFavoritos(context),
                ),
                if (provider.totalFavoritos > 0)
                  Positioned(
                    top: 6,
                    right: 6,
                    child: Container(
                      padding: const EdgeInsets.all(3),
                      decoration: const BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                      ),
                      constraints: const BoxConstraints(
                        minWidth: 18,
                        minHeight: 18,
                      ),
                      child: Text(
                        '${provider.totalFavoritos}',
                        style: const TextStyle(
                          color: Color(0xFFE50914),
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ),
              ],
            );
          },
        ),
        const SizedBox(width: 8),
      ],
    );
  }


  Widget _buildBody() {
    return Consumer<FilmeProvider>(
      builder: (context, provider, _) {
        final filmes = provider.filmes;
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildCabecalho(filmes.length),
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
                itemCount: filmes.length,
                itemBuilder: (context, index) {
                  return _FilmeCard(filme: filmes[index]);
                },
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _buildCabecalho(int total) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
      child: Text(
        '$total filmes disponíveis',
        style: const TextStyle(
          color: Colors.white54,
          fontSize: 13,
          letterSpacing: 0.3,
        ),
      ),
    );
  }


  void _navegarParaFavoritos(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const FavoritosPage()),
    );
  }
}


class _FilmeCard extends StatelessWidget {
  final Filme filme;

  const _FilmeCard({required this.filme});

  @override
  Widget build(BuildContext context) {
    return Consumer<FilmeProvider>(
      builder: (context, provider, _) {
        final favorito = provider.isFavorito(filme);
        return Container(
          margin: const EdgeInsets.only(bottom: 16),
          decoration: BoxDecoration(
            color: const Color(0xFF1E1E1E),
            borderRadius: BorderRadius.circular(12),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.4),
                blurRadius: 12,
                offset: const Offset(0, 4),
              ),
            ],
            border: Border.all(
              color: favorito
                  ? const Color(0xFFE50914).withOpacity(0.5)
                  : Colors.white.withOpacity(0.05),
              width: 1,
            ),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildPoster(),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildTituloEAno(),
                      const SizedBox(height: 4),
                      _buildMetadados(),
                      const SizedBox(height: 8),
                      _buildDescricao(),
                      const SizedBox(height: 12),
                      _buildBotaoFavorito(context, provider, favorito),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildPoster() {
    return ClipRRect(
      borderRadius: const BorderRadius.only(
        topLeft: Radius.circular(12),
        bottomLeft: Radius.circular(12),
      ),
      child: SizedBox(
        width: 100,
        height: 150,
        child: Image.network(
          filme.imagemUrl,
          fit: BoxFit.cover,
          loadingBuilder: (context, child, progress) {
            if (progress == null) return child;
            return Container(
              color: const Color(0xFF2A2A2A),
              child: const Center(
                child: CircularProgressIndicator(
                  color: Color(0xFFE50914),
                  strokeWidth: 2,
                ),
              ),
            );
          },
          errorBuilder: (context, error, stackTrace) {
            return Container(
              color: const Color(0xFF2A2A2A),
              child: const Icon(
                Icons.movie,
                color: Colors.white24,
                size: 40,
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildTituloEAno() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Text(
            filme.titulo,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 15,
              fontWeight: FontWeight.bold,
              height: 1.3,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildMetadados() {
    return Wrap(
      spacing: 8,
      runSpacing: 4,
      children: [
        _Tag(text: '${filme.ano}', icon: Icons.calendar_today_outlined),
        _Tag(text: filme.duracao, icon: Icons.access_time_outlined),
        _Tag(text: '⭐ ${filme.nota}', icon: null),
        _Tag(text: filme.genero, icon: null),
      ],
    );
  }

  Widget _buildDescricao() {
    return Text(
      filme.descricao,
      maxLines: 3,
      overflow: TextOverflow.ellipsis,
      style: const TextStyle(
        color: Colors.white60,
        fontSize: 12,
        height: 1.5,
      ),
    );
  }

  Widget _buildBotaoFavorito(
    BuildContext context,
    FilmeProvider provider,
    bool favorito,
  ) {
    return SizedBox(
      width: double.infinity,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        decoration: BoxDecoration(
          color: favorito
              ? const Color(0xFFE50914).withOpacity(0.15)
              : Colors.transparent,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color: favorito
                ? const Color(0xFFE50914)
                : Colors.white.withOpacity(0.2),
            width: 1,
          ),
        ),
        child: TextButton.icon(
          onPressed: () => _onToggleFavorito(context, provider, favorito),
          icon: Icon(
            favorito ? Icons.favorite : Icons.favorite_border,
            size: 16,
            color: favorito ? const Color(0xFFE50914) : Colors.white54,
          ),
          label: Text(
            favorito ? 'Remover dos Favoritos' : 'Adicionar aos Favoritos',
            style: TextStyle(
              fontSize: 12,
              color: favorito ? const Color(0xFFE50914) : Colors.white54,
              fontWeight: FontWeight.w600,
            ),
          ),
          style: TextButton.styleFrom(
            padding: const EdgeInsets.symmetric(vertical: 6),
          ),
        ),
      ),
    );
  }

  void _onToggleFavorito(
    BuildContext context,
    FilmeProvider provider,
    bool eraFavorito,
  ) {
    provider.toggleFavorito(filme);
    final mensagem = eraFavorito
        ? '"${filme.titulo}" removido dos favoritos.'
        : '"${filme.titulo}" adicionado aos favoritos!';

    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(mensagem),
          backgroundColor: eraFavorito
              ? const Color(0xFF333333)
              : const Color(0xFFE50914),
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
          duration: const Duration(seconds: 2),
        ),
      );
  }
}

class _Tag extends StatelessWidget {
  final String text;
  final IconData? icon;

  const _Tag({required this.text, required this.icon});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.07),
        borderRadius: BorderRadius.circular(4),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(icon, size: 10, color: Colors.white38),
            const SizedBox(width: 3),
          ],
          Text(
            text,
            style: const TextStyle(
              color: Colors.white54,
              fontSize: 10,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}
