import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../model/product.dart';
import '../providers/favourites_provider.dart';
import '../providers/product_list_provider.dart';
import 'product_detail_screen.dart';

class FavouritesScreen extends StatelessWidget {
  const FavouritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final favouritesProvider = context.watch<FavouritesProvider>();
    final productProvider = context.watch<ProductListProvider>();
    final allProducts = productProvider.products;
    final favIds = favouritesProvider.favouriteIds.toSet();

    final favouriteProducts = allProducts.where((product) => favIds.contains(product.id)).toList();

    return Scaffold(
      appBar: AppBar(title: const Text('Favourite Products')),
      body: SafeArea(
        child:
            favouriteProducts.isEmpty
                ? const Center(
                  child: Text(
                    'No favourites yet.\nMark products as favourite to see them here.',
                    textAlign: TextAlign.center,
                  ),
                )
                : ListView.builder(
                  itemCount: favouriteProducts.length,
                  itemBuilder: (context, index) {
                    final product = favouriteProducts[index];
                    return _FavouriteItem(product: product);
                  },
                ),
      ),
    );
  }
}

class _FavouriteItem extends StatelessWidget {
  final Product product;

  const _FavouriteItem({required this.product});

  @override
  Widget build(BuildContext context) {
    final favouritesProvider = context.watch<FavouritesProvider>();
    final isFav = favouritesProvider.isFavourite(product.id);

    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      child: ListTile(
        onTap: () {
          Navigator.of(context).push(MaterialPageRoute(builder: (_) => ProductDetailScreen(productId: product.id)));
        },
        leading: ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: CachedNetworkImage(
            imageUrl: 'https://picsum.photos/seed/fav_${product.id}/60/60',
            width: 60,
            height: 60,
            fit: BoxFit.cover,
          ),
        ),
        title: Text(product.title, maxLines: 1, overflow: TextOverflow.ellipsis),
        subtitle: Text(product.body, maxLines: 2, overflow: TextOverflow.ellipsis),
        trailing: IconButton(
          icon: Icon(isFav ? Icons.favorite : Icons.favorite_border, color: isFav ? Colors.red : null),
          onPressed: () {
            favouritesProvider.toggleFavourite(product.id);
          },
        ),
      ),
    );
  }
}
