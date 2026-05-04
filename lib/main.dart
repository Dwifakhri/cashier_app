import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:cashier_app/core.dart';
import 'models/product.dart';
import 'models/category.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // 🔥 INIT HIVE
  await Hive.initFlutter();

  // 🔥 OPEN BOX
  await Hive.openBox<Product>('products');
  await Hive.openBox<Category>('categories');
  runApp(
    MultiProvider(providers: [
    ChangeNotifierProvider(create: (_) => MainNavigationController()),
    ChangeNotifierProvider(create: (_) => ProductController()),
    ChangeNotifierProvider(create: (_) => CategoryController()),
  ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Cashier App',
      theme: AppTheme.lightTheme,
      home: const MainNavigation(),
    );
  }
}



