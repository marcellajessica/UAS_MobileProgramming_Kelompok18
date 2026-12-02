import 'package:flutter/material.dart';
import 'data.dart';
import 'foto_menu.dart';
import 'home_page.dart';
import 'menu_page.dart';
import 'keranjang_page.dart';
import 'profile_page.dart';

void goToTab(BuildContext context, int index, {String category = 'All'}) {
  Widget page = const HomePage();
  if (index == 1) page = MenuPage(initialCategory: category);
  if (index == 2) page = const KeranjangPage();
  if (index == 3) page = const ProfilePage();

  Navigator.pushAndRemoveUntil(
    context,
    PageRouteBuilder(
      transitionDuration: const Duration(milliseconds: 220),
      pageBuilder: (context, animation, secondaryAnimation) => page,
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        return FadeTransition(opacity: animation, child: child);
      },
    ),
    (route) => false,
  );
}

void showNotificationCenter(BuildContext context, VoidCallback onClosed) {
  unreadNotifCount = 0;
  showModalBottomSheet(
    context: context,
    backgroundColor: Colors.white,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
    ),
    builder: (context) {
      Widget notifItem(String title, String body, String time, String tag) {
        if (title == '') return const SizedBox.shrink();
        final bool isPaid = tag == 'PAID';
        final bool isUnpaid = tag == 'UNPAID';
        final Color badgeBg = isPaid
            ? const Color(0xFFE3F7EC)
            : (isUnpaid ? const Color(0xFFFFEBEE) : pinkSoft);
        final Color badgeText = isPaid
            ? successGreen
            : (isUnpaid ? Colors.redAccent : roseDark);

        return Container(
          margin: const EdgeInsets.only(bottom: 12),
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: const Color(0xFFFFFAFC),
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: pinkPastel),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(color: badgeBg, shape: BoxShape.circle),
                child: Icon(
                  isPaid
                      ? Icons.check_circle_rounded
                      : (isUnpaid ? Icons.schedule_rounded : Icons.delivery_dining_rounded),
                  color: badgeText,
                  size: 22,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            title,
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 14,
                              color: textDark,
                            ),
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                          decoration: BoxDecoration(
                            color: badgeBg,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Text(
                            tag,
                            style: TextStyle(
                              fontSize: 10,
                              fontWeight: FontWeight.bold,
                              color: badgeText,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(body, style: const TextStyle(fontSize: 13, color: textSoft)),
                    const SizedBox(height: 4),
                    Text(time, style: const TextStyle(fontSize: 11, color: textSoft)),
                  ],
                ),
              ),
            ],
          ),
        );
      }

      return Padding(
        padding: const EdgeInsets.all(22),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Icon(Icons.notifications_active_rounded, color: roseMain),
                const SizedBox(width: 8),
                const Expanded(
                  child: Text(
                    'Order & Delivery Notifications',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: textDark),
                  ),
                ),
                IconButton(
                  onPressed: () => Navigator.pop(context),
                  icon: const Icon(Icons.close_rounded, color: textSoft),
                ),
              ],
            ),
            const SizedBox(height: 12),
            notifItem(notif1Title, notif1Body, notif1Time, notif1Tag),
            notifItem(notif2Title, notif2Body, notif2Time, notif2Tag),
            notifItem(notif3Title, notif3Body, notif3Time, notif3Tag),
            const SizedBox(height: 8),
          ],
        ),
      );
    },
  ).then((_) => onClosed());
}

class MainScaffold extends StatefulWidget {
  final int currentIndex;
  final Widget body;
  final Widget? floatingActionButton;

  const MainScaffold({
    super.key,
    required this.currentIndex,
    required this.body,
    this.floatingActionButton,
  });

  @override
  State<MainScaffold> createState() => _MainScaffoldState();
}

class _MainScaffoldState extends State<MainScaffold> {
  Widget cartIcon(bool selected) {
    return Badge(
      isLabelVisible: totalItems() > 0,
      label: Text('${totalItems()}'),
      backgroundColor: roseMain,
      child: Icon(
        selected ? Icons.shopping_bag_rounded : Icons.shopping_bag_outlined,
      ),
    );
  }

