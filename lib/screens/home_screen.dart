import 'dart:io';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/item_model.dart';
import '../providers/item_provider.dart';
import '../theme/app_theme.dart';
import '../widgets/corgi_empty_state.dart';
import 'edit_item_screen.dart';

class HomePage extends StatefulWidget {
  const HomePage({Key? key}) : super(key: key);

  @override
  State<HomePage> createState() => _HomePageState();
}

// Daftar genre untuk filter
class _HomePageState extends State<HomePage>
    with SingleTickerProviderStateMixin {
  final List<String> _genres = [
    'All',
    'Fantasy',
    'Sci-Fi',
    'Drama',
    'Romance',
    'Comedy',
    'Other',
  ];

  late final AnimationController _fabAnim;

  @override
  void initState() {
    super.initState();
    _fabAnim = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _fabAnim.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // mengambil data dari provider
    final provider = Provider.of<ItemProvider>(context);
    final items = provider.items;

    return Scaffold(
      backgroundColor: AppColors.deepSpace,
      appBar: AppBar(
        titleSpacing: 16,
        backgroundColor: Colors.transparent,
        elevation: 0,
        // Judul StarShelf
        title: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(6),
              decoration: BoxDecoration(
                color: AppColors.nebulaPurple,
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Icon(
                Icons.star,
                color: AppColors.starGold,
                size: 18,
              ),
            ),
            const SizedBox(width: 12),
            const Text(
              'StarShelf',
              style: TextStyle(
                color: AppColors.starlightWhite,
                fontWeight: FontWeight.w700,
                fontSize: 20,
              ),
            ),
            const Spacer(),
          ],
        ),
      ),

      body: SafeArea(
        child: Column(
          children: [
            // subjudul
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.0, vertical: 8),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'Your cosmic collection of favorites ✨',
                  style: TextStyle(
                    color: AppColors.moonlightGray,
                    fontSize: 13.5,
                  ),
                ),
              ),
            ),

            // Filter sorting berdasarkan genre
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 16.0,
                vertical: 12,
              ),
              child: Row(
                children: [
                  // Dropdown filter genre
                  Expanded(
                    flex: 6,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.cosmicBlue,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: AppColors.stellarViolet.withOpacity(0.18),
                        ),
                      ),
                      child: Row(
                        children: [
                          const Icon(
                            Icons.filter_list,
                            color: AppColors.dimStar,
                            size: 18,
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: DropdownButtonHideUnderline(
                              child: DropdownButton<String>(
                                value: provider.genreFilter ?? 'All',
                                items: _genres.map((g) {
                                  return DropdownMenuItem(
                                    value: g,
                                    child: Text(
                                      g,
                                      style: const TextStyle(
                                        color: AppColors.starlightWhite,
                                      ),
                                    ),
                                  );
                                }).toList(),
                                // Mengatur filter genre
                                onChanged: (val) {
                                  if (val == null || val == 'All') {
                                    provider.setGenreFilter(null);
                                  } else {
                                    provider.setGenreFilter(val);
                                  }
                                },
                                dropdownColor: AppColors.cosmicBlue,
                                iconEnabledColor: AppColors.dimStar,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(width: 12),

                  // Button untuk mengubah metode sorting
                  Expanded(
                    flex: 4,
                    child: GestureDetector(
                      onTap: () => provider.toggleSortByRating(),
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 10,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.nebulaPurple,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Row(
                          children: [
                            const Icon(
                              Icons.sort,
                              color: AppColors.dimStar,
                              size: 18,
                            ),
                            const SizedBox(width: 8),
                            Text(
                              provider.sortByRatingDesc ? 'Rating' : 'Title',
                              style: const TextStyle(
                                color: AppColors.starlightWhite,
                              ),
                            ),
                            const Spacer(),
                            AnimatedSwitcher(
                              duration: const Duration(milliseconds: 300),
                              child: provider.sortByRatingDesc
                                  ? const Icon(
                                      Icons.star,
                                      color: AppColors.starGold,
                                      key: ValueKey('star'),
                                    )
                                  : const Icon(
                                      Icons.sort_by_alpha,
                                      color: AppColors.auroraCyan,
                                      key: ValueKey('alpha'),
                                    ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // Jumlah total item yang ada
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 20.0,
                vertical: 6,
              ),
              child: Row(
                children: [
                  Text(
                    '${items.length} items',
                    style: const TextStyle(color: AppColors.moonlightGray),
                  ),
                  const Spacer(),
                ],
              ),
            ),

            // List item
            Expanded(
              child: items.isEmpty
                  ? const Center(
                      child: CorgiEmptyState(
                        imageAsset: 'assets/images/cosmo_excited.png',
                      ),
                    )
                  : ListView.builder(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 12,
                      ),
                      itemCount: items.length,
                      itemBuilder: (context, idx) {
                        // menampilkan item berdasarkan index
                        final i = items[idx];
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 14.0),
                          child: BookCard(
                            model: i,
                            index: idx,
                            onEdit: () async {
                              final changed = await Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => EditItemScreen(
                                    isEditing: true,
                                    item: i,
                                    index: idx,
                                  ),
                                ),
                              );
                              // navigasi ke halaman edit
                              if (changed == true) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(content: Text('Updated ✅')), //notifikasi berhasil update data
                                );
                              }
                            },
                            // Dialog untuk konfirmasi hapus data
                            onDelete: () {
                              showDialog(
                                context: context,
                                builder: (_) =>
                                    _DeleteDialog(item: i, provider: provider),
                              );
                            },
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),

      floatingActionButton: ScaleTransition(
        scale: Tween<double>(begin: 0.98, end: 1.06).animate(_fabAnim),
        child: FloatingActionButton(
          backgroundColor: Colors.transparent,
          elevation: 8,
          onPressed: () async {
            final created = await Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => const EditItemScreen(isEditing: false),
              ),
            );
            // pindah ke halaman tambah item baru
            if (created == true) {
              ScaffoldMessenger.of(
                context,
              ).showSnackBar(const SnackBar(content: Text('Saved ✨'))); //
            }
          },
          child: Container(
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [AppColors.cosmicPink, AppColors.starGold],
              ),
              borderRadius: BorderRadius.circular(28),
            ),
            padding: const EdgeInsets.all(10),
            child: const Icon(Icons.add, color: AppColors.deepSpace, size: 30),
          ),
        ),
      ),
    );
  }
}

