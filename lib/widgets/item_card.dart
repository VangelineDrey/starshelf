import 'dart:io';

import 'package:flutter/material.dart';

import '../models/item_model.dart';
import '../theme/app_theme.dart';

class ItemCard extends StatelessWidget {
  final ItemModel model;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  const ItemCard({
    Key? key,
    required this.model,
    required this.onEdit,
    required this.onDelete,
  }) : super(key: key);

  // menampilkan cover image jika tersedia, dan jika null hanya akan ada placeholder
  Widget _buildCover() {
    if (model.coverPath == null) {
      return Container(
        width: 80,
        height: 100,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          color: const Color(0xFF16202A),
        ),
        child: const Icon(Icons.photo, size: 36, color: Colors.white30),
      );
    } else {
      return ClipRRect(
        borderRadius: BorderRadius.circular(10),
        child: Image.file(
          // mengambil gambar dari model (path lokal)
          File(model.coverPath!),
          width: 80,
          height: 100,
          fit: BoxFit.cover,
        ),
      );
    }
  }

  // rating dalam bentuk bintang (maksimal 5 bintang)
  Widget _buildRatingStars(double rating) {
    final whole = rating.round();
    return Row(
      children: List.generate(
        5,
        (i) => Icon(
          i < whole ? Icons.star : Icons.star_border,
          size: 16,
          color: Colors.amber,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          children: [
            _buildCover(),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    model.title,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                  const SizedBox(height: 6),
                  // judul & rating bintang
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          model.title,
                          style: Theme.of(context).textTheme.titleMedium!
                              .copyWith(fontWeight: FontWeight.bold),
                        ),
                      ),

                      // ✅ Rating (still on the right)
                      Row(
                        children: List.generate(
                          model.rating.round(),
                          (_) => const Icon(Icons.star, size: 16),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 6),

                  // badge untuk Book/Movie
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.cosmicPink.withOpacity(0.15),
                      // subtle background
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: AppColors.cosmicPink),
                    ),
                    child: Text(
                      model.type ?? 'Book', // <-- IMPORTANT: Type from ItemModel
                      style: TextStyle(
                        color: AppColors.cosmicPink,
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  // menampilkan note
                  if (model.notes != null && model.notes!.isNotEmpty) ...[
                    const SizedBox(height: 8),
                    Text(
                      model.notes!,
                      maxLines: 3,
                      // memotong teks jika terlalu panjang
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ],
              ),
            ),
            // Tombol edit dan delete
            Column(
              children: [
                IconButton(icon: const Icon(Icons.edit), onPressed: onEdit),
                IconButton(icon: const Icon(Icons.delete), onPressed: onDelete),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
