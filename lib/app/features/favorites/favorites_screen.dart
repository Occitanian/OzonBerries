import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../../di/di.dart';
import '../../../domain/models/content/content.dart';
import 'bloc/favorites_bloc.dart';

class FavoritesScreen extends StatefulWidget {
  const FavoritesScreen({super.key});

  @override
  State<FavoritesScreen> createState() => _FavoritesScreenState();
}

class _FavoritesScreenState extends State<FavoritesScreen> {
  final _favoritesBloc = getIt<FavoritesBloc>();

  @override
  void initState() {
    super.initState();
    _favoritesBloc.add(const FavoritesRequested());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Избранное')),
      body: BlocBuilder<FavoritesBloc, FavoritesState>(
        bloc: _favoritesBloc,
        builder: (context, state) {
          return switch (state) {
            FavoritesInitial() || FavoritesLoading() =>
              const Center(child: CircularProgressIndicator()),
            FavoritesLoaded(:final items) => items.isEmpty
                ? const Center(child: Text('В избранном пока ничего нет.'))
                : ListView.separated(
                    padding: const EdgeInsets.all(16),
                    itemCount: items.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 8),
                    itemBuilder: (context, index) =>
                        _FavoriteTile(content: items[index]),
                  ),
            FavoritesFailure(:final message) => Center(
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text('Не удалось загрузить избранное: $message'),
                      const SizedBox(height: 12),
                      FilledButton(
                        onPressed: () =>
                            _favoritesBloc.add(const FavoritesRequested()),
                        child: const Text('Повторить'),
                      ),
                    ],
                  ),
                ),
              ),
          };
        },
      ),
    );
  }
}

class _FavoriteTile extends StatelessWidget {
  const _FavoriteTile({required this.content});

  final Content content;

  @override
  Widget build(BuildContext context) {
    final isNetworkImage = content.image.startsWith('http');
    final image = isNetworkImage
        ? Image.network(content.image, fit: BoxFit.cover)
        : Image.asset(content.image, fit: BoxFit.cover);

    return Card(
      child: ListTile(
        leading: ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: SizedBox(
            width: 56,
            height: 56,
            child: image,
          ),
        ),
        title: Text(content.title),
        subtitle: Text(
          content.id < 0 ? 'Питомец ищет дом' : '\$${content.price}',
        ),
        onTap: () => context.push('/content/${content.id}', extra: content),
        trailing: IconButton(
          tooltip: 'Удалить из избранного',
          onPressed: () => getIt<FavoritesBloc>().add(
            FavoriteRemoved(content.id),
          ),
          icon: const Icon(Icons.favorite, color: Colors.red),
        ),
      ),
    );
  }
}
