import '../core/api_client.dart';
import '../model/review.dart';

class ReviewService {
  final ApiClient apiClient;

  ReviewService(this.apiClient);

  Future<List<Review>> fetchReviewsForProduct(String productId) async {
    final list = await apiClient.getList('/comments', params: {'postId': productId.toString()});
    return list.map((e) => Review.fromJson(e)).toList();
  }
}
