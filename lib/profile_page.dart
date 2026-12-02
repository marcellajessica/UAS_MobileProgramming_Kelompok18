
import 'package:flutter/material.dart';
import 'data.dart';
import 'foto_menu.dart';
import 'komponen.dart';
import 'notifikasi.dart';
import 'database_helper.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'login_page.dart';
import 'panduan_page.dart';
import 'order_history_page.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  bool isLoggingOut = false;

  @override
  void initState() {
    super.initState();
    loadProfileData();
  }

  Future<void> loadProfileData() async {
    if (currentUserEmail.isEmpty) return;

    try {
      final savedUser =
          await DatabaseHelper.instance.getUser(currentUserEmail);

      final savedFavorites =
          await DatabaseHelper.instance.getFavorites(currentUserEmail);

      final savedOrders =
          await DatabaseHelper.instance.getOrders(currentUserEmail);

      if (!mounted) return;

      for (int i = 1; i <= 20; i++) {
        final bool shouldBeFavorite = savedFavorites.contains(i);

        if (isFavorite(i) != shouldBeFavorite) {
          toggleFavorite(i);
        }
      }

      setState(() {
        if (savedUser != null) {
          userName = savedUser['name'] as String? ?? 'Guest';

          totalOrders =
              (savedUser['total_orders'] as num?)?.toInt() ??
              savedOrders.length;

          loyaltyPoints =
              (savedUser['loyalty_points'] as num?)?.toInt() ?? 0;
        } else {
          totalOrders = savedOrders.length;
          loyaltyPoints = 0;
        }
      });
    } catch (error) {
      debugPrint('Gagal mengambil data profile: $error');
    }
  }

  // ---------- LOGOUT ----------
  Future<void> logout() async {
    if (isLoggingOut) return;

    final bool? confirm = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          backgroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(24),
          ),
          title: const Text(
            'Logout',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: textDark,
            ),
          ),
          content: const Text(
            'Are you sure you want to log out?',
            style: TextStyle(color: textSoft),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext, false),
              child: const Text(
                'Cancel',
                style: TextStyle(color: textSoft),
              ),
            ),
            TextButton(
              onPressed: () => Navigator.pop(dialogContext, true),
              child: const Text(
                'Logout',
                style: TextStyle(
                  color: roseMain,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        );
      },
    );

    if (confirm != true) return;

    setState(() {
      isLoggingOut = true;
    });

    try {
      await GoogleSignIn.instance.signOut();

      currentUserEmail = '';
      userName = 'Guest';
      totalOrders = 0;
      loyaltyPoints = 0;

      clearCart();

      tableInput = '';
      deliveryAddress = '';
      activePromoCode = '';

      for (int i = 1; i <= 20; i++) {
        if (isFavorite(i)) {
          toggleFavorite(i);
        }
      }

      if (!mounted) return;

      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(
          builder: (context) => const LoginPage(),
        ),
        (route) => false,
      );
    } catch (error) {
      if (!mounted) return;

      setState(() {
        isLoggingOut = false;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Gagal logout: $error'),
        ),
      );
    }
  }

  Widget logoutButton() {
    return SizedBox(
      width: double.infinity,
      child: OutlinedButton.icon(
        onPressed: isLoggingOut ? null : logout,
        icon: const Icon(Icons.logout_rounded),
        label: Text(isLoggingOut ? 'Logging out...' : 'Logout'),
        style: OutlinedButton.styleFrom(
          backgroundColor: Colors.white,
          foregroundColor: roseMain,
          side: const BorderSide(color: Colors.white),
          padding: const EdgeInsets.symmetric(vertical: 15),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
      ),
    );
  }

  // ---------- APP GUIDE ----------
  Widget appGuideCard() {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => const PanduanPage(),
          ),
        );
      },
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(20),
        decoration: cardBox(),
        child: Row(
          children: [
            Container(
              width: 46,
              height: 46,
              decoration: BoxDecoration(
                color: pinkSoft,
                borderRadius: BorderRadius.circular(14),
              ),
              child: const Icon(
                Icons.menu_book_rounded,
                color: roseMain,
              ),
            ),
            const SizedBox(width: 14),
            const Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'App Guide',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: textDark,
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    'Learn how to use Cherinette',
                    style: TextStyle(
                      fontSize: 12,
                      color: textSoft,
                    ),
                  ),
                ],
              ),
            ),
            const Icon(
              Icons.chevron_right_rounded,
              color: roseMain,
            ),
          ],
        ),
      ),
    );
  }

  // ---------- ORDER HISTORY BUTTON ----------
  Widget orderHistoryCard() {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => const OrderHistoryPage(),
          ),
        );
      },
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(20),
        decoration: cardBox(),
        child: Row(
          children: [
            Container(
              width: 46,
              height: 46,
              decoration: BoxDecoration(
                color: pinkSoft,
                borderRadius: BorderRadius.circular(14),
              ),
              child: const Icon(
                Icons.receipt_long_rounded,
                color: roseMain,
              ),
            ),
            const SizedBox(width: 14),
            const Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Order History',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: textDark,
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    'View all your previous orders',
                    style: TextStyle(
                      fontSize: 12,
                      color: textSoft,
                    ),
                  ),
                ],
              ),
            ),
            const Icon(
              Icons.chevron_right_rounded,
              color: roseMain,
            ),
          ],
        ),
      ),
    );
  }

  // ---------- HEADER ----------
  Widget headerCard() {
    final String initial =
        userName.isEmpty ? 'G' : userName[0].toUpperCase();

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [pinkPastel, Color(0xFFF48FB1)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(28),
        boxShadow: const [
          BoxShadow(
            color: shadowPink,
            blurRadius: 22,
            offset: Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        children: [
          CircleAvatar(
            radius: 44,
            backgroundColor: Colors.white,
            child: Text(
              initial,
              style: const TextStyle(
                fontSize: 40,
                fontWeight: FontWeight.bold,
                color: roseMain,
              ),
            ),
          ),
          const SizedBox(height: 14),
          Text(
            userName,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: roseDark,
            ),
          ),
          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: 14,
              vertical: 6,
            ),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(
                  Icons.workspace_premium_rounded,
                  size: 18,
                  color: roseMain,
                ),
                const SizedBox(width: 6),
                Text(
                  memberLevel(),
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.bold,
                    color: roseDark,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          logoutButton(),
        ],
      ),
    );
  }

  // ---------- STATISTICS ----------
  Widget statCard(IconData icon, String value, String label) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 16),
        decoration: cardBox(),
        child: Column(
          children: [
            Icon(icon, color: roseMain, size: 26),
            const SizedBox(height: 6),
            Text(
              value,
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: textDark,
              ),
            ),
            Text(
              label,
              style: const TextStyle(
                fontSize: 12,
                color: textSoft,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ---------- LOYALTY ----------
  Widget loyaltyCard() {
    final int progress = loyaltyPoints % 100;
    final int freeDrinks = loyaltyPoints ~/ 100;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: cardBox(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.stars_rounded, color: roseMain),
              const SizedBox(width: 8),
              const Expanded(
                child: Text(
                  'Cherry Points',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: textDark,
                  ),
                ),
              ),
              Text(
                '$loyaltyPoints pts',
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: roseMain,
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: LinearProgressIndicator(
              value: progress / 100,
              minHeight: 12,
              backgroundColor: pinkSoft,
              valueColor: const AlwaysStoppedAnimation<Color>(roseMain),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            '${100 - progress} more points for a free dessert drink',
            style: const TextStyle(
              fontSize: 13,
              color: textSoft,
            ),
          ),
          if (freeDrinks > 0)
            Padding(
              padding: const EdgeInsets.only(top: 6),
              child: Text(
                'You have unlocked $freeDrinks free dessert drink(s)!',
                style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.bold,
                  color: successGreen,
                ),
              ),
            ),
        ],
      ),
    );
  }

  // ---------- FAVORITES ----------
  Widget favoriteRow(int id) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: SizedBox(
              width: 52,
              height: 52,
              child: fotoMakanan(foodImageOf(id)),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  foodNameOf(id),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: textDark,
                  ),
                ),
                Text(
                  '${foodCountryOf(id)} • ${formatRupiah(foodPriceOf(id))}',
                  style: const TextStyle(
                    fontSize: 12,
                    color: roseMain,
                  ),
                ),
              ],
            ),
          ),
          GestureDetector(
            onTap: () async {
              try {
                if (currentUserEmail.isNotEmpty) {
                  await DatabaseHelper.instance.removeFavorite(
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
                  'Removed from your favorites',
                  icon: Icons.heart_broken_rounded,
                  iconColor: roseMain,
                );
              } catch (error) {
                debugPrint('Gagal menghapus Favorite: $error');
              }
            },
            child: const Icon(
              Icons.favorite_rounded,
              color: roseMain,
            ),
          ),
        ],
      ),
    );
  }

  Widget favoritesCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: cardBox(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'My Favorites',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: textDark,
            ),
          ),
          const SizedBox(height: 14),
          if (favoriteCount() == 0)
            const Text(
              'No favorites yet. Tap the heart on any dessert to save it here.',
              style: TextStyle(
                fontSize: 13,
                height: 1.5,
                color: textSoft,
              ),
            ),
          for (int i = 1; i <= 20; i++)
            if (isFavorite(i)) favoriteRow(i),
        ],
      ),
    );
  }

  // ---------- BUILD ----------
  @override
  Widget build(BuildContext context) {
    return MainScaffold(
      currentIndex: 3,
      body: SingleChildScrollView(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 1000),
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: LayoutBuilder(
                builder: (context, constraints) {
                  final isSmallWidth = constraints.maxWidth < 800;

                  final stats = Row(
                    children: [
                      statCard(
                        Icons.receipt_long_rounded,
                        '$totalOrders',
                        'Orders',
                      ),
                      const SizedBox(width: 12),
                      statCard(
                        Icons.stars_rounded,
                        '$loyaltyPoints',
                        'Points',
                      ),
                      const SizedBox(width: 12),
                      statCard(
                        Icons.favorite_rounded,
                        '${favoriteCount()}',
                        'Favorites',
                      ),
                    ],
                  );

                  if (isSmallWidth) {
                    return Column(
                      children: [
                        headerCard(),
                        const SizedBox(height: 16),
                        stats,
                        const SizedBox(height: 16),
                        loyaltyCard(),
                        const SizedBox(height: 16),
                        favoritesCard(),
                        const SizedBox(height: 16),
                        orderHistoryCard(),
                        const SizedBox(height: 16),
                        appGuideCard(),
                      ],
                    );
                  } else {
                    return Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Column(
                            children: [
                              headerCard(),
                              const SizedBox(height: 16),
                              stats,
                              const SizedBox(height: 16),
                              loyaltyCard(),
                            ],
                          ),
                        ),
                        const SizedBox(width: 24),
                        Expanded(
                          child: Column(
                            children: [
                              favoritesCard(),
                              const SizedBox(height: 16),
                              orderHistoryCard(),
                              const SizedBox(height: 16),
                              appGuideCard(),
                            ],
                          ),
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
