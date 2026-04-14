

import '../../../core/models/news_model.dart';

abstract class SearchState {}

class SearchInitial extends SearchState {}

class SearchLoading extends SearchState {}

class SearchSuccess extends SearchState {
  final List<Article> articles;
  SearchSuccess(this.articles);
}

class SearchError extends SearchState {
  final String message;
  SearchError(this.message);
}