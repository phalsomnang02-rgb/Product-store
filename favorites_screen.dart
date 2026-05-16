import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'favorites_logic.dart';
import 'product_model.dart';
import 'detail_screen.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Favorites")),
      body: _buildBody(context),
    );
  }

  Widget _buildBody(BuildContext context) {
    final favorites = context.watch<FavoritesLogic>().favorites;

    if (favorites.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.favorite_border, size: 80, color: Colors.grey.shade400),
            const SizedBox(height: 16),
            Text(
              "No favorites yet",
              style: TextStyle(fontSize: 18, color: Colors.grey.shade600),
            ),
            const SizedBox(height: 8),
            Text(
              "Tap the heart icon on products to add them here",
              style: TextStyle(color: Colors.grey.shade500),
            ),
          ],
        ),
      );
    }

    return ListView.builder(
      physics: const BouncingScrollPhysics(),
      itemCount: favorites.length,
      itemBuilder: (context, index) {
        final item = favorites[index];
        return _buildFavoriteTile(context, item);
      },
    );
  }

  Widget _buildFavoriteTile(BuildContext context, Product item) {
    return Dismissible(
      key: Key(item.id.toString()),
      direction: DismissDirection.endToStart,
      background: Container(
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.only(right: 20),
        color: Colors.red,
        child: const Icon(Icons.delete, color: Colors.white),
      ),
      onDismissed: (_) {
        context.read<FavoritesLogic>().removeFavorite(item.id);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text("${item.title} removed from favorites"),
            action: SnackBarAction(
              label: "UNDO",
              onPressed: () {
                context.read<FavoritesLogic>().toggleFavorite(item);
              },
            ),
          ),
        );
      },
      child: Card(
        margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
        child: ListTile(
          leading: ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: CachedNetworkImage(
              imageUrl: item.thumbnail,
              width: 56,
              height: 56,
              fit: BoxFit.cover,
              placeholder: (_, __) =>
                  Container(width: 56, height: 56, color: Colors.grey),
              errorWidget: (_, __, ___) =>
                  Container(width: 56, height: 56, color: Colors.grey.shade800),
            ),
          ),
          title: Text(item.title, maxLines: 1, overflow: TextOverflow.ellipsis),
          subtitle: Text(
            item.brand ?? 'Unknown brand',
            style: const TextStyle(
              color: Colors.pink,
              fontWeight: FontWeight.bold,
            ),
          ),
          trailing: IconButton(
            icon: const Icon(Icons.favorite, color: Colors.red),
            onPressed: () {
              context.read<FavoritesLogic>().toggleFavorite(item);
            },
          ),
          onTap: () {
            Navigator.of(
              context,
            ).push(MaterialPageRoute(builder: (context) => DetailScreen(item)));
          },
        ),
      ),
    );
  }
}
