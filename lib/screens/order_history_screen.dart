import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:google_fonts/google_fonts.dart';
import '../config.dart';
import '../user_service.dart';

class OrderHistoryScreen extends StatefulWidget {
  const OrderHistoryScreen({super.key});

  @override
  State<OrderHistoryScreen> createState() => _OrderHistoryScreenState();
}

class _OrderHistoryScreenState extends State<OrderHistoryScreen> {
  List<dynamic> _orders = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _fetchOrders();
  }

  Future<void> _fetchOrders() async {
    final user = UserService();
    if (user.id == null) {
       setState(() => _isLoading = false);
       return;
    }

    try {
      final response = await http.get(Uri.parse('${Config.getOrdersUrl}?user_id=${user.id}'));
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        if (mounted) {
          setState(() {
            if (data['status'] == 'success') {
              _orders = data['orders'];
            } else {
              _orders = [];
            }
            _isLoading = false;
          });
        }
      }
    } catch (e) {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Order History', style: GoogleFonts.poppins(fontWeight: FontWeight.bold)),
      ),
      body: _isLoading 
        ? const Center(child: CircularProgressIndicator())
        : _orders.isEmpty 
          ? const Center(child: Text('No orders found.'))
          : ListView.separated(
              padding: const EdgeInsets.all(16),
              itemCount: _orders.length,
              separatorBuilder: (context, index) => const SizedBox(height: 12),
              itemBuilder: (context, index) {
                final order = _orders[index];
                final items = order['items'] as List<dynamic>? ?? [];
                
                return Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 4)],
                  ),
                  child: ExpansionTile(
                    leading: Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(color: Colors.blue[50], borderRadius: BorderRadius.circular(8)),
                      child: const Icon(Icons.receipt_long, color: Colors.blue),
                    ),
                    title: Text('Order #${order['id']}', style: const TextStyle(fontWeight: FontWeight.bold)),
                    subtitle: Text(order['created_at'] ?? ''),
                    trailing: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text('\$${order['total_amount']}', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: Colors.deepOrange)),
                        Text(order['status'] ?? 'Pending', style: TextStyle(color: Colors.grey[600], fontSize: 12)),
                      ],
                    ),
                    children: [
                      if (items.isEmpty)
                        const Padding(padding: EdgeInsets.all(16.0), child: Text("No items details"))
                      else
                        ...items.map((item) => ListTile(
                          title: Text(item['name'] ?? 'Unknown Item'),
                          trailing: Text('${item['quantity']}x \$${item['price']}'),
                        )).toList()
                    ],
                  ),
                );
              },
            ),
    );
  }
}
