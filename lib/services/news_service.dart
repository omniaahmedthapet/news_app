import 'package:dio/dio.dart';
import 'package:news/model/article_model.dart';

class NewsService {
  final Dio dio;

  NewsService(this.dio);

  Future<List<ArticleModel>> getnews({required String category}) async {
    try {
  var reponse = await dio.get(
    'https://newsapi.org/v2/top-headlines?country=us&apiKey=9e35bae36e794b0dbf4cf8ae9b70818a&category=$category',
    //
  );
  
  Map<String, dynamic> jasonData = reponse.data;
  List<dynamic> articles = jasonData['articles'];
  //*تحويل البيانات الى موديل من ال map الى ال model
  List<ArticleModel> articlesList = [];
  for(var article in articles){
    ArticleModel articleModel = ArticleModel.fromJson(article);
    articlesList.add(articleModel);
  } 
  return articlesList;
}  catch (e) {
      print('Error fetching news: $e');
      return [];
}
  }

}
