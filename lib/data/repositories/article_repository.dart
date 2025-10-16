import '../models/article_model.dart';
import '../services/api_service.dart';

class ArticleRepository {
  final ApiService _apiService = ApiService();

  Future<List<ArticleModel>> getArticles() async {
    return await _apiService.getArticles();
  }

  Future<ArticleModel> getArticleDetail(int id) async {
    return await _apiService.getArticleDetail(id);
  }

  Future<void> markAsRead(int id) async {
    await _apiService.markAsRead(id);
  }

  Future<List<ArticleModel>> getHistory() async {
    return await _apiService.getHistory();
  }

  Future<void> sendContact(Map<String, String> data) async {
    await _apiService.sendContact(data);
  }
}