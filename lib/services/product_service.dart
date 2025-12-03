import '../core/api_client.dart';
import '../model/product.dart';

class ProductService {
  final ApiClient apiClient;

  static const kPosts = "/posts";

  ProductService(this.apiClient);

  Future<List<Product>> fetchProducts(int page, {int limit = 20}) async {
    final list = await apiClient.getList(kPosts, params: {'_page': page.toString(), '_limit': limit.toString()});
    return list.map((e) => Product.fromJson(e)).toList();
  }

  Future<Product> fetchProductDetail(String id) async {
    final json = await apiClient.getOne('$kPosts/$id');
    return Product.fromJson(json);
  }
}
