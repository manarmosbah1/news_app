import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';
import '../models/news_model.dart';
import 'api_constants.dart';


part 'api_service.g.dart';

@RestApi(baseUrl: ApiConstants.baseUrl)
abstract class ApiService {
  factory ApiService(Dio dio, {String baseUrl}) = _ApiService;

  // 1. Top Headlines (Home Page)
  @GET(ApiConstants.topHeadlines)
  Future<NewsResponse> getTopHeadlines({
    @Query("country") String country = "us",
    @Query("apiKey") String apiKey = ApiConstants.apiKey,
  });

  // 2. Search (Everything)
  @GET(ApiConstants.everything)
  Future<NewsResponse> searchNews({
    @Query("q") required String query,
    @Query("language") String language = "ar",
    @Query("sortBy") String sortBy = "popularity",
    @Query("apiKey") String apiKey = ApiConstants.apiKey,
  });
}