import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:hellobajar/core/utils/image_helper.dart';
import 'package:hellobajar/providers/auth_provider.dart';
import 'package:hellobajar/providers/cart_provider.dart';
import 'package:hellobajar/providers/product_provider.dart';
import 'package:hellobajar/theme/app_text_styles.dart';
import 'package:hellobajar/widgets/custom_button_widget.dart';
import 'package:hellobajar/widgets/loading_view.dart';
import 'package:provider/provider.dart';

class ProductDetailScreen extends StatefulWidget {
  const ProductDetailScreen({super.key});

  @override
  State<ProductDetailScreen> createState() => _ProductDetailScreenState();
}

class _ProductDetailScreenState extends State<ProductDetailScreen> {
  int quantity = 1;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final id = ModalRoute.of(context)?.settings.arguments as int?;
    if (id != null) {
      context.read<ProductProvider>().loadProductDetails(id);
    }
  }

  Future<void> _addToCart(int productId) async {
    final auth = context.read<AuthProvider>();
    if (!auth.isAuthenticated) {
      final result = await Navigator.pushNamed(context, '/login');
      if (result != true) return;
    }
    final ok = await context.read<CartProvider>().addItem(productId, quantity);
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(ok ? 'Added to cart' : 'Failed to add to cart')),
    );
  }

  @override
  Widget build(BuildContext context) {
    final h = MediaQuery.of(context).size.height;
    final w = MediaQuery.of(context).size.width;
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Product',
          style: TextStyle(
            fontSize: 25,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: Consumer<ProductProvider>(
        builder: (context, productProvider, _) {
          if (productProvider.loading) {
            return const LoadingView();
          }

          final p = productProvider.product;
          if (p == null) {
            return const Center(child: Text('Not found'));
          }

          return SingleChildScrollView(
            child: Padding( padding: EdgeInsets.only(left: h * 0.01, right: h * 0.01),
              child: Column(
                children: [
                  Container(
                    height: h * 0.3,
                    width: h* 0.5,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: Colors.grey.shade200)
                    ),
                    child: CachedNetworkImage(
                      imageUrl: ImageHelper.getFullImageUrl(p.mainImage),
                      height: h * 0.35,
                      fit: BoxFit.cover,
                    ),
                  ),

                  Padding(
                    padding: EdgeInsets.all(w * 0.04),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(p.name, style: AppTextStyles.sectionTitle),
                        SizedBox(height: h * 0.01),

                        Row(
                          children: [
                            Icon(Icons.store_mall_directory, size: w * 0.06),
                            SizedBox(width: w * 0.01),
                            Text(
                              "Hello Bajar",
                              style: TextStyle(
                                color: Colors.grey[600],
                                fontSize: w * 0.04,
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: h * 0.01),
                        Divider(),

                        Row(
                          children: [
                            Row(
                              children: [
                                Icon(Icons.star, color: Colors.grey),
                                Icon(Icons.star, color: Colors.grey),
                                Icon(Icons.star, color: Colors.grey),
                                Icon(Icons.star, color: Colors.grey),
                                Icon(Icons.star, color: Colors.grey),
                                Text(
                                  "(0 reviews)",
                                  style: TextStyle(fontSize: 18),
                                ),
                              ],
                            ),
                            Expanded(
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.end,
                                children: [
                                  Icon(Icons.remove_red_eye, color: Colors.grey),
                                  Text(
                                    " 8 views",
                                    style: TextStyle(
                                      fontSize: 15,
                                      color: Colors.grey[700],
                                    ),
                                  )
                                ],
                              ),
                            )
                          ],
                        ),

                        Divider(),

                        Text(
                          '₹${p.price.toStringAsFixed(2)}',
                          style: AppTextStyles.price,
                        ),

                        SizedBox(height: h * 0.015),

                        Container(
                          width: h * 0.2,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(w * 5),
                            color: Colors.green[50],
                          ),
                          child: Row(
                            children: [
                              Icon(Icons.check_circle, color: Colors.green),
                              Text(
                                " In Stock - 7 units",
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: Colors.green,
                                ),
                              ),
                            ],
                          ),
                        ),

                        SizedBox(height: h * 0.01),

                        Row(
                          children: [
                            Text(
                              "Quantity",
                              style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 15
                              ),
                            ),

                            IconButton(
                              onPressed: () => setState(
                                      () => quantity = quantity > 1 ? quantity - 1 : 1),
                              icon: Icon(Icons.remove_circle_outline, size: w * 0.075),
                            ),

                            Text(
                              '$quantity',
                              style: TextStyle(fontSize: w * 0.05),
                            ),

                            IconButton(
                              onPressed: () => setState(() => quantity += 1),
                              icon: Icon(Icons.add_circle_outline, size: w * 0.075),
                            ),

                            const Spacer(),
                          ],
                        ),
                        CustomButton(title: "Add to Cart", onPressed: () => _addToCart(p.id),
                        color: Colors.deepOrange,
                        ),
                        SizedBox(height: h * 0.05,),
                        Container(
                          width: w * double.infinity,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(12),
                            boxShadow:[BoxShadow(
                              color: Colors.grey,
                              blurRadius: 1,
                            )]
                          ),
                          child:Padding(padding: EdgeInsets.all(5.0),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text("Description",style: TextStyle(
                                  fontSize: 20.0,
                                  fontWeight: FontWeight.bold,
                                ),),
                                if (p.description != null && p.description!.isNotEmpty)
                                  Text(
                                    p.description!,
                                    style: TextStyle(fontSize: w * 0.04),
                                  ),
                              ],
                            ),
                          ),
                        ),


                        SizedBox(height: h * 0.02),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );

        },
      ),
    );
  }
}
