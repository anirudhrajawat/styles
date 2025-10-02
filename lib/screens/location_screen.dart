import 'package:flutter/material.dart';
import 'package:myapp/models/order.dart';

class LocationScreen extends StatefulWidget {
  const LocationScreen({super.key});

  @override
  State<LocationScreen> createState() => _LocationScreenState();
}

class _LocationScreenState extends State<LocationScreen> {
  final List<Order> _orders = [
    Order(
      id: '001',
      materialName: 'Denim Scraps',
      quantity: 10,
      status: 'Pending',
      orderDate: DateTime.now().subtract(const Duration(days: 2)),
    ),
    Order(
      id: '002',
      materialName: 'Wool Yarn Waste',
      quantity: 5,
      status: 'Delivered',
      orderDate: DateTime.now().subtract(const Duration(days: 7)),
    ),
  ];

  final TextEditingController _materialNameController = TextEditingController();
  final TextEditingController _quantityController = TextEditingController();

  void _placeOrder() {
    if (_materialNameController.text.isEmpty || _quantityController.text.isEmpty) {
      return;
    }

    final newOrder = Order(
      id: (_orders.length + 1).toString(),
      materialName: _materialNameController.text,
      quantity: int.parse(_quantityController.text),
      status: 'Pending',
      orderDate: DateTime.now(),
    );

    setState(() {
      _orders.add(newOrder);
      _materialNameController.clear();
      _quantityController.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        image: DecorationImage(
          image: AssetImage('asset/figma.jpg'),
          fit: BoxFit.cover,
        ),
      ),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          title: const Text('Orders'),
          backgroundColor: Colors.transparent,
          elevation: 0,
        ),
        body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Place New Order',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16.0),
            TextField(
              controller: _materialNameController,
              decoration: const InputDecoration(
                labelText: 'Material Name',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16.0),
            TextField(
              controller: _quantityController,
              decoration: const InputDecoration(
                labelText: 'Quantity',
                border: OutlineInputBorder(),
              ),
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: 16.0),
            ElevatedButton(
              onPressed: _placeOrder,
              child: const Text('Place Order'),
            ),
            const SizedBox(height: 32.0),
            const Text(
              'Existing Orders',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16.0),
            Expanded(
              child: ListView.builder(
                itemCount: _orders.length,
                itemBuilder: (context, index) {
                  final order = _orders[index];
                  return Card(
                    margin: const EdgeInsets.symmetric(vertical: 8.0),
                    child: ListTile(
                      title: Text(order.materialName),
                      subtitle: Text('Quantity: ${order.quantity} | Status: ${order.status}'),
                      trailing: Text(
                        '${order.orderDate.day}/${order.orderDate.month}/${order.orderDate.year}',
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
     ),
    );
  }
}