/// Pop-up konfirmasi hapus item
class _DeleteDialog extends StatelessWidget {
  final ItemModel item;
  final ItemProvider provider;

  const _DeleteDialog({required this.item, required this.provider});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Card(
        color: AppColors.cosmicBlue,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
        child: Padding(
          padding: const EdgeInsets.all(18),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Image.asset('assets/images/cosmo_sad.png', height: 86),
              const SizedBox(height: 12),
              const Text(
                'Delete this item?',
                style: TextStyle(
                  color: AppColors.starlightWhite,
                  fontSize: 18,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 12),
              const Text(
                'Cosmo is sad… are you sure?',
                style: TextStyle(color: AppColors.moonlightGray),
              ),
              const SizedBox(height: 18),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  TextButton(
                    child: const Text(
                      'Cancel',
                      style: TextStyle(color: AppColors.dimStar),
                    ),
                    onPressed: () => Navigator.pop(context),
                  ),
                  const SizedBox(width: 12),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.redGiant,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: const Text('Delete'),
                    onPressed: () async {
                      await provider.deleteItem(item);
                      Navigator.pop(context);

                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          backgroundColor: AppColors.nebulaPurple,
                          behavior: SnackBarBehavior.floating,
                          content: Row(
                            children: [
                              Image.asset(
                                'assets/images/cosmo_sad.png',
                                height: 26,
                              ),
                              const SizedBox(width: 10),
                              const Text('Item deleted..'),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Book Card Widget
class BookCard extends StatelessWidget {
  final ItemModel model;
  final int index;
  final VoidCallback onDelete;
  final VoidCallback onEdit;

  const BookCard({
    super.key,
    required this.model,
    required this.index,
    required this.onDelete,
    required this.onEdit,
  });

  @override
  Widget build(BuildContext context) {
    final m = model;
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.nebulaPurple,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          /// Cover
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: m.coverPath == null
                ? Container(
                    width: 74,
                    height: 100,
                    color: AppColors.cosmicBlue,
                    child: const Icon(Icons.book, color: AppColors.dimStar),
                  )
                : Image.file(
                    File(m.coverPath!),
                    width: 74,
                    height: 100,
                    fit: BoxFit.cover,
                  ),
          ),
          const SizedBox(width: 12),

          /// Main Info
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // title + actions
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        m.title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: AppColors.starlightWhite,
                          fontWeight: FontWeight.w700,
                          fontSize: 16,
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    _actionButton(Icons.edit, onEdit),
                    const SizedBox(width: 8),
                    _actionButton(Icons.delete, onDelete),
                  ],
                ),
                const SizedBox(height: 8),

                /// type + genre + rating
                Row(
                  children: [
                    // Type Label
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 5,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.starGold.withOpacity(0.18),
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: Text(
                        m.type.toUpperCase(), // BOOK / MOVIE
                        style: const TextStyle(
                          color: AppColors.starGold,
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),

                    const SizedBox(width: 8),

                    // Genre Label
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 5,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.auroraCyan.withOpacity(0.12),
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: Text(
                        m.genre,
                        style: const TextStyle(
                          color: AppColors.auroraCyan,
                          fontSize: 12,
                        ),
                      ),
                    ),

                    const SizedBox(width: 12),
                    _stars(m.rating),
                  ],
                ),

                const SizedBox(height: 8),
                Text(
                  m.notes ?? '',
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(color: AppColors.moonlightGray),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _stars(double r) {
    final whole = r.round();
    return Row(
      children: List.generate(
        5,
        (i) => Icon(
          i < whole ? Icons.star : Icons.star_border,
          color: i < whole ? AppColors.starGold : AppColors.dimStar,
          size: 14,
        ),
      ),
    );
  }

  Widget _actionButton(IconData icon, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(6),
        decoration: BoxDecoration(
          color: AppColors.cosmicBlue,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Icon(icon, size: 16, color: AppColors.starlightWhite),
      ),
    );
  }
}
