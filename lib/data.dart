import 'package:flutter/material.dart';

// Simple variables shared by every page of the app.
// No List data, Map, model, controller, or extra packages are used.

// ---------- Brand & colors (White & Pastel Pink theme) ----------
const String appName = 'Cherinette';
const String brandFont = 'GreatVibes';

const Color pinkBackground = Color(0xFFFFFFFF);
const Color pinkSoft = Color(0xFFFDE4EC);
const Color pinkPastel = Color(0xFFF8BBD0);
const Color roseMain = Color(0xFFD6638C);
const Color roseDark = Color(0xFF8E3B5A);
const Color textDark = Color(0xFF4A2C3A);
const Color textSoft = Color(0xFF9A8591);
const Color successGreen = Color(0xFF3DBE7A);
const Color shadowPink = Color(0x26D6638C);

// Cursive style used for the app name.
TextStyle brandStyle(double size, Color color) {
  return TextStyle(
    fontFamily: brandFont,
    fontSize: size,
    color: color,
    height: 1.1,
  );
}

// ---------- App state ----------
int selectedFood = 1;
String orderType = 'Dine In'; // 'Dine In' or 'Delivery'
String tableInput = '';
String deliveryAddress = '';
String paymentMethod = 'QRIS';
String activePromoCode = '';

// Profile
// Profile
String currentUserEmail = '';
String userName = 'Guest';
int totalOrders = 0;
int loyaltyPoints = 0;

// Favorites (20 menu items)
bool fav1 = false;  bool fav2 = false;  bool fav3 = false;  bool fav4 = false;  bool fav5 = false;
bool fav6 = false;  bool fav7 = false;  bool fav8 = false;  bool fav9 = false;  bool fav10 = false;
bool fav11 = false; bool fav12 = false; bool fav13 = false; bool fav14 = false; bool fav15 = false;
bool fav16 = false; bool fav17 = false; bool fav18 = false; bool fav19 = false; bool fav20 = false;

// Snapshot of the last finished order & Order History
String lastOrderNumber = '';
String lastOrderItems = '';
int lastOrderSubtotal = 0;
int lastOrderFee = 0;
int lastOrderDiscount = 0;
int lastOrderTotal = 0;
String lastOrderType = '';
String lastOrderLocation = '';
String lastOrderPayment = '';
String lastOrderPayStatus = '';
String lastOrderDeliveryStatus = '';
int lastOrderPoints = 0;

String hist2Number = '';
String hist2Summary = '';
int hist2Total = 0;
String hist2PayStatus = '';
String hist2DelivStatus = '';

String hist3Number = '';
String hist3Summary = '';
int hist3Total = 0;
String hist3PayStatus = '';
String hist3DelivStatus = '';

// Notification Inbox State
int unreadNotifCount = 1;
String notif1Title = 'Welcome to Cherinette!';
String notif1Body = 'Explore 20 international desserts & drinks, and claim your sweet promo.';
String notif1Time = 'Just now';
String notif1Tag = 'INFO';

String notif2Title = '';
String notif2Body = '';
String notif2Time = '';
String notif2Tag = '';

String notif3Title = '';
String notif3Body = '';
String notif3Time = '';
String notif3Tag = '';

void pushAppNotification(String title, String body, String tag) {
  notif3Title = notif2Title;
  notif3Body = notif2Body;
  notif3Time = notif2Time;
  notif3Tag = notif2Tag;

  notif2Title = notif1Title;
  notif2Body = notif1Body;
  notif2Time = notif1Time;
  notif2Tag = notif1Tag;

  notif1Title = title;
  notif1Body = body;
  notif1Time = 'Just now';
  notif1Tag = tag;

  unreadNotifCount++;
}

// =========================================================================
// 20 MENU DESSERT & MINUMAN DARI 10 NEGARA
// Kategori:
// - 'Pastry & Cake'
// - 'Chilled & Ice'
// - 'Traditional & Mochi'
// - 'Sweet Drinks'
// =========================================================================