  void selectTab(BuildContext context, int index) {
    if (index != widget.currentIndex) {
      goToTab(context, index);
    }
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isWide = constraints.maxWidth >= 800;

        return Scaffold(
          backgroundColor: Colors.white,
          appBar: AppBar(
            backgroundColor: pinkPastel,
            surfaceTintColor: pinkPastel,
            elevation: 0,
            centerTitle: true,
            toolbarHeight: 66,
            leading: widget.currentIndex != 0
                ? IconButton(
                    tooltip: 'Back to Home',
                    icon: const Icon(Icons.arrow_back_ios_new_rounded, color: roseDark),
                    onPressed: () {
                      goToTab(context, 0);
                    },
                  )
                : null,
            title: Text(appName, style: brandStyle(40, roseDark)),
            actions: [
              Padding(
                padding: const EdgeInsets.only(right: 12),
                child: IconButton(
                  tooltip: 'Notifications',
                  onPressed: () {
                    showNotificationCenter(context, () {
                      if (mounted) setState(() {});
                    });
                  },
                  icon: Badge(
                    isLabelVisible: unreadNotifCount > 0,
                    label: Text('$unreadNotifCount'),
                    backgroundColor: roseDark,
                    child: const Icon(Icons.notifications_rounded, color: roseDark, size: 26),
                  ),
                ),
              ),
            ],
          ),
          body: isWide
              ? Row(
                  children: [
                    NavigationRail(
                      selectedIndex: widget.currentIndex,
                      backgroundColor: Colors.white,
                      indicatorColor: pinkPastel,
                      labelType: NavigationRailLabelType.all,
                      onDestinationSelected: (index) {
                        selectTab(context, index);
                      },
                      destinations: [
                        const NavigationRailDestination(
                          icon: Icon(Icons.home_outlined),
                          selectedIcon: Icon(Icons.home_rounded),
                          label: Text('Home'),
                        ),
                        const NavigationRailDestination(
                          icon: Icon(Icons.cake_outlined),
                          selectedIcon: Icon(Icons.cake_rounded),
                          label: Text('Menu'),
                        ),
                        NavigationRailDestination(
                          icon: cartIcon(false),
                          selectedIcon: cartIcon(true),
                          label: const Text('Cart'),
                        ),
                        const NavigationRailDestination(
                          icon: Icon(Icons.person_outline_rounded),
                          selectedIcon: Icon(Icons.person_rounded),
                          label: Text('Profile'),
                        ),
                      ],
                    ),
                    const VerticalDivider(width: 1),
                    Expanded(child: widget.body),
                  ],
                )
              : widget.body,
          bottomNavigationBar: isWide
              ? null
              : NavigationBar(
                  selectedIndex: widget.currentIndex,
                  backgroundColor: Colors.white,
                  surfaceTintColor: Colors.white,
                  indicatorColor: pinkPastel,
                  onDestinationSelected: (index) {
                    selectTab(context, index);
                  },
                  destinations: [
                    const NavigationDestination(
                      icon: Icon(Icons.home_outlined),
                      selectedIcon: Icon(Icons.home_rounded),
                      label: 'Home',
                    ),
                    const NavigationDestination(
                      icon: Icon(Icons.cake_outlined),
                      selectedIcon: Icon(Icons.cake_rounded),
                      label: 'Menu',
                    ),
                    NavigationDestination(
                      icon: cartIcon(false),
                      selectedIcon: cartIcon(true),
                      label: 'Cart',
                    ),
                    const NavigationDestination(
                      icon: Icon(Icons.person_outline_rounded),
                      selectedIcon: Icon(Icons.person_rounded),
                      label: 'Profile',
                    ),
                  ],
                ),
          floatingActionButton: widget.floatingActionButton,
        );
      },
    );
  }
}

AppBar subAppBar(BuildContext context) {
  return AppBar(
    backgroundColor: pinkPastel,
    surfaceTintColor: pinkPastel,
    elevation: 0,
    centerTitle: true,
    toolbarHeight: 66,
    leading: IconButton(
      icon: const Icon(Icons.arrow_back_ios_new_rounded, color: roseDark),
      onPressed: () {
        Navigator.pop(context);
      },
    ),
    title: Text(appName, style: brandStyle(40, roseDark)),
  );
}

