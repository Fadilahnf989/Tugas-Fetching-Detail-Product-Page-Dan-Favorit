import 'package:app_fadilah/components/category_filter_component.dart';
import 'package:app_fadilah/components/favorite_component.dart';
import 'package:app_fadilah/components/product_card_component.dart';
import 'package:app_fadilah/providers/product_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  void initState() {
    super.initState();

    Future.microtask(() {
      if (mounted) {
        context.read<ProductProvider>().fetchProducts('all');
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Product Catalog"),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        actions: const [
          FavoriteComponent(),
        ],
      ),
      body: Consumer<ProductProvider>(
        builder: (context, productProvider, _) {
          return Column(
            children: [
              const CategoryFilterComponent(),
              Expanded(
                child: _buildContent(productProvider),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildContent(ProductProvider provider) {
    if (provider.isLoading) {
      return const Center(
        child: CircularProgressIndicator(),
      );
    }

    if (provider.products.isEmpty) {
      return const Center(
        child: Text(
          "Data Product Kosong",
          style: TextStyle(fontSize: 18),
        ),
      );
    }

    return LayoutBuilder(
      builder: (context, constraints) {
        int columnCount = 2;

        if (constraints.maxWidth > 900) {
          columnCount = 4;
        } else if (constraints.maxWidth > 600) {
          columnCount = 3;
        }

        return GridView.builder(
          padding: const EdgeInsets.all(12),
          itemCount: provider.products.length,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: columnCount,
            childAspectRatio: 0.72,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
          ),
          itemBuilder: (context, index) {
            return ProductCardComponent(
              product: provider.products[index],
            );
          },
        );
      },
    );
  }
}