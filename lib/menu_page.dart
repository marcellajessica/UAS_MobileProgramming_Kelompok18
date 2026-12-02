import 'package:flutter/material.dart';
import 'data.dart';
import 'komponen.dart';
import 'notifikasi.dart';
import 'detail_menu_page.dart';
import 'database_helper.dart';

class MenuPage extends StatefulWidget {
  final String initialCategory;

  const MenuPage({super.key, this.initialCategory = 'All'});

  @override
  State<MenuPage> createState() => _MenuPageState();
}

class _MenuPageState extends State<MenuPage> {
  late String category;
  String selectedCountry = 'All';
  String searchText = '';

  @override
  void initState() {
    super.initState();
    category = widget.initialCategory;
  }

  bool shows(int id) {
    final bool categoryOk = category == 'All' || category == foodCategoryOf(id);
    final bool countryOk = selectedCountry == 'All' || selectedCountry == foodCountryOf(id);
    final bool searchOk =
        foodNameOf(id).toLowerCase().contains(searchText.toLowerCase()) ||
        foodCountryOf(id).toLowerCase().contains(searchText.toLowerCase()) ||
        foodCategoryOf(id).toLowerCase().contains(searchText.toLowerCase());
    return categoryOk && countryOk && searchOk;
  }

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

  Widget card(int id) {
    return menuCard(
      id: id,
      onOpen: () => openDetail(id),
      onAdd: () => addFood(id),
      onFavorite: () => likeFood(id),
    );
  }

  Widget categoryChip(String label, IconData icon) {
    final bool selected = category == label;

    return Padding(
      padding: const EdgeInsets.only(right: 10),
      child: GestureDetector(
        onTap: () {
          setState(() {
            category = label;
          });
        },
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 9),
          decoration: BoxDecoration(
            color: selected ? roseMain : Colors.white,
            borderRadius: BorderRadius.circular(22),
            border: Border.all(color: selected ? roseMain : pinkPastel, width: 1.5),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, size: 17, color: selected ? Colors.white : roseMain),
              const SizedBox(width: 6),
              Text(
                label,
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: selected ? Colors.white : roseDark,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget countryChip(String countryLabel) {
    final bool selected = selectedCountry == countryLabel;

    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: GestureDetector(
        onTap: () {
          setState(() {
            selectedCountry = countryLabel;
          });
        },
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 7),
          decoration: BoxDecoration(
            color: selected ? roseDark : pinkSoft,
            borderRadius: BorderRadius.circular(18),
          ),
          child: Text(
            countryLabel == 'All' ? 'All Country' : countryLabel,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.bold,
              color: selected ? Colors.white : roseDark,
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    int visibleCount = 0;
    for (int i = 1; i <= 20; i++) {
      if (shows(i)) visibleCount++;
    }

    return MainScaffold(
      currentIndex: 1,
      floatingActionButton: totalItems() > 0
          ? FloatingActionButton.extended(
              onPressed: () => goToTab(context, 2),
              backgroundColor: roseMain,
              foregroundColor: Colors.white,
              icon: const Icon(Icons.shopping_bag_rounded),
              label: Text(
                'View Cart  •  ${totalItems()} items  •  ${formatRupiah(subtotalPrice())}',
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
            )
          : null,
      body: SingleChildScrollView(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 1000),
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 20, 20, 100),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  sectionTitle('Dessert Menu', 'What are you craving today?'),
                  const SizedBox(height: 16),
                  // Search box
                  TextField(
                    onChanged: (value) {
                      setState(() {
                        searchText = value.trim();
                      });
                    },
                    decoration: InputDecoration(
                      hintText: 'Search',
                      hintStyle: const TextStyle(color: textSoft),
                      prefixIcon: const Icon(Icons.search_rounded, color: roseMain),
                      filled: true,
                      fillColor: pinkSoft.withOpacity(0.45),
                      contentPadding: const EdgeInsets.symmetric(vertical: 15),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(18),
                        borderSide: BorderSide.none,
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(18),
                        borderSide: const BorderSide(color: roseMain, width: 2),
                      ),
                    ),
                  ),
                  const SizedBox(height: 14),
                  // Filter 4 Kategori
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: [
                        categoryChip('All', Icons.apps_rounded),
                        categoryChip('Pastry & Cake', Icons.cake_rounded),
                        categoryChip('Chilled & Ice', Icons.icecream_rounded),
                        categoryChip('Traditional & Mochi', Icons.bakery_dining_rounded),
                        categoryChip('Sweet Drinks', Icons.local_cafe_rounded),
                      ],
                    ),
                  ),
                  const SizedBox(height: 10),
                  // Filter 10 Negara Asal Dessert
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: [
                        const Padding(
                          padding: EdgeInsets.only(right: 8),
                          child: Icon(Icons.public_rounded, size: 18, color: roseMain),
                        ),
                        countryChip('All'),
                        countryChip('Jepang'),
                        countryChip('Korea Selatan'),
                        countryChip('Thailand'),
                        countryChip('Indonesia'),
                        countryChip('Italia'),
                        countryChip('Prancis'),
                        countryChip('Amerika Serikat'),
                        countryChip('Turki'),
                        countryChip('Taiwan'),
                        countryChip('Malaysia'),
                      ],
                    ),
                  ),
                  const SizedBox(height: 18),
                  if (visibleCount == 0)
                    emptyState(
                      icon: Icons.search_off_rounded,
                      title: 'No dessert found',
                      message: 'Try resetting the country or category filter.',
                    )
                  else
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
                        for (int i = 1; i <= 20; i++)
                          if (shows(i)) card(i),
                      ],
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
