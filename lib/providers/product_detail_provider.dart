import 'package:e_commerce/providers/product_list_provider.dart';
import 'package:flutter/cupertino.dart';
import '../model/product.dart';
import '../model/review.dart';
import '../services/product_service.dart';
import '../services/review_service.dart';

class ProductDetailProvider extends ChangeNotifier {
  final ProductService productService;
  final ReviewService reviewService;

  Product? product;
  List<Review> reviews = [];
  Status status = Status.initial;
  String? errorMessage;

  ProductDetailProvider(this.productService, this.reviewService);

  Future<void> load(String productId) async {
    status = Status.loading;
    notifyListeners();

    try {
      product = await productService.fetchProductDetail(productId);
      reviews = await reviewService.fetchReviewsForProduct(productId);
      status = Status.success;
    } catch (e) {
      status = Status.error;
      errorMessage = e.toString();
    }
    notifyListeners();
  }

  void addLocalReview(String name, String email, String body) {
    final newReview = Review(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      postId: product!.id,
      name: name,
      email: email,
      body: body,
      isLocal: true,
     );
    reviews.insert(0, newReview);
    notifyListeners();
  }
}