// 1. Mochi — Jepang
const String foodName1 = 'Mochi';
const String foodDescription1 = 'Soft Japanese pounded sticky rice cake filled with sweet red bean and strawberry.';
const int foodPrice1 = 28000;
const String foodImage1 = 'assets/images/mochi.jpg';
const String foodCategory1 = 'Traditional & Mochi';
const String foodCountry1 = 'Jepang';

// 2. Dorayaki — Jepang
const String foodName2 = 'Dorayaki';
const String foodDescription2 = 'Fluffy Japanese honey pancake sandwich filled with rich sweet azuki red bean paste.';
const int foodPrice2 = 30000;
const String foodImage2 = 'assets/images/dorayaki.jpg';
const String foodCategory2 = 'Pastry & Cake';
const String foodCountry2 = 'Jepang';

// 3. Matcha Parfait — Jepang
const String foodName3 = 'Matcha Parfait';
const String foodDescription3 = 'Layered Uji matcha soft serve, warabimochi, crispy cornflakes, and sweet red beans.';
const int foodPrice3 = 45000;
const String foodImage3 = 'assets/images/matcha_parfait.jpg';
const String foodCategory3 = 'Chilled & Ice';
const String foodCountry3 = 'Jepang';

// 4. Bingsu — Korea Selatan
const String foodName4 = 'Bingsu';
const String foodDescription4 = 'Fluffy Korean milk shaved ice topped with sweet red beans, chewy rice cake, and condensed milk.';
const int foodPrice4 = 44000;
const String foodImage4 = 'assets/images/bingsu.jpg';
const String foodCategory4 = 'Chilled & Ice';
const String foodCountry4 = 'Korea Selatan';

// 5. Hotteok — Korea Selatan
const String foodName5 = 'Hotteok';
const String foodDescription5 = 'Warm pan-fried Korean sweet pancake filled with melted brown sugar, cinnamon, and crushed nuts.';
const int foodPrice5 = 32000;
const String foodImage5 = 'assets/images/hotteok.jpg';
const String foodCategory5 = 'Traditional & Mochi';
const String foodCountry5 = 'Korea Selatan';

// 6. Mango Sticky Rice — Thailand
const String foodName6 = 'Mango Sticky Rice';
const String foodDescription6 = 'Sweet glutinous rice drizzled with warm salted coconut milk and served with ripe golden mango.';
const int foodPrice6 = 38000;
const String foodImage6 = 'assets/images/mango_sticky_rice.jpg';
const String foodCategory6 = 'Traditional & Mochi';
const String foodCountry6 = 'Thailand';

// 7. Tub Tim Grob — Thailand
const String foodName7 = 'Tub Tim Grob';
const String foodDescription7 = 'Crunchy ruby-red water chestnuts in chilled sweet jasmine coconut milk and shaved ice.';
const int foodPrice7 = 34000;
const String foodImage7 = 'assets/images/tub_tim_grob.jpg';
const String foodCategory7 = 'Chilled & Ice';
const String foodCountry7 = 'Thailand';

// 8. Klepon — Indonesia
const String foodName8 = 'Klepon';
const String foodDescription8 = 'Traditional pandan glutinous rice balls bursting with liquid palm sugar and coated in grated coconut.';
const int foodPrice8 = 25000;
const String foodImage8 = 'assets/images/klepon.jpg';
const String foodCategory8 = 'Traditional & Mochi';
const String foodCountry8 = 'Indonesia';

// 9. Es Cendol — Indonesia
const String foodName9 = 'Es Cendol';
const String foodDescription9 = 'Refreshing Indonesian iced dessert with green pandan rice flour jelly, coconut milk, and gula aren.';
const int foodPrice9 = 26000;
const String foodImage9 = 'assets/images/es_cendol.jpg';
const String foodCategory9 = 'Sweet Drinks';
const String foodCountry9 = 'Indonesia';

// 10. Tiramisu — Italia
const String foodName10 = 'Tiramisu';
const String foodDescription10 = 'Classic Italian coffee-soaked ladyfingers layered with whipped mascarpone cream and cocoa.';
const int foodPrice10 = 46000;
const String foodImage10 = 'assets/images/tiramisu.jpg';
const String foodCategory10 = 'Pastry & Cake';
const String foodCountry10 = 'Italia';

