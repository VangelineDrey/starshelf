import 'package:flutter/material.dart';
import '../models/item_model.dart';
import '../services/hive_item_service.dart';

class ItemProvider extends ChangeNotifier {
  // service untuk mengakses data
  final HiveItemService _service = HiveItemService();
  List<ItemModel> items = [];

  // variabel untuk filtering & sorting
  String? genreFilter;
  bool sortByRatingDesc = false;

  void loadAll() {
    items = _service.getAll();
    _sortAndFilter();
    notifyListeners();
  }

  // tambah item ke Hive
  Future<void> add(ItemModel item) async {
    await _service.addItem(item);
    loadAll();
  }

  // Update item berdasarkan index
  Future<void> update(int index, ItemModel item) async {
    await _service.updateItem(index, item);
    loadAll();
  }

  // hapus item dari Hive
  Future<void> delete(int index) async {
    await _service.deleteItem(index);
    loadAll();
  }

  // hapus item berdasarkan index
  Future<void> deleteItem(ItemModel item) async {
    final index = items.indexOf(item);
    if (index != -1) {
      await _service.deleteItem(index);
      loadAll();
    }
  }

  // Set genre filter
  void setGenreFilter(String? genre) {
    genreFilter = genre;
    _sortAndFilter();
    notifyListeners();
  }

  // Set sorting berdasarkan rating
  void toggleSortByRating() {
    sortByRatingDesc = !sortByRatingDesc;
    _sortAndFilter();
    notifyListeners();
  }

  // Mengurutkan dan memfilter data
  void _sortAndFilter() {
    final all = _service.getAll();
    List<ItemModel> list = all;
    if (genreFilter != null && genreFilter!.isNotEmpty) {
      list = list.where((i) => i.genre == genreFilter).toList();
    }
    if (sortByRatingDesc) {
      list.sort((a, b) => b.rating.compareTo(a.rating));
    } else {
      list.sort((a, b) => a.title.toLowerCase().compareTo(b.title.toLowerCase()));
    }
    items = list; // simpan hasil akhir untuk ditampilkan di UI
  }
}
