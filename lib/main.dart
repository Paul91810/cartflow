import 'package:cartflow/core/theme/app_theme.dart';
import 'package:cartflow/data/repositories/home_repo.dart';
import 'package:cartflow/data/services/home_services.dart';
import 'package:cartflow/view%20models/providers/cart_view_model.dart';
import 'package:cartflow/view%20models/providers/home_view_model.dart';
import 'package:cartflow/view%20models/providers/theme_notifier_provider.dart';
import 'package:cartflow/view%20models/screens/home_screen.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:hive_flutter/hive_flutter.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();
  await Hive.openBox('settings');
   await Hive.openBox("cartBox");
    await Hive.openBox('productsBox');
 final productService = ProductService();
  final productRepository = HomeRepo(productService);

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => ThemeNotifier()),
         ChangeNotifierProvider(create: (_) =>  ProductViewModel(productRepository)..loadProducts(),),
         ChangeNotifierProvider(
          create: (_) => CartViewModel(),
        ),
       
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<ThemeNotifier>(
      builder: (context, themeNotifier, child) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'Tokenizer',
          theme: AppTheme.lightTheme(context),
          darkTheme: AppTheme.darkTheme(context),
          themeMode: themeNotifier.themeMode, 
          home: const HomePage(),
        );
      },
    );
  }
}
