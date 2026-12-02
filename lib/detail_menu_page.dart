import 'package:flutter/material.dart';
import 'data.dart';
import 'foto_menu.dart';
import 'komponen.dart';
import 'notifikasi.dart';
import 'database_helper.dart';

class DetailMenuPage extends StatefulWidget {
  const DetailMenuPage({super.key});

  @override
  State<DetailMenuPage> createState() => _DetailMenuPageState();
}

class _DetailMenuPageState extends State<DetailMenuPage> {
  int quantity = 1;
  bool extraSweetCream = false;
  String note = '';

  Future<void> likeFood() async {
    if (currentUserEmail.isEmpty) {
      showTopNotification(context, 'Please login first');
      return;
    }

    final bool wasFavorite = isFavorite(selectedFood);

    try {
      if (wasFavorite) {
        await DatabaseHelper.instance.removeFavorite(
          email: currentUserEmail,
          foodId: selectedFood,
        );
      } else {
        await DatabaseHelper.instance.addFavorite(
          email: currentUserEmail,
          foodId: selectedFood,
        );
      }

      if (!mounted) return;

      setState(() {
        toggleFavorite(selectedFood);
      });

      showTopNotification(
        context,
        isFavorite(selectedFood)
            ? 'Added to your favorites'
            : 'Removed from your favorites',
        icon: isFavorite(selectedFood)
            ? Icons.favorite_rounded
            : Icons.heart_broken_rounded,
        iconColor: roseMain,
      );
    } catch (error) {
      debugPrint('Gagal menyimpan Favorite: $error');

      if (!mounted) return;

      showTopNotification(
        context,
        'Failed to update favorites',
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final String foodName = foodNameOf(selectedFood);
    final String foodDescription = foodDescriptionOf(selectedFood);
    final String foodImage = foodImageOf(selectedFood);
    final String country = foodCountryOf(selectedFood);
    final String category = foodCategoryOf(selectedFood);

    int finalPrice =
        foodPriceOf(selectedFood) + (extraSweetCream ? 5000 : 0);

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: subAppBar(context),
      body: LayoutBuilder(
        builder: (context, constraints) {
          final isSmallWidth = constraints.maxWidth < 800;

          final photo = ClipRRect(
            borderRadius: BorderRadius.circular(26),
            child: SizedBox(
              width: double.infinity,
              height: isSmallWidth ? 250 : 460,
              child: fotoMakanan(foodImage),
            ),
          );

          final info = Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 5,
                    ),
                    decoration: BoxDecoration(
                      color: pinkSoft,
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Text(
                      '$country • $category',
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                        color: roseDark,
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 10),

              Row(
                children: [
                  Expanded(
                    child: Text(
                      foodName,
                      style: const TextStyle(
                        fontSize: 26,
                        fontWeight: FontWeight.bold,
                        color: textDark,
                      ),
                    ),
                  ),
                  GestureDetector(
                    onTap: likeFood,
                    child: Container(
                      padding: const EdgeInsets.all(10),
                      decoration: const BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: shadowPink,
                            blurRadius: 10,
                            offset: Offset(0, 4),
                          ),
                        ],
                      ),
                      child: Icon(
                        isFavorite(selectedFood)
                            ? Icons.favorite_rounded
                            : Icons.favorite_border_rounded,
                        color: roseMain,
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 6),

              Text(
                formatRupiah(finalPrice),
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: roseMain,
                ),
              ),

              const SizedBox(height: 12),

              Text(
                foodDescription,
                style: const TextStyle(
                  fontSize: 15,
                  height: 1.5,
                  color: textSoft,
                ),
              ),

              const SizedBox(height: 20),

              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: extraSweetCream ? pinkSoft : Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                    color: extraSweetCream ? roseMain : pinkPastel,
                    width: 2,
                  ),
                ),
                child: Row(
                  children: [
                    const Icon(
                      Icons.icecream_rounded,
                      color: roseMain,
                    ),
                    const SizedBox(width: 10),
                    const Expanded(
                      child: Text(
                        'Extra Sweet Whipped Cream  + Rp 5.000',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: textDark,
                        ),
                      ),
                    ),
                    Switch(
                      value: extraSweetCream,
                      activeTrackColor: roseMain,
                      onChanged: (value) {
                        setState(() {
                          extraSweetCream = value;
                        });
                      },
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              const Text(
                'Quantity',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: textDark,
                ),
              ),

              const SizedBox(height: 10),

              Align(
                alignment: Alignment.centerLeft,
                child: qtyStepper(
                  value: quantity,
                  onMinus: () {
                    setState(() {
                      if (quantity > 1) quantity--;
                    });
                  },
                  onPlus: () {
                    setState(() {
                      quantity++;
                    });
                  },
                ),
              ),

              const SizedBox(height: 20),

              const Text(
                'Sweetness / Order Notes',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: textDark,
                ),
              ),

              const SizedBox(height: 10),

              TextField(
                maxLines: 2,
                onChanged: (value) {
                  note = value;
                },
                decoration: InputDecoration(
                  hintText:
                      'e.g. Less sweet, extra ice, no nuts (optional)',
                  hintStyle: const TextStyle(color: textSoft),
                  filled: true,
                  fillColor: Colors.white,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                    borderSide: const BorderSide(
                      color: pinkPastel,
                      width: 2,
                    ),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                    borderSide: const BorderSide(
                      color: pinkPastel,
                      width: 2,
                    ),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                    borderSide: const BorderSide(
                      color: roseMain,
                      width: 2,
                    ),
                  ),
                ),
              ),
            ],
          );

          if (isSmallWidth) {
            return SingleChildScrollView(
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 700),
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      children: [
                        photo,
                        const SizedBox(height: 22),
                        info,
                      ],
                    ),
                  ),
                ),
              ),
            );
          } else {
            return SingleChildScrollView(
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 1100),
                  child: Padding(
                    padding: const EdgeInsets.all(28),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          flex: 5,
                          child: photo,
                        ),
                        const SizedBox(width: 32),
                        Expanded(
                          flex: 6,
                          child: info,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            );
          }
        },
      ),

      bottomNavigationBar: Container(
        decoration: const BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: shadowPink,
              blurRadius: 18,
              offset: Offset(0, -4),
            ),
          ],
        ),
        child: SafeArea(
          child: Center(
            heightFactor: 1,
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 1100),
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 12, 20, 12),
                child: Row(
                  children: [
                    Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Total',
                          style: TextStyle(
                            fontSize: 12,
                            color: textSoft,
                          ),
                        ),
                        Text(
                          formatRupiah(finalPrice * quantity),
                          style: const TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: roseMain,
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(width: 20),

                    Expanded(
                      child: pinkButton(
                        text: 'Add to Cart',
                        icon: Icons.shopping_bag_rounded,
                        onPressed: () {
                          addToCart(
                            selectedFood,
                            extraSweetCream,
                            quantity,
                            note,
                          );

                          showTopNotification(
                            context,
                            '$quantity x $foodName added to your cart',
                          );

                          Navigator.pop(context);
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}