// 11. Panna Cotta — Italia
const String foodName11 = 'Panna Cotta';
const String foodDescription11 = 'Silky Italian vanilla bean cooked cream pudding topped with tangy fresh berry compote.';
const int foodPrice11 = 38000;
const String foodImage11 = 'assets/images/panna_cotta.jpg';
const String foodCategory11 = 'Chilled & Ice';
const String foodCountry11 = 'Italia';

// 12. Gelato — Italia
const String foodName12 = 'Gelato';
const String foodDescription12 = 'Artisanal slow-churned Italian gelato with dense, rich texture and natural fruit flavor.';
const int foodPrice12 = 35000;
const String foodImage12 = 'assets/images/gelato.jpg';
const String foodCategory12 = 'Chilled & Ice';
const String foodCountry12 = 'Italia';

// 13. Macaron — Prancis
const String foodName13 = 'Macaron';
const String foodDescription13 = 'Delicate French almond meringue cookies with crisp shells and creamy pastel ganache fillings.';
const int foodPrice13 = 48000;
const String foodImage13 = 'assets/images/macaron.jpg';
const String foodCategory13 = 'Pastry & Cake';
const String foodCountry13 = 'Prancis';

// 14. Crème Brûlée — Prancis
const String foodName14 = 'Crème Brûlée';
const String foodDescription14 = 'Rich French vanilla custard base topped with a contrasting layer of hardened caramelized sugar.';
const int foodPrice14 = 45000;
const String foodImage14 = 'assets/images/creme_brulee.jpg';
const String foodCategory14 = 'Pastry & Cake';
const String foodCountry14 = 'Prancis';

// 15. Éclair — Prancis
const String foodName15 = 'Éclair';
const String foodDescription15 = 'Oblong French choux pastry filled with smooth vanilla pastry cream and topped with chocolate glaze.';
const int foodPrice15 = 36000;
const String foodImage15 = 'assets/images/eclair.jpg';
const String foodCategory15 = 'Pastry & Cake';
const String foodCountry15 = 'Prancis';

// 16. Cheesecake — Amerika Serikat
const String foodName16 = 'Cheesecake';
const String foodDescription16 = 'Creamy New York-style baked cream cheese cake over a buttery graham cracker crust.';
const int foodPrice16 = 46000;
const String foodImage16 = 'assets/images/cheesecake.jpg';
const String foodCategory16 = 'Pastry & Cake';
const String foodCountry16 = 'Amerika Serikat';

// 17. Brownies — Amerika Serikat
const String foodName17 = 'Brownies';
const String foodDescription17 = 'Fudgy, rich dark chocolate baked squares with a shiny crackly top and chocolate chunks.';
const int foodPrice17 = 34000;
const String foodImage17 = 'assets/images/brownies.jpg';
const String foodCategory17 = 'Pastry & Cake';
const String foodCountry17 = 'Amerika Serikat';

// 18. Baklava — Turki
const String foodName18 = 'Baklava';
const String foodDescription18 = 'Crispy layers of golden phyllo pastry filled with chopped pistachios and sweetened with honey syrup.';
const int foodPrice18 = 45000;
const String foodImage18 = 'assets/images/baklava.jpg';
const String foodCategory18 = 'Traditional & Mochi';
const String foodCountry18 = 'Turki';

// 19. Bubble Milk Tea — Taiwan
const String foodName19 = 'Bubble Milk Tea';
const String foodDescription19 = 'Authentic Taiwanese black milk tea shaken with ice and chewy brown sugar tapioca pearls.';
const int foodPrice19 = 29000;
const String foodImage19 = 'assets/images/bubble_milk_tea.jpg';
const String foodCategory19 = 'Sweet Drinks';
const String foodCountry19 = 'Taiwan';

// 20. Ais Kacang — Malaysia
const String foodName20 = 'Ais Kacang';
const String foodDescription20 = 'Colorful Malaysian shaved ice mountain topped with red beans, sweet corn, grass jelly, and rose syrup.';
const int foodPrice20 = 32000;
const String foodImage20 = 'assets/images/ais_kacang.jpg';
const String foodCategory20 = 'Chilled & Ice';
const String foodCountry20 = 'Malaysia';

