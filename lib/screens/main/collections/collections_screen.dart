import 'package:flutter/material.dart';
import 'package:hellobajar/providers/product_provider.dart';
import 'package:hellobajar/theme/app_text_styles.dart';
import 'package:hellobajar/widgets/loading_view.dart';
import 'package:hellobajar/widgets/product/product_card.dart';
import 'package:provider/provider.dart';

class CollectionsScreen extends StatefulWidget {
  const CollectionsScreen({super.key});

  @override
  State<CollectionsScreen> createState() => _CollectionsScreenState();
}

class _CollectionsScreenState extends State<CollectionsScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<ProductProvider>().loadAllCollections();
    });
  }

  Future<void> _refresh() async {
    await context.read<ProductProvider>().loadAllCollections();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: Consumer<ProductProvider>(
          builder: (context, productProvider, _) {
            if (productProvider.loading) {
              return const LoadingView();
            }
      
            if (productProvider.error != null) {
              return Padding(
                padding: const EdgeInsets.all(4.0),
                child: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(productProvider.error!, style: AppTextStyles.body),
                      const SizedBox(height: 12),
                      ElevatedButton(
                        onPressed: _refresh,
                        child: const Text('Retry'),
                      ),
                    ],
                  ),
                ),
              );
            }
      
            if (productProvider.products.isEmpty) {
              return const Center(child: Text('No products'));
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
      ),
    );
  }
}