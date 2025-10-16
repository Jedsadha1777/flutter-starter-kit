import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../core/constants/ui_constants.dart';
import '../../data/models/article_model.dart';
import '../../data/repositories/article_repository.dart';
import '../widgets/article_card.dart';
import 'article_detail_screen.dart';

class JobScreen extends StatefulWidget {
  const JobScreen({super.key});

  @override
  State<JobScreen> createState() => _JobScreenState();
}

class _JobScreenState extends State<JobScreen> {
  final _repository = ArticleRepository();
  List<ArticleModel> _articles = [];
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _loadArticles();
  }

  Future<void> _loadArticles() async {
    setState(() => _isLoading = true);
    try {
      _articles = await _repository.getArticles();
    } catch (e) {
      Get.snackbar('Error', 'Failed to load articles');
    } finally {
      setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Articles'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: _loadArticles,
          ),
        ],
      ),
      body: _isLoading && _articles.isEmpty
          ? const Center(child: CircularProgressIndicator())
          : _articles.isEmpty
              ? const Center(child: Text('No articles available'))
              : RefreshIndicator(
                  onRefresh: _loadArticles,
                  child: ListView.builder(
                    itemCount: _articles.length,
                    padding: const EdgeInsets.all(UIConstants.paddingMedium),
                    itemBuilder: (context, index) {
                      return ArticleCard(
                        article: _articles[index],
                        onTap: () => Get.to(() => ArticleDetailScreen(
                              articleId: _articles[index].id,
                            )),
                      );
                    },
                  ),
                ),
    );
  }
}