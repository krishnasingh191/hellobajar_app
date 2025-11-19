import 'package:flutter/material.dart';
import 'package:hellobajar/data/models/product_model.dart';
import 'package:hellobajar/providers/product_provider.dart';
import 'package:hellobajar/widgets/loading_view.dart';
import 'package:hellobajar/widgets/product/product_card.dart';
import 'package:provider/provider.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final _categoryCtrl = TextEditingController();
  // final _brandCtrl = TextEditingController();
  final _minCtrl = TextEditingController();
  final _maxCtrl = TextEditingController();

  @override
  void dispose() {
    _categoryCtrl.dispose();
    // _brandCtrl.dispose();
    _minCtrl.dispose();
    _maxCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<ProductProvider>();
    return Scaffold(
      appBar: AppBar(
        title: const Text('Search'),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _categoryCtrl,
                    decoration: const InputDecoration(hintText: 'Category name'),
                  ),
                ),
                const SizedBox(width: 8),
                // Expanded(
                //   child: TextField(
                //     controller: _brandCtrl,
                //     decoration: const InputDecoration(hintText: 'Brand name'),
                //   ),
                // ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _minCtrl,
                    decoration: const InputDecoration(hintText: 'Min price'),
                    keyboardType: TextInputType.number,
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: TextField(
                    controller: _maxCtrl,
                    decoration: const InputDecoration(hintText: 'Max price'),
                    keyboardType: TextInputType.number,
                  ),
                ),
                const SizedBox(width: 8),
                // ElevatedButton(
                //   onPressed: provider.loading
                //       ? null
                //       : () {
                //           final min = double.tryParse(_minCtrl.text);
                //           final max = double.tryParse(_maxCtrl.text);
                //           context.read<ProductProvider>().search(
                //                 categoryName: _categoryCtrl.text.trim().isEmpty ? null : _categoryCtrl.text.trim(),
                //                 brandName: _brandCtrl.text.trim().isEmpty ? null : _brandCtrl.text.trim(),
                //                 minPrice: min,
                //                 maxPrice: max,
                //               );
                //         },
                //   child: const Text('Go'),
                // ),
              ],
            ),
          ),
          const SizedBox(height: 8),
          Expanded(
            child: provider.loading
                ? const LoadingView()
                : _Results(products: provider.products),
          ),
        ],
      ),
    );
  }
}

class _Results extends StatelessWidget {
  final List<ProductModel> products;
  const _Results({required this.products});

  @override
  Widget build(BuildContext context) {
    if (products.isEmpty) {
      return const Center(child: Text('No results'));
    }
    return GridView.builder(
      padding: const EdgeInsets.all(12),
      itemCount: products.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: .72,
        crossAxisSpacing: 8,
        mainAxisSpacing: 8,
      ),
      itemBuilder: (_, i) {
        final p = products[i];
        return ProductCard(
          product: p,
          onTap: () => Navigator.pushNamed(context, '/product-detail', arguments: p.id),
        );
      },
    );
  }
}


