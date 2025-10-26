import 'package:hive/hive.dart';

part 'item_model.g.dart';

@HiveType(typeId: 0) // set tipe data yang unik
class ItemModel {
  // Title (wajib diisi)
  @HiveField(0)
  String title;

  // Genre
  @HiveField(1)
  String genre;

  // Rating
  @HiveField(2)
  double rating;

  // Notes/catatan (opsional)
  @HiveField(3)
  String? notes;

  // Path untuk gambar cover (opsional)
  @HiveField(4)
  String? coverPath;

  // Tipe (Book/Movie)
  @HiveField(5)
  String type;

  // Constructor untuk membuat instance baru
  ItemModel({
    required this.title,
    required this.genre,
    required this.rating,
    required this.type,
    this.notes,
    this.coverPath,
  });
}
