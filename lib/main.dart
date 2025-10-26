import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:provider/provider.dart';

import 'models/item_model.dart';
import 'providers/item_provider.dart';
import 'screens/home_screen.dart';
import 'theme/app_theme.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Inisialisasi Hive & adapter untuk ItemModel
  await Hive.initFlutter();
  Hive.registerAdapter(ItemModelAdapter());
  await Hive.openBox<ItemModel>('itemsBox');

  runApp(const StarShelfApp());
}

class StarShelfApp extends StatelessWidget {
  const StarShelfApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      // Provider untuk ItemProvider
      create: (_) => ItemProvider()..loadAll(),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'StarShelf',
        theme: AppTheme.darkTheme,
        home: const HomePage(),
      ),
    );
  }
}
