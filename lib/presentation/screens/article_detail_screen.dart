import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:intl/intl.dart';
import 'package:get/get.dart';
import '../../data/models/article_model.dart';
import '../../data/repositories/article_repository.dart';

class ArticleDetailScreen extends StatefulWidget {
  final int articleId;

  const ArticleDetailScreen({super.key, required this.articleId});

  @override
  State<ArticleDetailScreen> createState() => _ArticleDetailScreenState();
}

class _ArticleDetailScreenState extends State<ArticleDetailScreen> {
  final _repository = ArticleRepository();
  ArticleModel? _article;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadArticle();
  }

  Future<void> _loadArticle() async {
    try {
      _article = await _repository.getArticleDetail(widget.articleId);
      await _repository.markAsRead(widget.articleId);
      setState(() => _isLoading = false);
    } catch (e) {
      setState(() => _isLoading = false);
      Get.snackbar('Error', 'Failed to load article');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Article Detail')),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : _article == null
              ? const Center(child: Text('Article not found'))
              : SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (_article!.imageUrl != null)
                        CachedNetworkImage(
                          imageUrl: _article!.imageUrl!,
                          width: double.infinity,
                          height: 250,
                          fit: BoxFit.cover,
                          placeholder: (context, url) => Container(
                            color: Colors.grey[300],
                            child: const Center(child: CircularProgressIndicator()),
                          ),
                          errorWidget: (context, url, error) => const Icon(Icons.error),
                        ),
                      Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              _article!.title,
                              style: const TextStyle(
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              DateFormat('dd MMM yyyy, HH:mm').format(_article!.createdAt),
                              style: TextStyle(color: Colors.grey[600], fontSize: 14),
                            ),
                            const Divider(height: 32),
                            if (_article!.content != null)
                              Html(
                                data: _article!.content!,
                                style: {
                                  "body": Style(
                                    fontSize: FontSize(16),
                                    lineHeight: const LineHeight(1.6),
                                  ),
                                },
                              )
                            else
                              Text(_article!.excerpt),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
    );
  }
}