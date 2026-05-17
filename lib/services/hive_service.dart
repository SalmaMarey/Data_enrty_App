import 'package:hive_flutter/hive_flutter.dart';
import '../models/shopping_item.dart';

class HiveService {
  static const String shoppingBoxName = 'shopping_box';

  static Future<void> init() async {
    await Hive.initFlutter();
    Hive.registerAdapter(ShoppingItemAdapter());
    await Hive.openBox<ShoppingItem>(shoppingBoxName);
  }

  static Box<ShoppingItem> get shoppingBox => Hive.box<ShoppingItem>(shoppingBoxName);
}
