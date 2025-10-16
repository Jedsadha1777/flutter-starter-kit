import '../../core/api/api_client.dart';
import '../../core/constants/api_endpoints.dart';
import '../models/article_model.dart';

class ApiService {
  final ApiClient _client = ApiClient();

  Future<Map<String, dynamic>> login(String email, String password) async {
    return await _client.post(ApiEndpoints.login, {
      'email': email,
      'password': password,
    });
  }

  Future<void> changePassword(String oldPassword, String newPassword) async {
    await _client.post(ApiEndpoints.changePassword, {
      'old_password': oldPassword,
      'new_password': newPassword,
    });
  }

  Future<List<ArticleModel>> getArticles() async {
    final response = await _client.get(ApiEndpoints.articles);
    final List<dynamic> data = response['data'];
    return data.map((json) => ArticleModel.fromJson(json)).toList();
  }

  Future<ArticleModel> getArticleDetail(int id) async {
    final response = await _client.get('${ApiEndpoints.articleDetail}/$id');
    return ArticleModel.fromJson(response['data']);
  }

  Future<void> markAsRead(int id) async {
    await _client.post('${ApiEndpoints.markAsRead}/$id/read', {});
  }

  Future<List<ArticleModel>> getHistory() async {
    final response = await _client.get(ApiEndpoints.history);
    final List<dynamic> data = response['data'];
    return data.map((json) => ArticleModel.fromJson(json)).toList();
  }

  Future<void> sendContact(Map<String, String> data) async {
    await _client.post(ApiEndpoints.contact, data);
  }
}