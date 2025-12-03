import '../model/product.dart';
import '../model/user.dart';
import '../services/product_service.dart';
import '../services/user_service.dart';

class ProductRepository {
  final ProductService productService;
  final UserService userService;

  List<User>? _cachedUsers;

  ProductRepository(this.productService, this.userService);

  Future<List<Product>> getProducts(int page) {
    return productService.fetchProducts(page);
  }

  Future<Map<String, User>> getUserMap() async {
    _cachedUsers ??= await userService.fetchUsers();
    return {for (final user in _cachedUsers!) user.id: user};
  }
}
