
import 'package:flutter/material.dart';
import 'data.dart';
import 'komponen.dart';
import 'notifikasi.dart';
import 'pembayaran_page.dart';

class CheckoutPage extends StatefulWidget {
  const CheckoutPage({super.key});

  @override
  State<CheckoutPage> createState() => _CheckoutPageState();
}

class _CheckoutPageState extends State<CheckoutPage> {
  bool showLocationError = false;

  Widget diningOptionCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: cardBox(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Table Information',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: textDark,
            ),
          ),
          const Text(
            'Enter your table number to place your order.',
            style: TextStyle(fontSize: 13, color: textSoft),
          ),
          const SizedBox(height: 18),
          const Text(
            'Table Number',
            style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.bold,
              color: textDark,
            ),
          ),
          const SizedBox(height: 8),
          TextField(
            keyboardType: TextInputType.number,
            onChanged: (value) {
              setState(() {
                tableInput = value;
                showLocationError = false;
              });
            },
            decoration: InputDecoration(
              hintText: 'Enter your table number (e.g. 12)',
              hintStyle: const TextStyle(color: textSoft),
              prefixIcon: const Icon(
                Icons.table_restaurant_rounded,
                color: roseMain,
              ),
              filled: true,
              fillColor: Colors.white,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
                borderSide: const BorderSide(
                  color: pinkPastel,
                  width: 2,
                ),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
                borderSide: const BorderSide(
                  color: pinkPastel,
                  width: 2,
                ),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
                borderSide: const BorderSide(
                  color: roseMain,
                  width: 2,
                ),
              ),
            ),
          ),
          if (showLocationError)
            const Padding(
              padding: EdgeInsets.only(top: 10),
              child: Text(
                'Please enter your table number first',
                style: TextStyle(
                  color: roseMain,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget paymentTile(
    String method,
    String title,
    String subtitle,
    IconData icon,
  ) {
    final bool selected = paymentMethod == method;

    return GestureDetector(
      onTap: () {
        setState(() {
          paymentMethod = method;
        });
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: selected ? pinkSoft : Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: selected ? roseMain : pinkPastel,
            width: 2,
          ),
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: const BoxDecoration(
                color: pinkSoft,
                shape: BoxShape.circle,
              ),
              child: Icon(icon, color: roseMain),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                      color: textDark,
                    ),
                  ),
                  Text(
                    subtitle,
                    style: const TextStyle(
                      fontSize: 12,
                      color: textSoft,
                    ),
                  ),
                ],
              ),
            ),
            Icon(
              selected
                  ? Icons.radio_button_checked
                  : Icons.radio_button_unchecked,
              color: roseMain,
            ),
          ],
        ),
      ),
    );
  }

  Widget paymentCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: cardBox(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Payment Method',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: textDark,
            ),
          ),
          const SizedBox(height: 14),
          paymentTile(
            'QRIS',
            'QRIS (Instant Paid)',
            'Scan and pay with any e-wallet',
            Icons.qr_code_2_rounded,
          ),
          paymentTile(
            'Pay at Cashier',
            'Pay at Cashier',
            'Pay in cash or card at the counter',
            Icons.point_of_sale_rounded,
          ),
        ],
      ),
    );
  }

  Widget summaryCard() {
    final int subtotal = subtotalPrice();
    final int discount = promoDiscount();

    int grandTotal = subtotal - discount;

    if (grandTotal < 0) grandTotal = 0;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: cardBox(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Order Summary',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: textDark,
            ),
          ),
          const SizedBox(height: 14),

          for (int i = 1; i <= 20; i++)
            if (qtyOf(i) > 0)
              orderLine(
                name: foodNameOf(i),
                variant: toppingOf(i)
                    ? '+ Extra Sweet Cream'
                    : '',
                quantity: qtyOf(i),
                price: unitPriceWithTopping(i),
                note: noteOf(i),
              ),

          const Divider(height: 24),

          priceRow('Subtotal', formatRupiah(subtotal)),

          if (discount > 0)
            priceRow(
              'Promo ($activePromoCode)',
              '- ${formatRupiah(discount)}',
              valueColor: successGreen,
            ),

          const Divider(height: 24),

          priceRow(
            'Total',
            formatRupiah(grandTotal),
            big: true,
          ),

          const SizedBox(height: 18),

          pinkButton(
            text: 'Place Order',
            icon: Icons.check_circle_outline_rounded,
            onPressed: () {
              if (tableInput.trim().isEmpty) {
                setState(() {
                  showLocationError = true;
                });

                showTopNotification(
                  context,
                  'Please input your table number',
                  icon: Icons.warning_amber_rounded,
                  iconColor: roseMain,
                );
              } else {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const PembayaranPage(),
                  ),
                );
              }
            },
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: subAppBar(context),
      body: SingleChildScrollView(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 1000),
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: LayoutBuilder(
                builder: (context, constraints) {
                  final isSmallWidth = constraints.maxWidth < 800;

                  final header = sectionTitle(
                    'Checkout',
                    'Confirm your table details and payment.',
                  );

                  if (isSmallWidth) {
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        header,
                        const SizedBox(height: 16),
                        diningOptionCard(),
                        const SizedBox(height: 16),
                        paymentCard(),
                        const SizedBox(height: 16),
                        summaryCard(),
                      ],
                    );
                  } else {
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        header,
                        const SizedBox(height: 16),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              child: Column(
                                children: [
                                  diningOptionCard(),
                                  const SizedBox(height: 16),
                                  paymentCard(),
                                ],
                              ),
                            ),
                            const SizedBox(width: 24),
                            Expanded(
                              child: summaryCard(),
                            ),
                          ],
                        ),
                      ],
                    );
                  }
                },
              ),
            ),
          ),
        ),
      ),
    );
  }
}