BoxDecoration cardBox() {
  return BoxDecoration(
    color: Colors.white,
    borderRadius: BorderRadius.circular(20),
    border: Border.all(color: const Color(0xFFFCE4EC), width: 1.2),
    boxShadow: const [
      BoxShadow(color: shadowPink, blurRadius: 14, offset: Offset(0, 5)),
    ],
  );
}

Widget sectionTitle(String title, String subtitle) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(
        title,
        style: const TextStyle(
          fontSize: 28,
          fontWeight: FontWeight.bold,
          color: textDark,
        ),
      ),
      const SizedBox(height: 4),
      Text(
        subtitle,
        style: const TextStyle(fontSize: 14, color: textSoft),
      ),
    ],
  );
}

Widget pinkButton({
  required String text,
  required VoidCallback onPressed,
  IconData? icon,
  bool outlined = false,
}) {
  final Widget label = Text(
    text,
    style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
  );
  final RoundedRectangleBorder shape = RoundedRectangleBorder(
    borderRadius: BorderRadius.circular(16),
  );

  Widget button;
  if (outlined) {
    final ButtonStyle style = OutlinedButton.styleFrom(
      foregroundColor: roseMain,
      side: const BorderSide(color: roseMain, width: 2),
      shape: shape,
    );
    button = icon == null
        ? OutlinedButton(onPressed: onPressed, style: style, child: label)
        : OutlinedButton.icon(
            onPressed: onPressed,
            icon: Icon(icon, size: 20),
            label: label,
            style: style,
          );
  } else {
    final ButtonStyle style = ElevatedButton.styleFrom(
      backgroundColor: roseMain,
      foregroundColor: Colors.white,
      elevation: 0,
      shape: shape,
    );
    button = icon == null
        ? ElevatedButton(onPressed: onPressed, style: style, child: label)
        : ElevatedButton.icon(
            onPressed: onPressed,
            icon: Icon(icon, size: 20),
            label: label,
            style: style,
          );
  }

  return SizedBox(width: double.infinity, height: 52, child: button);
}

Widget priceRow(String label, String value, {bool big = false, Color? valueColor}) {
  return Padding(
    padding: const EdgeInsets.symmetric(vertical: 4),
    child: Row(
      children: [
        Expanded(
          child: Text(
            label,
            style: TextStyle(
              fontSize: big ? 17 : 14,
              fontWeight: big ? FontWeight.bold : FontWeight.normal,
              color: big ? textDark : textSoft,
            ),
          ),
        ),
        const SizedBox(width: 10),
        Text(
          value,
          style: TextStyle(
            fontSize: big ? 19 : 14,
            fontWeight: FontWeight.bold,
            color: valueColor ?? (big ? roseMain : textDark),
          ),
        ),
      ],
    ),
  );
}

Widget qtyStepper({
  required int value,
  required VoidCallback onMinus,
  required VoidCallback onPlus,
}) {
  return Material(
    color: pinkSoft,
    borderRadius: BorderRadius.circular(20),
    clipBehavior: Clip.antiAlias,
    child: Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        InkWell(
          onTap: onMinus,
          child: const Padding(
            padding: EdgeInsets.all(8),
            child: Icon(Icons.remove_rounded, size: 18, color: roseDark),
          ),
        ),
        SizedBox(
          width: 28,
          child: Center(
            child: Text(
              '$value',
              style: const TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.bold,
                color: textDark,
              ),
            ),
          ),
        ),
        InkWell(
          onTap: onPlus,
          child: const Padding(
            padding: EdgeInsets.all(8),
            child: Icon(Icons.add_rounded, size: 18, color: roseDark),
          ),
        ),
      ],
    ),
  );
}

Widget emptyState({
  required IconData icon,
  required String title,
  required String message,
  String? buttonText,
  VoidCallback? onPressed,
}) {
  return Container(
    width: double.infinity,
    padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 36),
    decoration: cardBox(),
    child: Column(
      children: [
        Container(
          padding: const EdgeInsets.all(22),
          decoration: const BoxDecoration(
            color: pinkSoft,
            shape: BoxShape.circle,
          ),
          child: Icon(icon, size: 48, color: roseMain),
        ),
        const SizedBox(height: 18),
        Text(
          title,
          textAlign: TextAlign.center,
          style: const TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: textDark,
          ),
        ),
        const SizedBox(height: 6),
        Text(
          message,
          textAlign: TextAlign.center,
          style: const TextStyle(fontSize: 14, color: textSoft),
        ),
        if (buttonText != null && onPressed != null) ...[
          const SizedBox(height: 20),
          SizedBox(
            width: 220,
            child: pinkButton(text: buttonText, onPressed: onPressed),
          ),
        ],
      ],
    ),
  );
}

