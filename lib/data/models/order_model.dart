class OrderModel {
  final int id;
  final String orderNumber;
  final String date;
  final double total;
  final String status;

  const OrderModel({
    required this.id,
    required this.orderNumber,
    required this.date,
    required this.total,
    required this.status,
  });

  factory OrderModel.fromJson(Map<String, dynamic> json) {
    return OrderModel(
      id: json['id'] is int ? json['id'] : int.tryParse('${json['id']}') ?? 0,
      orderNumber: json['order_number']?.toString() ?? '#',
      date: json['date']?.toString() ?? '',
      total: (json['total'] is num)
          ? (json['total'] as num).toDouble()
          : double.tryParse('${json['total']}') ?? 0.0,
      status: json['status']?.toString() ?? '',
    );
  }
}


