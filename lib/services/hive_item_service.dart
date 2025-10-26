import 'package:hive/hive.dart';
import '../models/item_model.dart';

class HiveItemService {
  // nama box yang digunakan untuk menyimpan data di Hive
  static const String boxName = 'itemsBox';

  // mengambil box dari hive
  Box<ItemModel> get _box => Hive.box<ItemModel>(boxName);

  // mengambil semua item dari hive sebagai List
  List<ItemModel> getAll() => _box.values.toList();

  // menambahkan item baru ke hive
  Future<void> addItem(ItemModel item) async {
    await _box.add(item);
  }

  // update item berdasarkan index
  Future<void> updateItem(int index, ItemModel item) async {
    await _box.putAt(index, item);
  }

  // menghapus item berdasarkan index
  Future<void> deleteItem(int index) async {
    await _box.deleteAt(index);
  }

  // menghapus semua item
  Future<void> clearAll() async {
    await _box.clear();
  }
}
