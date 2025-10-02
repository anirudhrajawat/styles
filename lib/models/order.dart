class Order {
  final String id;
  final String materialName;
  final int quantity;
  final String status; // e.g., 'Pending', 'Shipped', 'Delivered'
  final DateTime orderDate;

  Order({
    required this.id,
    required this.materialName,
    required this.quantity,
    required this.status,
    required this.orderDate,
  });
}