Widget menuCard({
  required int id,
  required VoidCallback onOpen,
  required VoidCallback onAdd,
  required VoidCallback onFavorite,
}) {
  final bool liked = isFavorite(id);

  return GestureDetector(
    onTap: onOpen,
    child: Container(
      decoration: cardBox(),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: Column(
          children: [
            Expanded(
              child: Stack(
                children: [
                  Positioned.fill(child: fotoMakanan(foodImageOf(id))),
                  Positioned(
                    top: 10,
                    left: 10,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.95),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        foodCountryOf(id),
                        style: const TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.bold,
                          color: roseDark,
                        ),
                      ),
                    ),
                  ),
                  Positioned(
                    top: 8,
                    right: 8,
                    child: GestureDetector(
                      onTap: onFavorite,
                      child: Container(
                        padding: const EdgeInsets.all(7),
                        decoration: const BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          liked ? Icons.favorite_rounded : Icons.favorite_border_rounded,
                          color: roseMain,
                          size: 20,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(12, 10, 12, 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    foodCategoryOf(id),
                    style: const TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.w700,
                      color: textSoft,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    foodNameOf(id),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                      color: textDark,
                    ),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    foodDescriptionOf(id),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(fontSize: 12, color: textSoft),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          formatRupiah(foodPriceOf(id)),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                            color: roseMain,
                          ),
                        ),
                      ),
                      GestureDetector(
                        onTap: onAdd,
                        child: Container(
                          width: 34,
                          height: 34,
                          decoration: const BoxDecoration(
                            color: roseMain,
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(Icons.add_rounded, color: Colors.white, size: 22),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    ),
  );
}

Widget cartLine({
  required String name,
  required String variant,
  required String imageUrl,
  required int price,
  required int quantity,
  required String note,
  required VoidCallback onMinus,
  required VoidCallback onPlus,
  required VoidCallback onRemove,
}) {
  return Container(
    margin: const EdgeInsets.only(bottom: 14),
    padding: const EdgeInsets.all(12),
    decoration: cardBox(),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(14),
          child: SizedBox(width: 82, height: 82, child: fotoMakanan(imageUrl)),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                        color: textDark,
                      ),
                    ),
                  ),
                  GestureDetector(
                    onTap: onRemove,
                    child: const Icon(Icons.close_rounded, size: 20, color: textSoft),
                  ),
                ],
              ),
              if (variant != '')
                Text(variant, style: const TextStyle(fontSize: 12, color: textSoft)),
              if (note != 'No notes')
                Text(
                  'Note: $note',
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 12,
                    fontStyle: FontStyle.italic,
                    color: roseMain,
                  ),
                ),
              const SizedBox(height: 8),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      formatRupiah(price * quantity),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                        color: roseMain,
                      ),
                    ),
                  ),
                  qtyStepper(value: quantity, onMinus: onMinus, onPlus: onPlus),
                ],
              ),
            ],
          ),
        ),
      ],
    ),
  );
}

Widget orderLine({
  required String name,
  required String variant,
  required int quantity,
  required int price,
  required String note,
}) {
  return Padding(
    padding: const EdgeInsets.only(bottom: 14),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                name,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: textDark,
                ),
              ),
              if (variant != '')
                Text(variant, style: const TextStyle(fontSize: 12, color: textSoft)),
              Text(
                '$quantity x ${formatRupiah(price)}',
                style: const TextStyle(fontSize: 12, color: textSoft),
              ),
              if (note != 'No notes')
                Text(
                  'Note: $note',
                  style: const TextStyle(
                    fontSize: 12,
                    fontStyle: FontStyle.italic,
                    color: roseMain,
                  ),
                ),
            ],
          ),
        ),
        const SizedBox(width: 10),
        Text(
          formatRupiah(price * quantity),
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.bold,
            color: textDark,
          ),
        ),
      ],
    ),
  );
}
