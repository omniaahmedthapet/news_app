import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:news/services/news_service.dart';
import 'package:news/views/homeView.dart';

void main() {
  NewsService(Dio()).getnews(
    category: 'general',
  );
  
  runApp(const NewApp());
}


final dio = Dio();



class NewApp extends StatelessWidget {
  const NewApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: HomeView());
  }
}
