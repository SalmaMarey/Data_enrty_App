import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:uuid/uuid.dart';
import '../models/shopping_item.dart';
import '../services/hive_service.dart';
import 'shopping_state.dart';

class ShoppingCubit extends Cubit<ShoppingState> {
  ShoppingCubit() : super(ShoppingInitial());

  void loadItems() {
    emit(ShoppingLoading());
    try {
      final box = HiveService.shoppingBox;
      final items = box.values.toList();
      emit(ShoppingLoaded(items));
    } catch (e) {
      emit(ShoppingError('Failed to load items.'));
    }
  }

  void addItem(String name) async {
    if (name.trim().isEmpty) return;

    try {
      final box = HiveService.shoppingBox;
      final newItem = ShoppingItem(
        id: const Uuid().v4(),
        name: name.trim(),
      );
      
      await box.put(newItem.id, newItem);
      
      // Reload items to update state
      final items = box.values.toList();
      emit(ShoppingLoaded(items));
    } catch (e) {
      emit(ShoppingError('Failed to add item.'));
    }
  }

  void deleteItem(String id) async {
    try {
      final box = HiveService.shoppingBox;
      await box.delete(id);
      
      // Reload items to update state
      final items = box.values.toList();
      emit(ShoppingLoaded(items));
    } catch (e) {
      emit(ShoppingError('Failed to delete item.'));
    }
  }
}
