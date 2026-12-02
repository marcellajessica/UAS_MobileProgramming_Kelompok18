
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';


class DatabaseHelper {
  static final DatabaseHelper instance = DatabaseHelper._init();

  static Database? _database;

  DatabaseHelper._init();

  Future<Database> get database async {
    if (_database != null) return _database!;

    _database = await _initDB('cherinette.db');
    return _database!;
  }

  Future<Database> _initDB(String fileName) async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, fileName);

    return await openDatabase(
      path,
      version: 1,
      onCreate: _createDB,
    );
  }

  Future<void> _createDB(Database db, int version) async {
    await db.execute('''
      CREATE TABLE users (
        email TEXT PRIMARY KEY,
        name TEXT NOT NULL,
        total_orders INTEGER DEFAULT 0,
        loyalty_points INTEGER DEFAULT 0
      )
    ''');

    await db.execute('''
      CREATE TABLE favorites (
        email TEXT NOT NULL,
        food_id INTEGER NOT NULL,
        PRIMARY KEY (email, food_id)
      )
    ''');

    await db.execute('''
      CREATE TABLE cart (
        email TEXT NOT NULL,
        food_id INTEGER NOT NULL,
        quantity INTEGER NOT NULL,
        note TEXT,
        extra_topping INTEGER DEFAULT 0,
        PRIMARY KEY (email, food_id)
      )
    ''');

    await db.execute('''
      CREATE TABLE orders (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        email TEXT NOT NULL,
        order_number TEXT NOT NULL,
        order_type TEXT,
        location TEXT,
        payment_method TEXT,
        payment_status TEXT,
        delivery_status TEXT,
        subtotal INTEGER,
        fee INTEGER,
        discount INTEGER,
        total INTEGER,
        points INTEGER,
        created_at TEXT
      )
    ''');

    await db.execute('''
      CREATE TABLE order_items (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        order_id INTEGER NOT NULL,
        food_id INTEGER NOT NULL,
        food_name TEXT NOT NULL,
        quantity INTEGER NOT NULL,
        unit_price INTEGER NOT NULL,
        note TEXT,
        extra_topping INTEGER DEFAULT 0
      )
    ''');

    await db.execute('''
      CREATE TABLE notifications (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        email TEXT NOT NULL,
        title TEXT NOT NULL,
        body TEXT NOT NULL,
        tag TEXT,
        created_at TEXT,
        is_read INTEGER DEFAULT 0
      )
    ''');
  }

  // =========================
  // USER
  // =========================

  Future<void> saveUser({
    required String email,
    required String name,
    int totalOrders = 0,
    int loyaltyPoints = 0,
  }) async {
    final db = await database;

    await db.insert(
      'users',
      {
        'email': email,
        'name': name,
        'total_orders': totalOrders,
        'loyalty_points': loyaltyPoints,
      },
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<Map<String, dynamic>?> getUser(String email) async {
    final db = await database;

    final result = await db.query(
      'users',
      where: 'email = ?',
      whereArgs: [email],
      limit: 1,
    );

    if (result.isEmpty) return null;

    return result.first;
  }

  Future<void> updateUser({
    required String email,
    required String name,
    required int totalOrders,
    required int loyaltyPoints,
  }) async {
    final db = await database;

    await db.insert(
      'users',
      {
        'email': email,
        'name': name,
        'total_orders': totalOrders,
        'loyalty_points': loyaltyPoints,
      },
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  // =========================
  // FAVORITES
  // =========================

  Future<void> addFavorite({
    required String email,
    required int foodId,
  }) async {
    final db = await database;

    await db.insert(
      'favorites',
      {
        'email': email,
        'food_id': foodId,
      },
      conflictAlgorithm: ConflictAlgorithm.ignore,
    );
  }

  Future<void> removeFavorite({
    required String email,
    required int foodId,
  }) async {
    final db = await database;

    await db.delete(
      'favorites',
      where: 'email = ? AND food_id = ?',
      whereArgs: [email, foodId],
    );
  }

  Future<List<int>> getFavorites(String email) async {
    final db = await database;

    final result = await db.query(
      'favorites',
      columns: ['food_id'],
      where: 'email = ?',
      whereArgs: [email],
    );

    return result
        .map((row) => row['food_id'] as int)
        .toList();
  }

  // =========================
  // ORDER HISTORY
  // =========================

  Future<int> saveOrder({
    required String email,
    required String orderNumber,
    required String orderType,
    required String location,
    required String paymentMethod,
    required String paymentStatus,
    required String deliveryStatus,
    required int subtotal,
    required int fee,
    required int discount,
    required int total,
    required int points,
    required List<Map<String, dynamic>> items,
  }) async {
    final db = await database;

    return await db.transaction((txn) async {
      final orderId = await txn.insert(
        'orders',
        {
          'email': email,
          'order_number': orderNumber,
          'order_type': orderType,
          'location': location,
          'payment_method': paymentMethod,
          'payment_status': paymentStatus,
          'delivery_status': deliveryStatus,
          'subtotal': subtotal,
          'fee': fee,
          'discount': discount,
          'total': total,
          'points': points,
          'created_at': DateTime.now().toIso8601String(),
        },
      );

      for (final item in items) {
        await txn.insert(
          'order_items',
          {
            'order_id': orderId,
            'food_id': item['food_id'],
            'food_name': item['food_name'],
            'quantity': item['quantity'],
            'unit_price': item['unit_price'],
            'note': item['note'],
            'extra_topping': item['extra_topping'],
          },
        );
      }

      return orderId;
    });
  }

  Future<List<Map<String, dynamic>>> getOrders(String email) async {
    final db = await database;

    return await db.query(
      'orders',
      where: 'email = ?',
      whereArgs: [email],
      orderBy: 'id DESC',
    );
  }

  Future<List<Map<String, dynamic>>> getOrderItems(int orderId) async {
    final db = await database;

    return await db.query(
      'order_items',
      where: 'order_id = ?',
      whereArgs: [orderId],
      orderBy: 'id ASC',
    );
  }
}