// ---------- Cart (quantity + note + topping option per item 1..20) ----------
int qty1 = 0;  String note1 = 'No notes';  bool extraTopping1 = false;
int qty2 = 0;  String note2 = 'No notes';  bool extraTopping2 = false;
int qty3 = 0;  String note3 = 'No notes';  bool extraTopping3 = false;
int qty4 = 0;  String note4 = 'No notes';  bool extraTopping4 = false;
int qty5 = 0;  String note5 = 'No notes';  bool extraTopping5 = false;
int qty6 = 0;  String note6 = 'No notes';  bool extraTopping6 = false;
int qty7 = 0;  String note7 = 'No notes';  bool extraTopping7 = false;
int qty8 = 0;  String note8 = 'No notes';  bool extraTopping8 = false;
int qty9 = 0;  String note9 = 'No notes';  bool extraTopping9 = false;
int qty10 = 0; String note10 = 'No notes'; bool extraTopping10 = false;
int qty11 = 0; String note11 = 'No notes'; bool extraTopping11 = false;
int qty12 = 0; String note12 = 'No notes'; bool extraTopping12 = false;
int qty13 = 0; String note13 = 'No notes'; bool extraTopping13 = false;
int qty14 = 0; String note14 = 'No notes'; bool extraTopping14 = false;
int qty15 = 0; String note15 = 'No notes'; bool extraTopping15 = false;
int qty16 = 0; String note16 = 'No notes'; bool extraTopping16 = false;
int qty17 = 0; String note17 = 'No notes'; bool extraTopping17 = false;
int qty18 = 0; String note18 = 'No notes'; bool extraTopping18 = false;
int qty19 = 0; String note19 = 'No notes'; bool extraTopping19 = false;
int qty20 = 0; String note20 = 'No notes'; bool extraTopping20 = false;

// ---------- Menu helpers ----------
String foodNameOf(int id) {
  if (id == 2) return foodName2;
  if (id == 3) return foodName3;
  if (id == 4) return foodName4;
  if (id == 5) return foodName5;
  if (id == 6) return foodName6;
  if (id == 7) return foodName7;
  if (id == 8) return foodName8;
  if (id == 9) return foodName9;
  if (id == 10) return foodName10;
  if (id == 11) return foodName11;
  if (id == 12) return foodName12;
  if (id == 13) return foodName13;
  if (id == 14) return foodName14;
  if (id == 15) return foodName15;
  if (id == 16) return foodName16;
  if (id == 17) return foodName17;
  if (id == 18) return foodName18;
  if (id == 19) return foodName19;
  if (id == 20) return foodName20;
  return foodName1;
}

String foodDescriptionOf(int id) {
  if (id == 2) return foodDescription2;
  if (id == 3) return foodDescription3;
  if (id == 4) return foodDescription4;
  if (id == 5) return foodDescription5;
  if (id == 6) return foodDescription6;
  if (id == 7) return foodDescription7;
  if (id == 8) return foodDescription8;
  if (id == 9) return foodDescription9;
  if (id == 10) return foodDescription10;
  if (id == 11) return foodDescription11;
  if (id == 12) return foodDescription12;
  if (id == 13) return foodDescription13;
  if (id == 14) return foodDescription14;
  if (id == 15) return foodDescription15;
  if (id == 16) return foodDescription16;
  if (id == 17) return foodDescription17;
  if (id == 18) return foodDescription18;
  if (id == 19) return foodDescription19;
  if (id == 20) return foodDescription20;
  return foodDescription1;
}

String foodImageOf(int id) {
  if (id == 2) return foodImage2;
  if (id == 3) return foodImage3;
  if (id == 4) return foodImage4;
  if (id == 5) return foodImage5;
  if (id == 6) return foodImage6;
  if (id == 7) return foodImage7;
  if (id == 8) return foodImage8;
  if (id == 9) return foodImage9;
  if (id == 10) return foodImage10;
  if (id == 11) return foodImage11;
  if (id == 12) return foodImage12;
  if (id == 13) return foodImage13;
  if (id == 14) return foodImage14;
  if (id == 15) return foodImage15;
  if (id == 16) return foodImage16;
  if (id == 17) return foodImage17;
  if (id == 18) return foodImage18;
  if (id == 19) return foodImage19;
  if (id == 20) return foodImage20;
  return foodImage1;
}

