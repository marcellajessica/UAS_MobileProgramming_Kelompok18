
import 'package:flutter/material.dart';
import 'data.dart';
import 'komponen.dart';

class PanduanPage extends StatelessWidget {
  const PanduanPage({super.key});

  Widget panduanItem({
    required IconData icon,
    required String title,
    required String description,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: const [
          BoxShadow(
            color: shadowPink,
            blurRadius: 10,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: ExpansionTile(
        leading: Container(
          width: 42,
          height: 42,
          decoration: BoxDecoration(
            color: pinkSoft,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(
            icon,
            color: roseMain,
          ),
        ),
        title: Text(
          title,
          style: const TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.bold,
            color: textDark,
          ),
        ),
        iconColor: roseMain,
        collapsedIconColor: roseMain,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(18),
        ),
        collapsedShape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(18),
        ),
        childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
        children: [
          Align(
            alignment: Alignment.centerLeft,
            child: Text(
              description,
              style: const TextStyle(
                fontSize: 13,
                height: 1.6,
                color: textSoft,
              ),
            ),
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
                          'App Guide',
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: textDark,
                          ),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 8),

                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(22),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [
                          pinkPastel,
                          Color(0xFFF48FB1),
                        ],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      borderRadius: BorderRadius.circular(24),
                    ),
                    child: const Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Icon(
                          Icons.menu_book_rounded,
                          color: roseDark,
                          size: 36,
                        ),
                        SizedBox(height: 12),
                        Text(
                          'Welcome to Cherinette!',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: roseDark,
                          ),
                        ),
                        SizedBox(height: 6),
                        Text(
                          'Here is a simple guide to help you enjoy '
                          'your dessert shopping experience.',
                          style: TextStyle(
                            fontSize: 13,
                            height: 1.5,
                            color: roseDark,
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 24),

                  const Text(
                    'How to Use Cherinette',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: textDark,
                    ),
                  ),

                  const SizedBox(height: 14),

                  panduanItem(
                    icon: Icons.restaurant_menu_rounded,
                    title: '1. Browse Menu',
                    description:
                        'Open the Menu page to explore desserts from '
                        'different countries. You can use the search '
                        'bar, categories, and country filters to find '
                        'your favorite desserts.',
                  ),

                  panduanItem(
                    icon: Icons.favorite_rounded,
                    title: '2. Save Favorites',
                    description:
                        'Tap the heart icon on a dessert to add it '
                        'to your Favorites. You can view your saved '
                        'desserts anytime from the Profile page.',
                  ),

                  panduanItem(
                    icon: Icons.shopping_cart_rounded,
                    title: '3. Add to Cart',
                    description:
                        'Choose a dessert and add it to your cart. '
                        'You can adjust the quantity and include '
                        'extra toppings or special notes when available.',
                  ),

                  panduanItem(
                    icon: Icons.receipt_long_rounded,
                    title: '4. Checkout',
                    description:
                        'Review your selected desserts and check '
                        'your order details. Choose whether you want '
                        'to dine in or have your order delivered, '
                        'depending on the available options.',
                  ),

                  panduanItem(
                    icon: Icons.payment_rounded,
                    title: '5. Make a Payment',
                    description:
                        'Select an available payment method and '
                        'follow the instructions shown on the payment '
                        'page. Check your payment status after completing '
                        'the transaction.',
                  ),

                  panduanItem(
                    icon: Icons.stars_rounded,
                    title: '6. Collect Cherry Points',
                    description:
                        'Earn Cherry Points from eligible purchases. '
                        'Every 100 points can be exchanged for a free '
                        'dessert drink according to the loyalty program.',
                  ),

                  panduanItem(
                    icon: Icons.person_rounded,
                    title: '7. Manage Your Profile',
                    description:
                        'Visit your Profile page to check your order '
                        'count, Cherry Points, saved Favorites, and '
                        'Order History. You can also log out from this page.',
                  ),

                  const SizedBox(height: 20),

                  Center(
                    child: Text(
                      'Thank you for choosing Cherinette!',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: roseMain,
                      ),
                    ),
                  ),

                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
