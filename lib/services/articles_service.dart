import 'package:dio/dio.dart';
import 'package:news_app/models/article_model.dart';

class ArticlesService {
  static Dio dio = Dio();
  // static Future<Articles> fetchData(String) async {
  //   try {
  //     Response response = await dio.get(
  //       "https://newsapi.org/v2/top-headlines?country=us&category=business&apiKey=b466261c5097448ba2ca80b94625da67",
  //     );
  //     return Articles.fromJson(response.data);
  //   } on DioException catch (dioError) {
  //     throw Exception(dioError.message);
  //   } catch (other) {
  //     throw Exception("Other error: ${other.toString()}");
  //   }
  // }

  static Future<Articles> search(String title) async {
    try {
      Response response = await dio.get(
        "https://newsapi.org/v2/everything?q=$title&from=2026-11-01&sortBy=publishedAt&apiKey=b466261c5097448ba2ca80b94625da67",
      );
      return Articles.fromJson(response.data);
    } on DioException catch (dioError) {
      throw Exception(dioError.message);
    } catch (other) {
      throw Exception("Other error: ${other.toString()}");
    }
  }

  static Future<Articles> fetchData(String category) async {
    try {
      Response response = await dio.get(
        "https://newsapi.org/v2/top-headlines?country=us&category=$category&apiKey=b466261c5097448ba2ca80b94625da67",
      );
      return Articles.fromJson(response.data);
    } on DioException catch (dioError) {
      throw Exception(dioError.message);
    } catch (other) {
      throw Exception("Other error: ${other.toString()}");
    }
  }
}