int foodPriceOf(int id) {
  if (id == 2) return foodPrice2;
  if (id == 3) return foodPrice3;
  if (id == 4) return foodPrice4;
  if (id == 5) return foodPrice5;
  if (id == 6) return foodPrice6;
  if (id == 7) return foodPrice7;
  if (id == 8) return foodPrice8;
  if (id == 9) return foodPrice9;
  if (id == 10) return foodPrice10;
  if (id == 11) return foodPrice11;
  if (id == 12) return foodPrice12;
  if (id == 13) return foodPrice13;
  if (id == 14) return foodPrice14;
  if (id == 15) return foodPrice15;
  if (id == 16) return foodPrice16;
  if (id == 17) return foodPrice17;
  if (id == 18) return foodPrice18;
  if (id == 19) return foodPrice19;
  if (id == 20) return foodPrice20;
  return foodPrice1;
}

String foodCategoryOf(int id) {
  if (id == 2) return foodCategory2;
  if (id == 3) return foodCategory3;
  if (id == 4) return foodCategory4;
  if (id == 5) return foodCategory5;
  if (id == 6) return foodCategory6;
  if (id == 7) return foodCategory7;
  if (id == 8) return foodCategory8;
  if (id == 9) return foodCategory9;
  if (id == 10) return foodCategory10;
  if (id == 11) return foodCategory11;
  if (id == 12) return foodCategory12;
  if (id == 13) return foodCategory13;
  if (id == 14) return foodCategory14;
  if (id == 15) return foodCategory15;
  if (id == 16) return foodCategory16;
  if (id == 17) return foodCategory17;
  if (id == 18) return foodCategory18;
  if (id == 19) return foodCategory19;
  if (id == 20) return foodCategory20;
  return foodCategory1;
}

String foodCountryOf(int id) {
  if (id == 2) return foodCountry2;
  if (id == 3) return foodCountry3;
  if (id == 4) return foodCountry4;
  if (id == 5) return foodCountry5;
  if (id == 6) return foodCountry6;
  if (id == 7) return foodCountry7;
  if (id == 8) return foodCountry8;
  if (id == 9) return foodCountry9;
  if (id == 10) return foodCountry10;
  if (id == 11) return foodCountry11;
  if (id == 12) return foodCountry12;
  if (id == 13) return foodCountry13;
  if (id == 14) return foodCountry14;
  if (id == 15) return foodCountry15;
  if (id == 16) return foodCountry16;
  if (id == 17) return foodCountry17;
  if (id == 18) return foodCountry18;
  if (id == 19) return foodCountry19;
  if (id == 20) return foodCountry20;
  return foodCountry1;
}

// ---------- Favorites ----------
bool isFavorite(int id) {
  if (id == 1) return fav1;
  if (id == 2) return fav2;
  if (id == 3) return fav3;
  if (id == 4) return fav4;
  if (id == 5) return fav5;
  if (id == 6) return fav6;
  if (id == 7) return fav7;
  if (id == 8) return fav8;
  if (id == 9) return fav9;
  if (id == 10) return fav10;
  if (id == 11) return fav11;
  if (id == 12) return fav12;
  if (id == 13) return fav13;
  if (id == 14) return fav14;
  if (id == 15) return fav15;
  if (id == 16) return fav16;
  if (id == 17) return fav17;
  if (id == 18) return fav18;
  if (id == 19) return fav19;
  if (id == 20) return fav20;
  return false;
}

