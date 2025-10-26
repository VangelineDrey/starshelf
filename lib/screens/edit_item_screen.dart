import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';

import '../models/item_model.dart';
import '../providers/item_provider.dart';
import '../theme/app_theme.dart';

class EditItemScreen extends StatefulWidget {
  final bool isEditing;
  final ItemModel? item;
  final int? index;

  const EditItemScreen({
    Key? key,
    required this.isEditing,
    this.item,
    this.index,
  }) : super(key: key);

  @override
  State<EditItemScreen> createState() => _EditItemScreenState();
}

class _EditItemScreenState extends State<EditItemScreen> {
  final _formKey = GlobalKey<FormState>(); // validasi form input
  final _titleCtrl = TextEditingController(); // controller judul
  final _notesCtrl = TextEditingController(); // controller catatan

  final List<String> _genres = [
    'Fantasy',
    'Sci-Fi',
    'Drama',
    'Romance',
    'Comedy',
    'Other',
  ];
  String _type = 'Book';
  String _genre = 'Fantasy';
  double _rating = 0; // rating 0 berarti tidak memberikan rating
  String? _coverPath;

  final ImagePicker _picker =
      ImagePicker(); // untuk mengambil gambar dari gallery

  @override
  void initState() {
    // ketika berada di mode edit, isi field dengan data yang ada
    super.initState();
    if (widget.isEditing && widget.item != null) {
      _titleCtrl.text = widget.item!.title;
      _notesCtrl.text = widget.item!.notes ?? '';
      _genre = widget.item!.genre;
      _rating = widget.item!.rating;
      _coverPath = widget.item!.coverPath;
      _type = widget.item!.type;
    }
  }

  @override
  void dispose() {
    // hapus controller ketika tidak digunakan
    _titleCtrl.dispose();
    _notesCtrl.dispose();
    super.dispose();
  }

  Future<void> _pickImageFromGallery() async {
    final picked = await _picker.pickImage(
      source: ImageSource.gallery,
      maxWidth: 1200,
    );
    if (picked != null) {
      setState(() => _coverPath = picked.path);
    }
  }

  // Aksi ketika bintang rating disentuh
  void _onStarTap(int starIndex) {
    final tappedRating = (starIndex + 1).toDouble();
    if (_rating == tappedRating) {
      // Jika tap rating yang sama → tampilkan dialog konfirmasi hapus rating
      showDialog(
        context: context,
        builder: (_) => Center(
          child: Card(
            color: AppColors.cosmicBlue,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            child: Padding(
              padding: const EdgeInsets.all(18.0),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Image.asset('assets/images/cosmo_sad.png', height: 80),
                  const SizedBox(height: 12),
                  const Text(
                    'Remove rating?',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                      color: AppColors.starlightWhite,
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Cosmo will be sad… do you want to clear the rating?',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: AppColors.moonlightGray),
                  ),
                  const SizedBox(height: 14),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      TextButton(
                        onPressed: () => Navigator.pop(context),
                        child: const Text(
                          'Cancel',
                          style: TextStyle(color: AppColors.dimStar),
                        ),
                      ),
                      const SizedBox(width: 8),
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.redGiant,
                        ),
                        onPressed: () {
                          setState(() => _rating = 0);
                          Navigator.pop(context);
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text('Rating cleared')),
                          );
                        },
                        child: const Text('Clear'),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      );
    } else {
      setState(() => _rating = tappedRating);
    }
  }

  // Simpan data ke Hive
  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return; // validasi form

    final model = ItemModel(
      title: _titleCtrl.text.trim(),
      genre: _genre,
      rating: _rating,
      notes: _notesCtrl.text.trim().isEmpty ? null : _notesCtrl.text.trim(),
      coverPath: _coverPath,
      type: _type,
    );

    final provider = Provider.of<ItemProvider>(context, listen: false);
    // mode edit = update data, jika tidak = tambah data
    if (widget.isEditing && widget.index != null) {
      await provider.update(widget.index!, model);
    } else {
      // mode tambah = tambah data
      await provider.add(model);
    }

