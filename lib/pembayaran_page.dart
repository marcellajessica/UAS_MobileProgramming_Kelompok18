
import 'package:flutter/material.dart';
import 'data.dart';
import 'komponen.dart';
import 'notifikasi.dart';
import 'database_helper.dart';

class PembayaranPage extends StatefulWidget {
  const PembayaranPage({super.key});

  @override
  State<PembayaranPage> createState() => _PembayaranPageState();
}

class _PembayaranPageState extends State<PembayaranPage> {
  bool paymentSuccess = false;
  bool isSavingPayment = false;
  bool orderPrepared = false;

  Future<void> confirmPayment() async {
    if (paymentSuccess || isSavingPayment) return;

    setState(() {
      isSavingPayment = true;
    });

    try {
      if (currentUserEmail.isEmpty) {
        throw Exception('Silakan login terlebih dahulu.');
      }

      // Siapkan data pesanan hanya satu kali.
      if (!orderPrepared) {
        confirmOrder(clearCartAfter: false);
        orderPrepared = true;
      }

      // Siapkan detail makanan.
      List<Map<String, dynamic>> items = [];

      for (int i = 1; i <= 20; i++) {
        final quantity = qtyOf(i);

        if (quantity > 0) {
          items.add({
            'food_id': i,
            'food_name': foodNameOf(i),
            'quantity': quantity,
            'unit_price': unitPriceWithTopping(i),
            'note': noteOf(i),
            'extra_topping': toppingOf(i) ? 1 : 0,
          });
        }
      }

      if (items.isEmpty) {
        throw Exception('Keranjang pesanan kosong.');
      }

      // Simpan pesanan dan detailnya ke SQLite.
      await DatabaseHelper.instance.saveOrder(
        email: currentUserEmail,
        orderNumber: lastOrderNumber,
        orderType: lastOrderType,
        location: lastOrderLocation,
        paymentMethod: lastOrderPayment,
        paymentStatus: lastOrderPayStatus,
        deliveryStatus: lastOrderDeliveryStatus,
        subtotal: lastOrderSubtotal,
        fee: lastOrderFee,
        discount: lastOrderDiscount,
        total: lastOrderTotal,
        points: lastOrderPoints,
        items: items,
      );

      // Perbarui data pengguna.
      await DatabaseHelper.instance.updateUser(
        email: currentUserEmail,
        name: userName,
        totalOrders: totalOrders,
        loyaltyPoints: loyaltyPoints,
      );

      // Kosongkan keranjang setelah penyimpanan berhasil.
      clearCart();
      tableInput = '';
      deliveryAddress = '';
      activePromoCode = '';

      if (!mounted) return;

      setState(() {
        paymentSuccess = true;
        isSavingPayment = false;
      });

      showTopNotification(
        context,
        lastOrderPayStatus == 'PAID'
            ? 'Payment PAID! Your dessert is on the way.'
            : 'Order placed (UNPAID). Please complete payment upon delivery/cashier.',
      );

      showOrderSuccessDialog(context);
    } catch (error) {
      if (!mounted) return;

      setState(() {
        isSavingPayment = false;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Gagal menyimpan data pesanan: $error'),
        ),
      );
    }
  }

  Widget qrisCard(int total) {
    final String locationLabel = orderType == 'Dine In'
        ? 'Table ${tableInput.trim()}'
        : deliveryAddress.trim();

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: cardBox(),
      child: Column(
        children: [
          const Text(
            'QRIS Payment',
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: textDark,
            ),
          ),
          const SizedBox(height: 6),
          const Text(
            'Scan the QR code below with your e-wallet to finish payment.',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 14, color: textSoft),
          ),
          const SizedBox(height: 22),
          Container(
            width: 220,
            height: 220,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(24),
              border: Border.all(color: pinkPastel, width: 3),
            ),
            child: const Center(
              child: Icon(
                Icons.qr_code_2_rounded,
                size: 165,
                color: textDark,
              ),
            ),
          ),
          const SizedBox(height: 22),
          priceRow('Type', orderType),
          priceRow(
            orderType == 'Dine In' ? 'Table' : 'Address',
            locationLabel,
          ),
          priceRow('Total Payment', formatRupiah(total), big: true),
          const SizedBox(height: 18),
          pinkButton(
            text: isSavingPayment ? 'Saving...' : 'I Have Paid',
            icon: Icons.check_circle_outline_rounded,
            onPressed: () {
              if (!isSavingPayment) {
                confirmPayment();
              }
            },
          ),
        ],
      ),
    );
  }

  Widget cashierCard(int total) {
    final String locationLabel = orderType == 'Dine In'
        ? 'Table ${tableInput.trim()}'
        : deliveryAddress.trim();

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: cardBox(),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(22),
            decoration: const BoxDecoration(
              color: pinkSoft,
              shape: BoxShape.circle,
            ),
            child: Icon(
              orderType == 'Delivery'
                  ? Icons.delivery_dining_rounded
                  : Icons.point_of_sale_rounded,
              size: 56,
              color: roseMain,
            ),
          ),
          const SizedBox(height: 18),
          Text(
            orderType == 'Delivery'
                ? 'Cash on Delivery (COD)'
                : 'Pay at the Cashier',
            style: const TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: textDark,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            orderType == 'Delivery'
                ? 'Your order status will be marked UNPAID until handed over by our courier.'
                : 'Confirm your order now, then pay at the counter (Status: UNPAID).',
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 14,
              height: 1.5,
              color: textSoft,
            ),
          ),
          const SizedBox(height: 22),
          priceRow('Type', orderType),
          priceRow(
            orderType == 'Dine In' ? 'Table' : 'Address',
            locationLabel,
          ),
          priceRow('Total Payment', formatRupiah(total), big: true),
          const SizedBox(height: 18),
          pinkButton(
            text: isSavingPayment ? 'Saving...' : 'Confirm Order',
            icon: Icons.check_circle_outline_rounded,
            onPressed: () {
              if (!isSavingPayment) {
                confirmPayment();
              }
            },
          ),
        ],
      ),
    );
  }

  Widget thankYouCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(28),
      decoration: cardBox(),
      child: const Column(
        children: [
          Icon(Icons.favorite_rounded, size: 56, color: roseMain),
          SizedBox(height: 14),
          Text(
            'Thank you!',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: textDark,
            ),
          ),
          SizedBox(height: 6),
          Text(
            'Enjoy your sweet desserts from Cherinette.',
            style: TextStyle(fontSize: 14, color: textSoft),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    int total = subtotalPrice() + deliveryFee() - promoDiscount();

    if (total < 0) total = 0;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: subAppBar(context),
      body: SingleChildScrollView(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 520),
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: paymentSuccess
                  ? thankYouCard()
                  : (paymentMethod == 'QRIS'
                      ? qrisCard(total)
                      : cashierCard(total)),
            ),
          ),
        ),
      ),
    );
  }
}