void toggleFavorite(int id) {
  if (id == 1) fav1 = !fav1;
  if (id == 2) fav2 = !fav2;
  if (id == 3) fav3 = !fav3;
  if (id == 4) fav4 = !fav4;
  if (id == 5) fav5 = !fav5;
  if (id == 6) fav6 = !fav6;
  if (id == 7) fav7 = !fav7;
  if (id == 8) fav8 = !fav8;
  if (id == 9) fav9 = !fav9;
  if (id == 10) fav10 = !fav10;
  if (id == 11) fav11 = !fav11;
  if (id == 12) fav12 = !fav12;
  if (id == 13) fav13 = !fav13;
  if (id == 14) fav14 = !fav14;
  if (id == 15) fav15 = !fav15;
  if (id == 16) fav16 = !fav16;
  if (id == 17) fav17 = !fav17;
  if (id == 18) fav18 = !fav18;
  if (id == 19) fav19 = !fav19;
  if (id == 20) fav20 = !fav20;
}

int favoriteCount() {
  int total = 0;
  for (int i = 1; i <= 20; i++) {
    if (isFavorite(i)) total++;
  }
  return total;
}

// ---------- Cart helpers ----------
int qtyOf(int id) {
  if (id == 1) return qty1;
  if (id == 2) return qty2;
  if (id == 3) return qty3;
  if (id == 4) return qty4;
  if (id == 5) return qty5;
  if (id == 6) return qty6;
  if (id == 7) return qty7;
  if (id == 8) return qty8;
  if (id == 9) return qty9;
  if (id == 10) return qty10;
  if (id == 11) return qty11;
  if (id == 12) return qty12;
  if (id == 13) return qty13;
  if (id == 14) return qty14;
  if (id == 15) return qty15;
  if (id == 16) return qty16;
  if (id == 17) return qty17;
  if (id == 18) return qty18;
  if (id == 19) return qty19;
  if (id == 20) return qty20;
  return 0;
}

bool toppingOf(int id) {
  if (id == 1) return extraTopping1;
  if (id == 2) return extraTopping2;
  if (id == 3) return extraTopping3;
  if (id == 4) return extraTopping4;
  if (id == 5) return extraTopping5;
  if (id == 6) return extraTopping6;
  if (id == 7) return extraTopping7;
  if (id == 8) return extraTopping8;
  if (id == 9) return extraTopping9;
  if (id == 10) return extraTopping10;
  if (id == 11) return extraTopping11;
  if (id == 12) return extraTopping12;
  if (id == 13) return extraTopping13;
  if (id == 14) return extraTopping14;
  if (id == 15) return extraTopping15;
  if (id == 16) return extraTopping16;
  if (id == 17) return extraTopping17;
  if (id == 18) return extraTopping18;
  if (id == 19) return extraTopping19;
  if (id == 20) return extraTopping20;
  return false;
}

String noteOf(int id) {
  if (id == 1) return note1;
  if (id == 2) return note2;
  if (id == 3) return note3;
  if (id == 4) return note4;
  if (id == 5) return note5;
  if (id == 6) return note6;
  if (id == 7) return note7;
  if (id == 8) return note8;
  if (id == 9) return note9;
  if (id == 10) return note10;
  if (id == 11) return note11;
  if (id == 12) return note12;
  if (id == 13) return note13;
  if (id == 14) return note14;
  if (id == 15) return note15;
  if (id == 16) return note16;
  if (id == 17) return note17;
  if (id == 18) return note18;
  if (id == 19) return note19;
  if (id == 20) return note20;
  return 'No notes';
}

int unitPriceWithTopping(int id) {
  return foodPriceOf(id) + (toppingOf(id) ? 5000 : 0);
}

int totalItems() {
  int total = 0;
  for (int i = 1; i <= 20; i++) {
    total += qtyOf(i);
  }
  return total;
}

int subtotalPrice() {
  int total = 0;
  for (int i = 1; i <= 20; i++) {
    total += qtyOf(i) * unitPriceWithTopping(i);
  }
  return total;
}

// Delivery fee ringan: 5% dari subtotal (minimal Rp 2.000) jika Delivery. Dine In gratis.
int deliveryFee() {
  if (totalItems() == 0 || orderType != 'Delivery') return 0;
  int fee = (subtotalPrice() * 5) ~/ 100;
  return fee < 2000 ? 2000 : fee;
}

