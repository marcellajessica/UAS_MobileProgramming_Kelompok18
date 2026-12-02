
import 'package:flutter/material.dart';
import 'data.dart';
import 'komponen.dart';
import 'database_helper.dart';

class OrderHistoryPage extends StatefulWidget {
  const OrderHistoryPage({super.key});

  @override
  State<OrderHistoryPage> createState() => _OrderHistoryPageState();
}

class _OrderHistoryPageState extends State<OrderHistoryPage> {
  List<Map<String, dynamic>> orderHistory = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    loadOrderHistory();
  }

  Future<void> loadOrderHistory() async {
    if (currentUserEmail.isEmpty) {
      if (mounted) {
        setState(() {
          isLoading = false;
        });
      }
      return;
    }

    try {
      final savedOrders =
          await DatabaseHelper.instance.getOrders(currentUserEmail);

      List<Map<String, dynamic>> loadedOrders = [];

      for (final order in savedOrders) {
        final orderId = (order['id'] as num).toInt();

        final items =
            await DatabaseHelper.instance.getOrderItems(orderId);

        String summary = '';

        for (final item in items) {
          final quantity =
              (item['quantity'] as num?)?.toInt() ?? 0;

          final foodName = item['food_name'] as String? ?? '';
          final note = item['note'] as String? ?? '';

          final extraTopping =
              (item['extra_topping'] as num?)?.toInt() ?? 0;

          summary += '$quantity x $foodName';

          if (extraTopping == 1) {
            summary += ' (+ Extra Topping)';
          }

          if (note.isNotEmpty && note != 'No notes') {
            summary += '\nNote: $note';
          }

          summary += '\n';
        }

        loadedOrders.add({
          'id': orderId,
          'order_number': order['order_number'] ?? '',
          'order_type': order['order_type'] ?? '',
          'delivery_status': order['delivery_status'] ?? '',
          'payment_status': order['payment_status'] ?? '',
          'total': order['total'] ?? 0,
          'summary': summary,
          'created_at': order['created_at'] ?? '',
        });
      }

      if (!mounted) return;

      setState(() {
        orderHistory = loadedOrders;
        isLoading = false;
      });
    } catch (error) {
      debugPrint('Gagal mengambil order history: $error');

      if (!mounted) return;

      setState(() {
        isLoading = false;
      });
    }
  }

  Widget historyTile(Map<String, dynamic> order) {
    final String number =
        order['order_number'] as String? ?? '';

    final String items =
        order['summary'] as String? ?? '';

    final int total =
        (order['total'] as num?)?.toInt() ?? 0;

    final String payStatus =
        order['payment_status'] as String? ?? '';

    final String delivStatus =
        order['delivery_status'] as String? ?? '';

    final String orderType =
        order['order_type'] as String? ?? '';

    final bool isPaid = payStatus.toUpperCase() == 'PAID';

    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFFFFAFC),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: pinkPastel),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  number,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    color: textDark,
                    fontSize: 15,
                  ),
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: isPaid
                      ? const Color(0xFFE3F7EC)
                      : const Color(0xFFFFEBEE),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text(
                  payStatus,
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.bold,
                    color: isPaid ? successGreen : Colors.redAccent,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            '$orderType • $delivStatus',
            style: const TextStyle(
              fontSize: 12,
              color: roseDark,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            items.isEmpty ? 'No order details available.' : items,
            style: const TextStyle(
              fontSize: 13,
              height: 1.5,
              color: textSoft,
            ),
          ),
          const Divider(height: 22),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Total',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: textDark,
                ),
              ),
              Text(
                formatRupiah(total),
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                  color: roseMain,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return MainScaffold(
      currentIndex: 3,
      body: SingleChildScrollView(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 800),
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      IconButton(
                        onPressed: () {
                          Navigator.pop(context);
                        },
                        icon: const Icon(
                          Icons.arrow_back_rounded,
                          color: roseMain,
                        ),
                      ),
                      const Expanded(
                        child: Text(
                          'Order History',
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: textDark,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),

                  if (isLoading)
                    const Center(
                      child: Padding(
                        padding: EdgeInsets.all(30),
                        child: CircularProgressIndicator(
                          color: roseMain,
                        ),
                      ),
                    ),

                  if (!isLoading && orderHistory.isEmpty)
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(28),
                      decoration: cardBox(),
                      child: const Column(
                        children: [
                          Icon(
                            Icons.receipt_long_rounded,
                            size: 48,
                            color: roseMain,
                          ),
                          SizedBox(height: 12),
                          Text(
                            'No Order History Yet',
                            style: TextStyle(
                              fontSize: 17,
                              fontWeight: FontWeight.bold,
                              color: textDark,
                            ),
                          ),
                          SizedBox(height: 6),
                          Text(
                            'Your completed orders will appear here.',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 13,
                              color: textSoft,
                            ),
                          ),
                        ],
                      ),
                    ),

                  if (!isLoading && orderHistory.isNotEmpty)
                    for (final order in orderHistory)
                      historyTile(order),

                  const SizedBox(height: 30),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
