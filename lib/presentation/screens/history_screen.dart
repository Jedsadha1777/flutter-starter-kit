import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../core/constants/ui_constants.dart';
import '../../data/models/article_model.dart';
import '../../data/repositories/article_repository.dart';
import '../widgets/article_card.dart';
import 'article_detail_screen.dart';

class HistoryScreen extends StatefulWidget {
  const HistoryScreen({super.key});

  @override
  State<HistoryScreen> createState() => _HistoryScreenState();
}

class _HistoryScreenState extends State<HistoryScreen> {
  final _repository = ArticleRepository();
  List<ArticleModel> _history = [];
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _loadHistory();
  }

  Future<void> _loadHistory() async {
    setState(() => _isLoading = true);
    try {
      _history = await _repository.getHistory();
    } catch (e) {
      Get.snackbar('Error', 'Failed to load history');
    } finally {
      setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('History'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: _loadHistory,
          ),
        ],
      ),
      body: _isLoading && _history.isEmpty
          ? const Center(child: CircularProgressIndicator())
          : _history.isEmpty
              ? const Center(child: Text('No reading history'))
              : RefreshIndicator(
                  onRefresh: _loadHistory,
                  child: ListView.builder(
                    itemCount: _history.length,
                    padding: const EdgeInsets.all(UIConstants.paddingMedium),
                    itemBuilder: (context, index) {
                      return ArticleCard(
                        article: _history[index],
                        showReadBadge: true,
                        onTap: () => Get.to(() => ArticleDetailScreen(
                              articleId: _history[index].id,
                            )),
                      );
                    },
                  ),
                ),
    );
  }
}