import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/product_list_provider.dart';
import '../widgets/product_item_card.dart';
import 'favourites_screen.dart';

class ProductListScreen extends StatefulWidget {
  const ProductListScreen({super.key});

  @override
  State<ProductListScreen> createState() => _ProductListScreenState();
}

class _ProductListScreenState extends State<ProductListScreen> {
  final TextEditingController _searchController = TextEditingController();
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<ProductListProvider>().loadInitial();
    });

    _scrollController.addListener(() {
      if (_scrollController.position.pixels >= _scrollController.position.maxScrollExtent - 200) {
        context.read<ProductListProvider>().loadMore();
      }
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final productProvider = context.watch<ProductListProvider>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Products'),
        actions: [
          IconButton(
            icon: const Icon(Icons.favorite),
            onPressed: () {
              Navigator.of(context).push(MaterialPageRoute(builder: (_) => const FavouritesScreen()));
            },
          ),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: TextField(
                controller: _searchController,
                decoration: InputDecoration(
                  hintText: 'Search products...',
                  prefixIcon: const Icon(Icons.search),
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                ),
                onChanged: (value) {
                  productProvider.setSearchQuery(value);
                },
              ),
            ),
            Expanded(child: _buildBody(productProvider)),
          ],
        ),
      ),
    );
  }

  Widget _buildBody(ProductListProvider provider) {
    if (provider.status == Status.loading && provider.products.isEmpty) {
      return const Center(child: CircularProgressIndicator());
    }

    if (provider.status == Status.error && provider.products.isEmpty) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text('Failed to load products'),
            const SizedBox(height: 8),
            Text(
              provider.errorMessage ?? '',
              textAlign: TextAlign.center,
              style: const TextStyle(color: Colors.red, fontSize: 12),
            ),
            const SizedBox(height: 12),
            ElevatedButton(onPressed: provider.loadInitial, child: const Text('Retry')),
          ],
        ),
      );
    }

    if (provider.products.isEmpty) {
      return const Center(child: Text('No products found'));
    }

    return RefreshIndicator(
      onRefresh: provider.loadInitial,
      child:
          provider.status == Status.loading
              ? Center(child: CircularProgressIndicator())
              : ListView.builder(
                controller: _scrollController,
                itemCount: provider.products.length + 1,
                itemBuilder: (context, index) {
                  if (index == provider.products.length) {
                    if (provider.isLoadingMore) {
                      return const Padding(
                        padding: EdgeInsets.all(16),
                        child: Center(child: CircularProgressIndicator()),
                      );
                    }
                    if (!provider.hasMore) {
                      return const SizedBox.shrink();
                    }
                    return Padding(
                      padding: const EdgeInsets.symmetric(vertical: 8.0),
                      child: Center(child: TextButton(onPressed: provider.loadMore, child: const Text('Load More'))),
                    );
                  }

                  final product = provider.products[index];
                  final user = provider.getUserFor(product);

                  return ProductItemCard(product: product, userName: user?.name ?? 'Unknown User');
                },
              ),
    );
  }
}