    Navigator.of(context).pop(true);
  }

  // widget pilihan Book/Movie
  Widget _buildTypeToggle() {
    Widget tile(String label, IconData icon, bool active, VoidCallback onTap) {
      return Expanded(
        child: GestureDetector(
          onTap: onTap,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 220),
            padding: const EdgeInsets.symmetric(vertical: 16),
            decoration: BoxDecoration(
              color: active ? AppColors.nebulaPurple : AppColors.cosmicBlue,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: active
                    ? AppColors.starGold.withOpacity(0.16)
                    : AppColors.stellarViolet.withOpacity(0.06),
              ),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  icon,
                  size: 20,
                  color: active ? AppColors.starGold : AppColors.starlightWhite,
                ),
                const SizedBox(height: 8),
                Text(
                  label,
                  style: TextStyle(
                    color: active
                        ? AppColors.starGold
                        : AppColors.starlightWhite,
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    }

    return Row(
      children: [
        tile(
          'Book',
          Icons.book,
          _type == 'Book',
          () => setState(() => _type = 'Book'),
        ),
        const SizedBox(width: 12),
        tile(
          'Movie',
          Icons.movie,
          _type == 'Movie',
          () => setState(() => _type = 'Movie'),
        ),
      ],
    );
  }

  // Widget rating bintang
  Widget _buildStarRating() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: AppColors.cosmicBlue,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          Row(
            mainAxisSize: MainAxisSize.min,
            children: List.generate(5, (i) {
              final isOn = i < _rating.round();
              return GestureDetector(
                onTap: () => _onStarTap(i),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 6),
                  child: Icon(
                    isOn ? Icons.star : Icons.star_border,
                    color: isOn ? AppColors.starGold : AppColors.dimStar,
                    size: 30,
                  ),
                ),
              );
            }),
          ),
          const SizedBox(height: 8),
          // keterangan rating
          Text(
            _rating == 0
                ? 'No rating yet'
                : _rating == 1
                ? 'Not my favourite'
                : _rating == 2
                ? 'Could be better'
                : _rating == 3
                ? 'Pretty good'
                : _rating == 4
                ? 'I like it'
                : 'Loved it!',
            style: const TextStyle(color: AppColors.moonlightGray),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final topPadding = MediaQuery.of(context).padding.top + 12;

    return Scaffold(
      backgroundColor: AppColors.deepSpace,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Row(
          children: const [
            Icon(Icons.star, color: AppColors.starGold),
            SizedBox(width: 10),
            Text(
              'Add to Shelf',
              style: TextStyle(color: AppColors.starlightWhite),
            ),
          ],
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.starlightWhite),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Padding(
        padding: EdgeInsets.fromLTRB(16, topPadding, 16, 16),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              // Pilih tipe Book/Movie
              const Text(
                'Type',
                style: TextStyle(color: AppColors.moonlightGray),
              ),
              const SizedBox(height: 8),
              _buildTypeToggle(),
              const SizedBox(height: 18),

              // Isi judul/title
              const Text(
                'Title *',
                style: TextStyle(color: AppColors.moonlightGray),
              ),
              const SizedBox(height: 8),
              TextFormField(
                controller: _titleCtrl,
                style: const TextStyle(color: AppColors.starlightWhite),
                decoration: InputDecoration(
                  filled: true,
                  fillColor: AppColors.cosmicBlue,
                  hintText: 'Enter title...',
                  hintStyle: const TextStyle(color: AppColors.dimStar),
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 14,
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide.none,
                  ),
                ),
                validator: (v) =>
                    (v == null || v.trim().isEmpty) ? 'Title required' : null,
              ),
              const SizedBox(height: 14),

              // Pilih genre
              const Text(
                'Genre',
                style: TextStyle(color: AppColors.moonlightGray),
              ),
              const SizedBox(height: 8),
              Container(
                decoration: BoxDecoration(
                  color: AppColors.cosmicBlue,
                  borderRadius: BorderRadius.circular(12),
                ),
                padding: const EdgeInsets.symmetric(horizontal: 12),
                child: DropdownButtonHideUnderline(
                  child: DropdownButton<String>(
                    value: _genre,
                    dropdownColor: AppColors.cosmicBlue,
                    items: _genres
                        .map(
                          (g) => DropdownMenuItem(
                            value: g,
                            child: Text(
                              g,
                              style: const TextStyle(
                                color: AppColors.starlightWhite,
                              ),
                            ),
                          ),
                        )
                        .toList(),
                    onChanged: (val) => setState(() => _genre = val ?? _genre),
                    iconEnabledColor: AppColors.dimStar,
                  ),
                ),
              ),
              const SizedBox(height: 14),

              // Berikan rating
              const Text(
                'Rating',
                style: TextStyle(color: AppColors.moonlightGray),
              ),
              const SizedBox(height: 8),
              _buildStarRating(),
              const SizedBox(height: 14),

              // Pilih gambar cover (dari gallery)
              const Text(
                'Cover Image (optional)',
                style: TextStyle(color: AppColors.moonlightGray),
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  // jika tidak ada, maka defaultnya adalah placecholder saja
                  _coverPath == null
                      ? Container(
                          width: 84,
                          height: 110,
                          decoration: BoxDecoration(
                            color: AppColors.cosmicBlue,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: const Icon(
                            Icons.photo,
                            color: AppColors.dimStar,
                            size: 36,
                          ),
                        )
                      : ClipRRect(
                          borderRadius: BorderRadius.circular(12),
                          child: Image.file(
                            File(_coverPath!),
                            width: 84,
                            height: 110,
                            fit: BoxFit.cover,
                          ),
                        ),
                  const SizedBox(width: 12),
                  ElevatedButton.icon(
                    onPressed: _pickImageFromGallery,
                    icon: const Icon(Icons.photo_library),
                    label: const Text('Choose from Gallery'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.nebulaPurple,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 14,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 14),

              // Input catatan tambahan
              const Text(
                'Notes (optional)',
                style: TextStyle(color: AppColors.moonlightGray),
              ),
              const SizedBox(height: 8),
              TextFormField(
                controller: _notesCtrl,
                style: const TextStyle(color: AppColors.starlightWhite),
                maxLines: null,
                minLines: 1,
                decoration: InputDecoration(
                  filled: true,
                  fillColor: AppColors.cosmicBlue,
                  hintText: 'What did you love about it? Any memorable quotes?',
                  hintStyle: const TextStyle(color: AppColors.dimStar),
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 12,
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
              const SizedBox(height: 20),

              // Button untuk simpan data
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _save,
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    backgroundColor: AppColors.starGold, // fallback color
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                  child: Ink(
                    decoration: BoxDecoration(
                      color: AppColors.starGold,
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Container(
                      alignment: Alignment.center,
                      height: 44,
                      child: const Text(
                        'Add to Shelf',
                        style: TextStyle(
                          color: AppColors.deepSpace,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
