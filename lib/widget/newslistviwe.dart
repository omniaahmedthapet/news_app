import 'package:flutter/material.dart';
import 'package:news/widget/news_tile.dart';
import 'package:news/model/article_model.dart';

class NewslistViwe extends StatelessWidget {
  final List<ArticleModel> articles;

  const NewslistViwe({super.key, required this.articles});

  @override
  Widget build(BuildContext context) {
    return SliverList(
      delegate: SliverChildBuilderDelegate(
        (context, index) {
          return Padding(
            padding: const EdgeInsets.symmetric(vertical: 8.0),
            child: NewsTile(articleModel: articles[index]),
          );
        },
        childCount: articles.length,
      ),
    );
  }
}
