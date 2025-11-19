import 'package:flutter/material.dart';
import 'package:hellobajar/providers/order_provider.dart';
import 'package:hellobajar/theme/app_text_styles.dart';
import 'package:hellobajar/widgets/loading_view.dart';
import 'package:provider/provider.dart';

class OrderDetailScreen extends StatefulWidget {
  const OrderDetailScreen({super.key});

  @override
  State<OrderDetailScreen> createState() => _OrderDetailScreenState();
}

class _OrderDetailScreenState extends State<OrderDetailScreen> {
  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final id = ModalRoute.of(context)?.settings.arguments as int?;
    if (id != null) {
      context.read<OrderProvider>().loadOrderDetail(id);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Order Detail')),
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
                    onPressed: () => Navigator.pop(context),
                    child: const Text('Go Back'),
                  ),
                ],
              ),
            );
          }

          final order = orderProvider.orderDetail;
          if (order == null) {
            return const Center(child: Text('Not found'));
          }

          return Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Order: ${order.orderNumber}', style: AppTextStyles.sectionTitle),
                const SizedBox(height: 8),
                Text('Date: ${order.date}'),
                Text('Total: ₹${order.total.toStringAsFixed(2)}'),
                Text('Status: ${order.status}'),
              ],
            ),
          );
        },
      ),
    );
  }
}