// Diskon promo/voucher
int promoDiscount() {
  int sub = subtotalPrice();
  if (sub == 0) return 0;
  if (activePromoCode == 'SWEET10') {
    return (sub * 10) ~/ 100;
  }
  if (activePromoCode == 'FREEDELIV' && orderType == 'Delivery') {
    return deliveryFee();
  }
  if (activePromoCode == 'UNTAR5K' && sub >= 40000) {
    return 5000;
  }
  return 0;
}

void clearCart() {
  qty1 = 0;  note1 = 'No notes';  extraTopping1 = false;
  qty2 = 0;  note2 = 'No notes';  extraTopping2 = false;
  qty3 = 0;  note3 = 'No notes';  extraTopping3 = false;
  qty4 = 0;  note4 = 'No notes';  extraTopping4 = false;
  qty5 = 0;  note5 = 'No notes';  extraTopping5 = false;
  qty6 = 0;  note6 = 'No notes';  extraTopping6 = false;
  qty7 = 0;  note7 = 'No notes';  extraTopping7 = false;
  qty8 = 0;  note8 = 'No notes';  extraTopping8 = false;
  qty9 = 0;  note9 = 'No notes';  extraTopping9 = false;
  qty10 = 0; note10 = 'No notes'; extraTopping10 = false;
  qty11 = 0; note11 = 'No notes'; extraTopping11 = false;
  qty12 = 0; note12 = 'No notes'; extraTopping12 = false;
  qty13 = 0; note13 = 'No notes'; extraTopping13 = false;
  qty14 = 0; note14 = 'No notes'; extraTopping14 = false;
  qty15 = 0; note15 = 'No notes'; extraTopping15 = false;
  qty16 = 0; note16 = 'No notes'; extraTopping16 = false;
  qty17 = 0; note17 = 'No notes'; extraTopping17 = false;
  qty18 = 0; note18 = 'No notes'; extraTopping18 = false;
  qty19 = 0; note19 = 'No notes'; extraTopping19 = false;
  qty20 = 0; note20 = 'No notes'; extraTopping20 = false;
}

void setItemQty(int id, int newQty) {
  int safeQty = newQty < 0 ? 0 : newQty;
  if (id == 1) qty1 = safeQty;
  if (id == 2) qty2 = safeQty;
  if (id == 3) qty3 = safeQty;
  if (id == 4) qty4 = safeQty;
  if (id == 5) qty5 = safeQty;
  if (id == 6) qty6 = safeQty;
  if (id == 7) qty7 = safeQty;
  if (id == 8) qty8 = safeQty;
  if (id == 9) qty9 = safeQty;
  if (id == 10) qty10 = safeQty;
  if (id == 11) qty11 = safeQty;
  if (id == 12) qty12 = safeQty;
  if (id == 13) qty13 = safeQty;
  if (id == 14) qty14 = safeQty;
  if (id == 15) qty15 = safeQty;
  if (id == 16) qty16 = safeQty;
  if (id == 17) qty17 = safeQty;
  if (id == 18) qty18 = safeQty;
  if (id == 19) qty19 = safeQty;
  if (id == 20) qty20 = safeQty;
}

void quickAddFood(int id) {
  setItemQty(id, qtyOf(id) + 1);
}

