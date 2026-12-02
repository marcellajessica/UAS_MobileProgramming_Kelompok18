import 'package:flutter/material.dart';
import 'data.dart';
import 'komponen.dart';
import 'notifikasi.dart';
import 'detail_menu_page.dart';
import 'database_helper.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int currentBannerSlide = 0;

  void openDetail(int id) {
    selectedFood = id;
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const DetailMenuPage()),
    ).then((value) {
      if (mounted) setState(() {});
    });
  }

  void addFood(int id) {
    quickAddFood(id);
    setState(() {});
    showTopNotification(context, '${foodNameOf(id)} added to your cart');
  }

Future<void> likeFood(int id) async {
  if (currentUserEmail.isEmpty) {
    showTopNotification(context, 'Please login first');
    return;
  }

  final bool wasFavorite = isFavorite(id);

  try {
    if (wasFavorite) {
      await DatabaseHelper.instance.removeFavorite(
        email: currentUserEmail,
        foodId: id,
      );
    } else {
      await DatabaseHelper.instance.addFavorite(
        email: currentUserEmail,
        foodId: id,
      );
    }

    if (!mounted) return;

    setState(() {
      toggleFavorite(id);
    });

    showTopNotification(
      context,
      isFavorite(id)
          ? 'Added to your favorites'
          : 'Removed from your favorites',
      icon: isFavorite(id)
          ? Icons.favorite_rounded
          : Icons.heart_broken_rounded,
      iconColor: roseMain,
    );
  } catch (error) {
    debugPrint('Gagal menyimpan Favorite: $error');
    if (!mounted) return;

    showTopNotification(context, 'Failed to update favorites');
  }
}

  Widget popularCard(int id) {
    return menuCard(
      id: id,
      onOpen: () => openDetail(id),
      onAdd: () => addFood(id),
      onFavorite: () => likeFood(id),
    );
  }

  Widget categoryBubble(String label, IconData icon) {
    return Expanded(
      child: GestureDetector(
        onTap: () {
          goToTab(context, 1, category: label);
        },
        child: Column(
          children: [
            Container(
              width: 62,
              height: 62,
              decoration: BoxDecoration(
                color: pinkSoft,
                shape: BoxShape.circle,
                border: Border.all(color: pinkPastel, width: 1.5),
              ),
              child: Icon(icon, color: roseMain, size: 28),
            ),
            const SizedBox(height: 8),
            Text(
              label,
              textAlign: TextAlign.center,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontSize: 11.5,
                fontWeight: FontWeight.w600,
                color: textDark,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget buildSpecialSlide(bool isSmallWidth) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(isSmallWidth ? 22 : 30),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [pinkPastel, Color(0xFFF48FB1)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(28),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Text(
              "TODAY'S SPECIAL",
              style: TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.bold,
                letterSpacing: 1,
                color: roseDark,
              ),
            ),
          ),
          const SizedBox(height: 12),
          Text(
            '20 Sweet treats from\n10 countries around the world',
            style: TextStyle(
              fontSize: isSmallWidth ? 22 : 30,
              height: 1.2,
              fontWeight: FontWeight.bold,
              color: roseDark,
            ),
          ),
          const SizedBox(height: 14),
          ElevatedButton.icon(
            onPressed: () => goToTab(context, 1),
            icon: const Icon(Icons.cake_rounded, size: 18),
            label: const Text(
              'Explore All 20 Menus',
              style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
            ),
            style: ElevatedButton.styleFrom(
              backgroundColor: roseMain,
              foregroundColor: Colors.white,
              elevation: 0,
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            ),
          ),
        ],
      ),
    );
  }

  Widget buildPromoSlide({
    required String badge,
    required String title,
    required String subtitle,
    required String code,
    required List<Color> gradientColors,
  }) {
    final bool isClaimed = activePromoCode == code;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: gradientColors,
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(28),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              badge,
              style: const TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.bold,
                letterSpacing: 1,
                color: roseDark,
              ),
            ),
          ),
          const SizedBox(height: 10),
          Text(
            title,
            style: const TextStyle(
              fontSize: 22,
              height: 1.2,
              fontWeight: FontWeight.bold,
              color: roseDark,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            subtitle,
            style: const TextStyle(fontSize: 13, color: textDark),
          ),
          const SizedBox(height: 12),
          ElevatedButton.icon(
            onPressed: () {
              setState(() {
                activePromoCode = code;
              });
              showTopNotification(
                context,
                'Voucher $code applied to your cart!',
                icon: Icons.local_offer_rounded,
              );
            },
            icon: Icon(
              isClaimed ? Icons.check_circle_rounded : Icons.local_offer_rounded,
              size: 18,
            ),
            label: Text(
              isClaimed ? 'Voucher Active ($code)' : 'Claim Voucher ($code)',
              style: const TextStyle(fontSize: 13, fontWeight: FontWeight.bold),
            ),
            style: ElevatedButton.styleFrom(
              backgroundColor: isClaimed ? successGreen : roseMain,
              foregroundColor: Colors.white,
              elevation: 0,
              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
            ),
          ),
        ],
      ),
    );
  }

  Widget untarMapCard() {
    const String untarMapImageUrl =
        'https://static-maps.yandex.ru/1.x/?lang=en_US&ll=106.7891,-6.1695&z=16&l=map&size=650,260&pt=106.7891,-6.1695,pm2rdm';

    return Container(
      width: double.infinity,
      decoration: cardBox(),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            height: 165,
            width: double.infinity,
            child: Stack(
              fit: StackFit.expand,
              children: [
                Image.network(
                  untarMapImageUrl,
                  fit: BoxFit.cover,
                  loadingBuilder: (context, child, progress) {
                    if (progress == null) return child;
                    return Container(
                      color: pinkSoft,
                      child: const Center(
                        child: CircularProgressIndicator(color: roseMain, strokeWidth: 2.5),
                      ),
                    );
                  },
                  errorBuilder: (context, error, stackTrace) {
                    return Container(
                      color: pinkSoft,
                      child: const Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.map_rounded, color: roseMain, size: 40),
                            SizedBox(height: 6),
                            Text(
                              'Map Preview: Kampus 1 Untar, Jakarta Barat',
                              style: TextStyle(color: roseDark, fontWeight: FontWeight.bold),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
                Positioned(
                  top: 12,
                  left: 12,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.95),
                      borderRadius: BorderRadius.circular(14),
                      boxShadow: const [BoxShadow(color: shadowPink, blurRadius: 8)],
                    ),
                    child: const Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.location_on_rounded, color: roseMain, size: 16),
                        SizedBox(width: 4),
                        Text(
                          'Store Location • Untar 1',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                            color: roseDark,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: pinkSoft,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Icon(Icons.storefront_rounded, color: roseMain),
                ),
                const SizedBox(width: 12),
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Cherinette Dessert Bar — Kampus 1 Untar',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          color: textDark,
                        ),
                      ),
                      SizedBox(height: 2),
                      Text(
                        'Jl. Letjen S. Parman No. 1, Grogol Petamburan, Jakarta Barat',
                        style: TextStyle(fontSize: 12, color: textSoft),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return MainScaffold(
      currentIndex: 0,
      body: SingleChildScrollView(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 1000),
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: LayoutBuilder(
                builder: (context, constraints) {
                  final isSmallWidth = constraints.maxWidth < 600;

                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Hello, $userName!',
                        style: const TextStyle(
                          fontSize: 26,
                          fontWeight: FontWeight.bold,
                          color: textDark,
                        ),
                      ),
                      const SizedBox(height: 4),
                      const Text(
                        'Craving something sweet today?',
                        style: TextStyle(fontSize: 15, color: textSoft),
                      ),
                      const SizedBox(height: 18),

                      // Carousel Slider: Today's Special + Promo / Voucher
                      SizedBox(
                        height: isSmallWidth ? 250 : 230,
                        child: PageView(
                          onPageChanged: (index) {
                            setState(() {
                              currentBannerSlide = index;
                            });
                          },
                          children: [
                            buildSpecialSlide(isSmallWidth),
                            buildPromoSlide(
                              badge: 'PROMO VOUCHER • 10% OFF',
                              title: 'Sweet Tooth Discount 10%',
                              subtitle: 'Valid for all 20 international desserts & drinks.',
                              code: 'SWEET10',
                              gradientColors: const [Color(0xFFFCE4EC), Color(0xFFF8BBD0)],
                            ),
                            buildPromoSlide(
                              badge: 'DELIVERY PROMO',
                              title: 'Free Delivery Fee (0%)',
                              subtitle: 'Order dessert delivery around Untar with 0 fee.',
                              code: 'FREEDELIV',
                              gradientColors: const [Color(0xFFFFF0F5), Color(0xFFF48FB1)],
                            ),
                            buildPromoSlide(
                              badge: 'UNTAR STUDENT DEAL',
                              title: 'Save Rp 5.000 Instant',
                              subtitle: 'Minimum purchase Rp 40.000 on any menu.',
                              code: 'UNTAR5K',
                              gradientColors: const [Color(0xFFF8BBD0), Color(0xFFF06292)],
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 10),
                      

                      const SizedBox(height: 24),
                      // 4 Kategori Utama sesuai 20 Menu
                      Row(
                        children: [
                          categoryBubble('Pastry & Cake', Icons.cake_rounded),
                          categoryBubble('Chilled & Ice', Icons.icecream_rounded),
                          categoryBubble('Traditional & Mochi', Icons.bakery_dining_rounded),
                          categoryBubble('Sweet Drinks', Icons.local_cafe_rounded),
                        ],
                      ),
                      const SizedBox(height: 26),

                      // Popular Dessert Picks
                      Row(
                        children: [
                          const Expanded(
                            child: Text(
                              'Popular Desserts',
                              style: TextStyle(
                                fontSize: 21,
                                fontWeight: FontWeight.bold,
                                color: textDark,
                              ),
                            ),
                          ),
                          GestureDetector(
                            onTap: () => goToTab(context, 1),
                            child: const Text(
                              'See all',
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.bold,
                                color: roseMain,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 14),
                      GridView(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
                          maxCrossAxisExtent: 260,
                          mainAxisExtent: 325,
                          crossAxisSpacing: 14,
                          mainAxisSpacing: 14,
                        ),
                        children: [
                          popularCard(1),  // Mochi - Jepang
                          popularCard(4),  // Bingsu - Korea Selatan
                          popularCard(13), // Macaron - Prancis
                          popularCard(19), // Bubble Milk Tea - Taiwan
                        ],
                      ),
                      const SizedBox(height: 50),
                    ],
                  );
                },
              ),
            ),
          ),
        ),
      ),
    );
  }
}
