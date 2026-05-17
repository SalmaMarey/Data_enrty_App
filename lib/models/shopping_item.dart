import 'package:hive/hive.dart';

/// Represents a single item in the shopping list.
class ShoppingItem {
  final String id;
  final String name;

  ShoppingItem({
    required this.id,
    required this.name,
  });
}

/// Manual TypeAdapter for ShoppingItem to avoid build_runner overhead.
class ShoppingItemAdapter extends TypeAdapter<ShoppingItem> {
  @override
  final int typeId = 0;

  @override
  ShoppingItem read(BinaryReader reader) {
    return ShoppingItem(
      id: reader.readString(),
      name: reader.readString(),
    );
  }

  @override
  void write(BinaryWriter writer, ShoppingItem obj) {
    writer.writeString(obj.id);
    writer.writeString(obj.name);
  }
}