void addToCart(int id, bool extraCream, int qty, String note) {
  String finalNote = note.trim() == '' ? 'No notes' : note.trim();
  if (id == 1)  { qty1 += qty;  extraTopping1 = extraCream;  note1 = finalNote; }
  if (id == 2)  { qty2 += qty;  extraTopping2 = extraCream;  note2 = finalNote; }
  if (id == 3)  { qty3 += qty;  extraTopping3 = extraCream;  note3 = finalNote; }
  if (id == 4)  { qty4 += qty;  extraTopping4 = extraCream;  note4 = finalNote; }
  if (id == 5)  { qty5 += qty;  extraTopping5 = extraCream;  note5 = finalNote; }
  if (id == 6)  { qty6 += qty;  extraTopping6 = extraCream;  note6 = finalNote; }
  if (id == 7)  { qty7 += qty;  extraTopping7 = extraCream;  note7 = finalNote; }
  if (id == 8)  { qty8 += qty;  extraTopping8 = extraCream;  note8 = finalNote; }
  if (id == 9)  { qty9 += qty;  extraTopping9 = extraCream;  note9 = finalNote; }
  if (id == 10) { qty10 += qty; extraTopping10 = extraCream; note10 = finalNote; }
  if (id == 11) { qty11 += qty; extraTopping11 = extraCream; note11 = finalNote; }
  if (id == 12) { qty12 += qty; extraTopping12 = extraCream; note12 = finalNote; }
  if (id == 13) { qty13 += qty; extraTopping13 = extraCream; note13 = finalNote; }
  if (id == 14) { qty14 += qty; extraTopping14 = extraCream; note14 = finalNote; }
  if (id == 15) { qty15 += qty; extraTopping15 = extraCream; note15 = finalNote; }
  if (id == 16) { qty16 += qty; extraTopping16 = extraCream; note16 = finalNote; }
  if (id == 17) { qty17 += qty; extraTopping17 = extraCream; note17 = finalNote; }
  if (id == 18) { qty18 += qty; extraTopping18 = extraCream; note18 = finalNote; }
  if (id == 19) { qty19 += qty; extraTopping19 = extraCream; note19 = finalNote; }
  if (id == 20) { qty20 += qty; extraTopping20 = extraCream; note20 = finalNote; }
}

String orderItemsText() {
  String text = '';
  for (int i = 1; i <= 20; i++) {
    int q = qtyOf(i);
    if (q > 0) {
      String top = toppingOf(i) ? ' (+Sweet Cream)' : '';
      text += '${q}x ${foodNameOf(i)}$top\n';
    }
  }
  return text.trim();
}

// ---------- Orders & loyalty ----------
void confirmOrder({bool clearCartAfter = true}) {
  if (lastOrderNumber != '') {
    hist3Number = hist2Number;
    hist3Summary = hist2Summary;
    hist3Total = hist2Total;
    hist3PayStatus = hist2PayStatus;
    hist3DelivStatus = hist2DelivStatus;

    hist2Number = lastOrderNumber;
    hist2Summary = lastOrderItems;
    hist2Total = lastOrderTotal;
    hist2PayStatus = lastOrderPayStatus;
    hist2DelivStatus = lastOrderDeliveryStatus;
  }

  lastOrderNumber = 'CH${10000 + DateTime.now().millisecondsSinceEpoch % 90000}';
  lastOrderItems = orderItemsText();
  lastOrderSubtotal = subtotalPrice();
  lastOrderFee = deliveryFee();
  lastOrderDiscount = promoDiscount();
  lastOrderTotal = lastOrderSubtotal + lastOrderFee - lastOrderDiscount;
  if (lastOrderTotal < 0) lastOrderTotal = 0;

  lastOrderType = orderType;
  lastOrderLocation = orderType == 'Dine In'
      ? 'Table ${tableInput.trim()}'
      : deliveryAddress.trim();
  lastOrderPayment = paymentMethod;

  lastOrderPayStatus = paymentMethod == 'QRIS' ? 'PAID' : 'UNPAID';
  lastOrderDeliveryStatus = orderType == 'Delivery'
      ? 'Courier on the way'
      : 'Preparing for Table ${tableInput.trim()}';

  lastOrderPoints = lastOrderSubtotal ~/ 10000;
  loyaltyPoints += lastOrderPoints;
  totalOrders++;

  pushAppNotification(
    'Order $lastOrderNumber ($lastOrderPayStatus)',
    '$orderType • $lastOrderDeliveryStatus. Total ${formatRupiah(lastOrderTotal)}.',
    lastOrderPayStatus,
  );

if (clearCartAfter) {
  clearCart();
  tableInput = '';
  deliveryAddress = '';
  activePromoCode = '';
}
}

String memberLevel() {
  if (loyaltyPoints >= 150) return 'Rose Gold Member';
  if (loyaltyPoints >= 50) return 'Blossom Member';
  return 'Cherry Member';
}

String formatRupiah(int harga) {
  String angka = harga.toString();
  String hasil = '';
  for (int i = 0; i < angka.length; i++) {
    if (i > 0 && (angka.length - i) % 3 == 0) {
      hasil = '$hasil.';
    }
    hasil = '$hasil${angka[i]}';
  }
  return 'Rp $hasil';
}
