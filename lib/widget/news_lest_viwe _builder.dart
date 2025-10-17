import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:news/model/article_model.dart';
import 'package:news/services/news_service.dart';
import 'package:news/widget/newslistviwe.dart';

class NewListVeweBalder extends StatelessWidget {
  const NewListVeweBalder({super.key,required this.category});
  final String category ;

  Future<List<ArticleModel>> _fetchNews() async {
    // 📰 استدعاء الأخبار من الـ API
    final articles = await NewsService(Dio()).getnews(category: category);
    return articles;
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<ArticleModel>>(
      future: _fetchNews(), // 🟢 استدعاء الـ API
      builder: (context, snapshot) {
        // 🟠 حالة التحميل
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const SliverToBoxAdapter(
            child: Center(
              child: Padding(
                padding: EdgeInsets.symmetric(vertical: 40),
                child: CircularProgressIndicator(),
              ),
            ),
          );
        }

        // 🔴 حالة الخطأ
        if (snapshot.hasError) {
          return SliverToBoxAdapter(
            child: Center(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Text(
                  '⚠️ Error loading news. Please try again later.',
                  style: TextStyle(color: Colors.red, fontSize: 16),
                  textAlign: TextAlign.center,
                ),
              ),
            ),
          );
        }

        // 🟢 في حالة وجود بيانات
        final articles = snapshot.data ?? [];
        if (articles.isEmpty) {
          return const SliverToBoxAdapter(
            child: Center(
              child: Padding(
                padding: EdgeInsets.all(20),
                child: Text(
                  'No articles available 📰',
                  style: TextStyle(fontSize: 16, color: Colors.grey),
                ),
              ),
            ),
          );
        }

        // ✅ عرض الأخبار باستخدام NewslistViwe
        return NewslistViwe(articles: articles);
      },
    );
  }
}
