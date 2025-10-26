import 'package:flutter/material.dart';

class CorgiEmptyState extends StatelessWidget {
  final String message;
  final String imageAsset;

  const CorgiEmptyState({
    Key? key,
    this.message = 'Your shelf is empty — add a favorite to get started!',
    this.imageAsset = 'assets/images/cosmo_excited.png',
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // UI simple ketika belum ada data yang ditambahkan
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Image.asset(imageAsset, width: 180, height: 220),
        const SizedBox(height: 18),
        Text(message, textAlign: TextAlign.center, style: const TextStyle(fontSize: 16)),
      ],
    );
  }
}
