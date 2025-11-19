import 'package:flutter/material.dart';
import 'package:hellobajar/data/models/category_model.dart';
import 'package:hellobajar/providers/product_provider.dart';
import 'package:hellobajar/widgets/loading_view.dart';
import 'package:hellobajar/widgets/product/product_card.dart';
import 'package:provider/provider.dart';

class CategoryProductsScreen extends StatefulWidget {
  const CategoryProductsScreen({super.key});

  @override
  State<CategoryProductsScreen> createState() => _CategoryProductsScreenState();
}

class _CategoryProductsScreenState extends State<CategoryProductsScreen> {
  CategoryModel? _category;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _category = ModalRoute.of(context)?.settings.arguments as CategoryModel?;
    if (_category != null) {
      context.read<ProductProvider>().loadCategoryProducts(_category!.id);
    }
  }

  Future<void> _refresh() async {
    if (_category != null) {
      await context.read<ProductProvider>().loadCategoryProducts(_category!.id);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(_category?.name ?? 'Category')),
      body: Consumer<ProductProvider>(
        builder: (context, productProvider, _) {
          if (productProvider.loading) {
            return const LoadingView();
          }

          return RefreshIndicator(
            onRefresh: _refresh,
            child: GridView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: productProvider.products.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: .72,
                crossAxisSpacing: 8,
                mainAxisSpacing: 8,
              ),
              itemBuilder: (_, i) {
                final p = productProvider.products[i];
                return ProductCard(
                  product: p,
                  onTap: () => Navigator.pushNamed(context, '/product-detail', arguments: p.id),
                );
              },
            ),
          );
        },
      ),
    );
  }
}