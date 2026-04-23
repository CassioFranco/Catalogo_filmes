import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/filme.dart';
import '../providers/filme_provider.dart';


class FavoritosPage extends StatelessWidget {
  const FavoritosPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF141414),
      appBar: _buildAppBar(context),
      body: Consumer<FilmeProvider>(
        builder: (context, provider, _) {
          if (provider.favoritos.isEmpty) {
            return _buildEstadoVazio(context);
          }
          return _buildListaFavoritos(context, provider);
        },
      ),
    );
  }


  PreferredSizeWidget _buildAppBar(BuildContext context) {
    return AppBar(
      backgroundColor: const Color(0xFF141414),
      leading: IconButton(
        icon: const Icon(Icons.arrow_back_ios_new, color: Colors.white),
        onPressed: () => Navigator.pop(context),
      ),
      title: Row(
        children: [
          const Icon(Icons.favorite, color: Color(0xFFE50914), size: 20),
          const SizedBox(width: 8),
          const Text(
            'Meus Favoritos',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w300,
              color: Colors.white,
            ),
          ),
        ],
      ),

      actions: [
        Consumer<FilmeProvider>(
          builder: (context, provider, _) {
            if (provider.favoritos.isEmpty) return const SizedBox.shrink();
            return TextButton.icon(
              onPressed: () => _confirmarLimparTodos(context, provider),
              icon: const Icon(Icons.delete_sweep_outlined,
                  color: Colors.white38, size: 18),
              label: const Text(
                'Limpar',
                style: TextStyle(color: Colors.white38, fontSize: 13),
              ),
            );
          },
        ),
        const SizedBox(width: 4),
      ],
    );
  }


  Widget _buildEstadoVazio(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 100,
            height: 100,
            decoration: BoxDecoration(
              color: const Color(0xFFE50914).withOpacity(0.1),
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.favorite_border,
              color: Color(0xFFE50914),
              size: 48,
            ),
          ),
          const SizedBox(height: 24),
          const Text(
            'Nenhum favorito ainda',
            style: TextStyle(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'Explore o catálogo e adicione\nfilmes à sua lista de favoritos.',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Colors.white38,
              fontSize: 14,
              height: 1.5,
            ),
          ),
          const SizedBox(height: 32),
          ElevatedButton.icon(
            onPressed: () => Navigator.pop(context),
            icon: const Icon(Icons.movie_outlined, size: 18),
            label: const Text('Ver Catálogo'),
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFFE50914),
              foregroundColor: Colors.white,
              padding:
                  const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
          ),
        ],
      ),
    );
  }


  Widget _buildListaFavoritos(
      BuildContext context, FilmeProvider provider) {
    final favoritos = provider.favoritos;
    return Column(
      children: [

        _buildResumo(provider),

        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
            itemCount: favoritos.length,
            itemBuilder: (context, index) {
              return _FavoritoCard(filme: favoritos[index]);
            },
          ),
        ),
      ],
    );
  }

  Widget _buildResumo(FilmeProvider provider) {
    return Container(
      margin: const EdgeInsets.fromLTRB(16, 8, 16, 4),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: const Color(0xFFE50914).withOpacity(0.1),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(
          color: const Color(0xFFE50914).withOpacity(0.3),
        ),
      ),
      child: Row(
        children: [
          const Icon(Icons.playlist_play,
              color: Color(0xFFE50914), size: 22),
          const SizedBox(width: 12),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Resumo da lista',
                style: TextStyle(
                  color: Colors.white54,
                  fontSize: 11,
                  letterSpacing: 0.5,
                ),
              ),
              Text(
                '${provider.totalFavoritos} ${provider.totalFavoritos == 1 ? 'filme' : 'filmes'} na lista',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }


  Future<void> _confirmarLimparTodos(
    BuildContext context,
    FilmeProvider provider,
  ) async {
    final confirmar = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: const Color(0xFF1E1E1E),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        title: const Text(
          'Limpar favoritos?',
          style: TextStyle(color: Colors.white),
        ),
        content: const Text(
          'Todos os filmes serão removidos da sua lista de favoritos.',
          style: TextStyle(color: Colors.white60),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Cancelar',
                style: TextStyle(color: Colors.white54)),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(ctx, true),
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFFE50914),
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            child: const Text('Limpar'),
          ),
        ],
      ),
    );

    if (confirmar == true) {
      provider.limparFavoritos();
    }
  }
}


class _FavoritoCard extends StatelessWidget {
  final Filme filme;

  const _FavoritoCard({required this.filme});

  @override
  Widget build(BuildContext context) {
    return Dismissible(
      key: ValueKey(filme.id),
      direction: DismissDirection.endToStart,
      background: _buildFundoDismiss(),
      onDismissed: (_) => _removerComFeedback(context),
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        decoration: BoxDecoration(
          color: const Color(0xFF1E1E1E),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: const Color(0xFFE50914).withOpacity(0.25),
            width: 1,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.3),
              blurRadius: 8,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Row(
          children: [
  
            _buildPoster(),
  
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      filme.titulo,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '${filme.ano} • ${filme.duracao} • ⭐ ${filme.nota}',
                      style: const TextStyle(
                        color: Colors.white38,
                        fontSize: 11,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      filme.genero,
                      style: const TextStyle(
                        color: Color(0xFFE50914),
                        fontSize: 11,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(height: 8),

                    _buildBotaoRemover(context),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPoster() {
    return ClipRRect(
      borderRadius: const BorderRadius.only(
        topLeft: Radius.circular(12),
        bottomLeft: Radius.circular(12),
      ),
      child: SizedBox(
        width: 80,
        height: 120,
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
          errorBuilder: (context, error, stackTrace) => Container(
            color: const Color(0xFF2A2A2A),
            child: const Icon(Icons.movie, color: Colors.white24, size: 32),
          ),
        ),
      ),
    );
  }

  Widget _buildBotaoRemover(BuildContext context) {
    return GestureDetector(
      onTap: () => _removerComFeedback(context),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: const [
          Icon(Icons.remove_circle_outline,
              color: Color(0xFFE50914), size: 14),
          SizedBox(width: 4),
          Text(
            'Remover',
            style: TextStyle(
              color: Color(0xFFE50914),
              fontSize: 12,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFundoDismiss() {
    return Container(
      alignment: Alignment.centerRight,
      padding: const EdgeInsets.only(right: 20),
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: const Color(0xFFE50914).withOpacity(0.2),
        borderRadius: BorderRadius.circular(12),
      ),
      child: const Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.delete_outline, color: Color(0xFFE50914), size: 28),
          SizedBox(height: 4),
          Text(
            'Remover',
            style: TextStyle(
              color: Color(0xFFE50914),
              fontSize: 11,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  void _removerComFeedback(BuildContext context) {
    context.read<FilmeProvider>().removeFavorito(filme);
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text('"${filme.titulo}" removido dos favoritos.'),
          backgroundColor: const Color(0xFF333333),
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
          duration: const Duration(seconds: 2),
        ),
      );
  }
}
