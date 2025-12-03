import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'core/api_client.dart';
import 'providers/product_list_provider.dart';
import 'providers/favourites_provider.dart';
import 'screens/product_list_screen.dart';
import 'services/product_service.dart';
import 'services/user_service.dart';
import 'repositories/product_repository.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final prefs = await SharedPreferences.getInstance();

  final apiClient = ApiClient();
  final productService = ProductService(apiClient);
  final userService = UserService(apiClient);
  final productRepo = ProductRepository(productService, userService);

  runApp(MyApp(prefs: prefs, productRepository: productRepo));
}

class MyApp extends StatelessWidget {
  final SharedPreferences prefs;
  final ProductRepository productRepository;

  const MyApp({super.key, required this.prefs, required this.productRepository});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => ProductListProvider(productRepository)),
        ChangeNotifierProvider(create: (_) => FavouritesProvider(prefs)),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'E-Commerce Demo',
        theme: ThemeData(primarySwatch: Colors.blue),
        home: const ProductListScreen(),
      ),
    );
  }
}
