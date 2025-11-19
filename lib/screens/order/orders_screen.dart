import 'package:flutter/material.dart';
import 'package:hellobajar/providers/order_provider.dart';
import 'package:hellobajar/theme/app_text_styles.dart';
import 'package:hellobajar/widgets/loading_view.dart';
import 'package:provider/provider.dart';

class OrdersScreen extends StatefulWidget {
  const OrdersScreen({super.key});

  @override
  State<OrdersScreen> createState() => _OrdersScreenState();
}

class _OrdersScreenState extends State<OrdersScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<OrderProvider>().loadOrders();
    });
  }

  Future<void> _refresh() async {
    await context.read<OrderProvider>().loadOrders();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('My Orders')),
      body: Consumer<OrderProvider>(
        builder: (context, orderProvider, _) {
          if (orderProvider.loading) {
            return const LoadingView();
          }

          if (orderProvider.error != null) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(orderProvider.error!, style: AppTextStyles.body),
                  const SizedBox(height: 12),
                  ElevatedButton(
                    onPressed: _refresh,
                    child: const Text('Retry'),
                  ),
                ],
              ),
            );
          }

          if (orderProvider.orders.isEmpty) {
            return const Center(child: Text('No orders'));
          }

          return RefreshIndicator(
            onRefresh: _refresh,
            child: ListView.separated(
              itemCount: orderProvider.orders.length,
              separatorBuilder: (_, __) => const Divider(height: 1),
              itemBuilder: (_, i) {
                final o = orderProvider.orders[i];
                return ListTile(
                  title: Text(o.orderNumber, style: AppTextStyles.sectionTitle),
                  subtitle: Text('${o.date} • ₹${o.total.toStringAsFixed(2)}'),
                  trailing: Text(o.status),
                  onTap: () => Navigator.pushNamed(context, '/order-detail', arguments: o.id),
                );
              },
            ),
          );
        },
      ),
    );
  }
}