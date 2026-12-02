import 'package:flutter/material.dart';
import 'data.dart';
import 'komponen.dart';
import 'notifikasi.dart';
import 'checkout_page.dart';

class KeranjangPage extends StatefulWidget {
  const KeranjangPage({super.key});

  @override
  State<KeranjangPage> createState() => _KeranjangPageState();
}

class _KeranjangPageState extends State<KeranjangPage> {
  Widget cartItems() {
    return Column(
      children: [
        for (int i = 1; i <= 20; i++)
          if (qtyOf(i) > 0)
            cartLine(
              name: foodNameOf(i),
              variant: toppingOf(i) ? '+ Extra Sweet Cream' : '',
              imageUrl: foodImageOf(i),
              price: unitPriceWithTopping(i),
              quantity: qtyOf(i),
              note: noteOf(i),
              onMinus: () {
                setState(() {
                  setItemQty(i, qtyOf(i) - 1);
                });
              },
              onPlus: () {
                setState(() {
                  setItemQty(i, qtyOf(i) + 1);
                });
              },
              onRemove: () {
                setState(() {
                  setItemQty(i, 0);
                });
                showTopNotification(
                  context,
                  '${foodNameOf(i)} removed',
                  icon: Icons.delete_outline_rounded,
                  iconColor: roseMain,
                );
              },
            ),
      ],
    );
  }

  Widget summaryCard() {
    final int subtotal = subtotalPrice();
    final int discount = promoDiscount();
    final int total = (subtotal - discount) < 0 ? 0 : (subtotal - discount);

    return Container(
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
          priceRow('Items (${totalItems()})', formatRupiah(subtotal)),
          if (activePromoCode != '')
            priceRow(
              'Voucher ($activePromoCode)',
              discount > 0 ? '- ${formatRupiah(discount)}' : 'Applied at Checkout',
              valueColor: successGreen,
            ),
          const Divider(height: 24),
          priceRow('Estimated Total', formatRupiah(total), big: true),
          const SizedBox(height: 6),
          const Text(
            'Choose Dine In or Delivery (5% fee) on the next step.',
            style: TextStyle(fontSize: 12, color: textSoft),
          ),
          const SizedBox(height: 18),
          pinkButton(
            text: 'Checkout',
            icon: Icons.arrow_forward_rounded,
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const CheckoutPage()),
              ).then((value) {
                if (mounted) setState(() {});
              });
            },
          ),
          const SizedBox(height: 10),
          pinkButton(
            text: 'Clear Cart',
            icon: Icons.delete_outline_rounded,
            outlined: true,
            onPressed: () {
              setState(() {
                clearCart();
              });
              showTopNotification(
                context,
                'Your cart has been cleared',
                icon: Icons.delete_outline_rounded,
                iconColor: roseMain,
              );
            },
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final bool isEmpty = totalItems() == 0;

    return MainScaffold(
      currentIndex: 2,
      body: SingleChildScrollView(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 1000),
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: LayoutBuilder(
                builder: (context, constraints) {
                  final isSmallWidth = constraints.maxWidth < 700;
                  final header = sectionTitle(
                    'My Cart',
                    'Review your sweet picks before checkout.',
                  );

                  if (isEmpty) {
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        header,
                        const SizedBox(height: 30),
                        emptyState(
                          icon: Icons.shopping_bag_outlined,
                          title: 'Your cart is empty',
                          message: 'Looks like you have not picked any dessert yet!',
                          buttonText: 'Browse Desserts',
                          onPressed: () => goToTab(context, 1),
                        ),
                      ],
                    );
                  }

                  if (isSmallWidth) {
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        header,
                        const SizedBox(height: 16),
                        cartItems(),
                        const SizedBox(height: 6),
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
                            Expanded(child: cartItems()),
                            const SizedBox(width: 24),
                            SizedBox(width: 340, child: summaryCard()),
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
