import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:news/model/article_model.dart';
import 'package:news/services/news_service.dart';
import 'package:news/widget/listviwe.dart';
import 'package:news/widget/news_lest_viwe%20_builder.dart';


class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  List<ArticleModel> articles =
      []; // 📰 هنا هنخزن الأخبار اللي هترجع من الـ API
  bool isLoading = true; // ⏳ عشان نعرف إذا البيانات لسه بتتحمّل ولا خلصت

  @override
  void initState() {
    super.initState();
    getNews(); // 🟢 أول ما الصفحة تفتح هنجيب الأخبار
  }

  Future<void> getNews() async {
    try {
      // ✅ استدعاء الخدمة اللي بتجيب الأخبار من الـ API
      articles = await NewsService(Dio()).getnews(
        category: 'general',
      );

      setState(() {
        isLoading = false; // ⛔ خلاص البيانات اتحمّلت
      });
    } catch (e) {
      print('Error loading news: $e');
      setState(() {
        isLoading = false; // ❌ في حالة الخطأ برضو نوقف اللودينج
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
  elevation: 0,
  backgroundColor: Colors.transparent,
  flexibleSpace: Container(
    decoration: const BoxDecoration(
      gradient: LinearGradient(
        colors: [
          Color(0xFFf12711), // أحمر برتقالي
          Color(0xFFf5af19), // أصفر ذهبي
        ],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      ),
    ),
  ),
  centerTitle: true,
  title: Row(
    mainAxisSize: MainAxisSize.min,
    children: const [
      Icon(Icons.newspaper, color: Colors.white, size: 26),
      SizedBox(width: 8),
      Text(
        'Today\'s ',
        style: TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.w600,
          fontSize: 22,
          letterSpacing: 0.8,
        ),
      ),
      Text(
        'News',
        style: TextStyle(
          color: Colors.yellowAccent,
          fontWeight: FontWeight.bold,
          fontSize: 22,
        ),
      ),
    ],
  ),
),

      body: Container(
  decoration: const BoxDecoration(
    gradient: LinearGradient(
      colors: [
        Color(0xFFFCEABB), // خلفية فاتحة متدرجة
        Color(0xFFF8B500),
      ],
      begin: Alignment.topCenter,
      end: Alignment.bottomCenter,
    ),
  ),
  child: Padding(
    padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 8),
    child: isLoading
        ? const Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                CircularProgressIndicator(
                  color: Colors.white,
                  strokeWidth: 3,
                ),
                SizedBox(height: 10),
                Text(
                  'Loading the latest news...',
                  style: TextStyle(
                    color: Colors.white70,
                    fontWeight: FontWeight.w500,
                    fontSize: 16,
                  ),
                ),
              ],
            ),
          )
        : CustomScrollView(
            physics: const BouncingScrollPhysics(),
            slivers: [
              const SliverToBoxAdapter(
                child: Padding(
                  padding: EdgeInsets.symmetric(vertical: 10),
                  child: Listviwe(),
                ),
              ),
              const SliverToBoxAdapter(child: SizedBox(height: 10)),
              SliverToBoxAdapter(
                
              ),
              NewListVeweBalder(
                category: 'general',
              ),
            ],
          ),
  ),
),
    );
  }
}   

