import '../core/api_client.dart';
import '../model/user.dart';

class UserService {
  final ApiClient apiClient;

  UserService(this.apiClient);

  Future<List<User>> fetchUsers() async {
    final list = await apiClient.getList('/users');
    return list.map((e) => User.fromJson(e)).toList();
  }
}
