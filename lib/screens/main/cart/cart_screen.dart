import 'package:flutter/material.dart';
import 'package:hellobajar/providers/auth_provider.dart';
import 'package:hellobajar/providers/cart_provider.dart';
import 'package:hellobajar/theme/app_text_styles.dart';
import 'package:hellobajar/widgets/custom_button_widget.dart';
import 'package:hellobajar/widgets/loading_view.dart';
import 'package:hellobajar/widgets/login_required_view.dart';
import 'package:provider/provider.dart';

class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  bool _cartLoaded = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final auth = context.read<AuthProvider>();
    if (auth.isAuthenticated && !_cartLoaded) {
      _cartLoaded = true;
      context.read<CartProvider>().loadCart();
    }
  }

  Future<void> _refresh() async {
    await context.read<CartProvider>().loadCart();
  }

  @override
  Widget build(BuildContext context) {
    return Consumer2<AuthProvider, CartProvider>(
      builder: (context, auth, cart, _) {
        // Not authenticated
        if (!auth.isAuthenticated) {
          return LoginRequiredView(
            title: 'Your Cart is Empty',
            message: 'Sign in to view your shopping cart and manage your items.',
            buttonText: 'Login to Cart',
            icon: Icons.shopping_cart_outlined,
            onLoginPressed: () => Navigator.pushNamedAndRemoveUntil(
              context,
              '/login',
              (_) => false,
            ),
          );
        }

        // Loading
        if (cart.loading) {
          return const Scaffold(body: LoadingView());
        }

        // Error state
        if (cart.error != null) {
          return Scaffold(
            body: Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.error_outline, size: 64, color: Colors.red[400]),
                    const SizedBox(height: 16),
                    Text(
                      'Something went wrong',
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      cart.error!,
                      textAlign: TextAlign.center,
                      style: TextStyle(color: Colors.grey[600]),
                    ),
                    const SizedBox(height: 24),
                    ElevatedButton.icon(
                      onPressed: _refresh,
                      icon: const Icon(Icons.refresh),
                      label: const Text('Retry'),
                    ),
                  ],
                ),
              ),
            ),
          );
        }

        // Empty cart
        if (cart.items.isEmpty) {
          return Scaffold(
            body: Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.shopping_cart, size: 70, color: Colors.grey[400]),
                    const SizedBox(height: 16),
                    Text(
                      'Your Cart is Empty',
                      style: Theme.of(context).textTheme.titleLarge!.copyWith(
                        fontWeight: FontWeight.bold,fontSize: 25,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      "Looks like you hvent't added any items to your cart yet",
                      textAlign: TextAlign.center,
                      style: TextStyle(color: Colors.grey[600],
                      fontSize: 16),
                    ),
                    const SizedBox(height: 24),
                   SizedBox(
                     height: 50,
                     width: 175,
                     child: CustomButton(title: "Start Shopping",
                       onPressed: () => Navigator.pushNamedAndRemoveUntil(
                         context, '/mainshellscreen', (_) => false ) ,

                       color: Colors.deepOrange,),
                   )
                  ],
                ),
              ),
            ),
          );
        }

        // Cart with items
        return Scaffold(
          appBar: AppBar(
            title: const Text('Shopping Cart'),
            elevation: 0,
            backgroundColor: Colors.white,
            foregroundColor: Colors.black,
          ),
          body: RefreshIndicator(
            onRefresh: _refresh,
            child: Column(
              children: [
                Expanded(
                  child: ListView.separated(
                    itemCount: cart.items.length,
                    separatorBuilder: (_, __) => const Divider(height: 1),
                    itemBuilder: (_, i) {
                      final item = cart.items[i];
                      return ListTile(
                        title: Text(item.productName),
                        subtitle: Text(
                          '₹${item.price.toStringAsFixed(2)} x ${item.quantity} = ₹${item.total.toStringAsFixed(2)}',
                        ),
                        trailing: SizedBox(
                          width: 140,
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              IconButton(
                                icon: const Icon(Icons.remove_circle_outline),
                                onPressed: item.quantity > 1
                                    ? () => context
                                        .read<CartProvider>()
                                        .updateItem(item.id, item.quantity - 1)
                                    : null,
                              ),
                              Text('${item.quantity}'),
                              IconButton(
                                icon: const Icon(Icons.add_circle_outline),
                                onPressed: () => context
                                    .read<CartProvider>()
                                    .updateItem(item.id, item.quantity + 1),
                              ),
                              IconButton(
                                icon: const Icon(Icons.delete_outline),
                                onPressed: () =>
                                    context.read<CartProvider>().removeItem(item.id),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    border: Border(
                      top: BorderSide(color: Colors.grey[300]!),
                    ),
                  ),
                  child: Row(
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text('Total Amount'),
                          Text(
                            '₹${cart.total.toStringAsFixed(2)}',
                            style: AppTextStyles.sectionTitle,
                          ),
                        ],
                      ),
                      const Spacer(),
                      ElevatedButton(
                        onPressed: () => _showCheckoutDialog(context),
                        child: const Text('Checkout'),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  void _showCheckoutDialog(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Checkout functionality coming soon')),
    );
  }
}