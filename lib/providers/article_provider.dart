import 'package:flutter/foundation.dart';
import 'package:news_app/models/article_model.dart';
import 'package:news_app/services/articles_service.dart';

class ArticleProvider extends ChangeNotifier {
  Articles? dataModel;
    Articles? search;


  Future<void> getNews(String category) async {
    dataModel = await ArticlesService.fetchData(category);
    notifyListeners();
  }

   Future<void> searchProvider(String title) async {
    search = await ArticlesService.search(title);
    notifyListeners();
  }

  //    Future<void> searchByCategoryProvider(String category) async {
  //   search = await ArticlesService.searchByCategory(category);
  //   notifyListeners();
  // }
}
