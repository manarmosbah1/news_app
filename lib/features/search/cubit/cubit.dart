import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/features/search/cubit/state.dart';

import '../../../core/data_source/api_service.dart';




class SearchCubit extends Cubit<SearchState> {
  final ApiService apiService;

  SearchCubit(this.apiService) : super(SearchInitial());

  Future<void> searchNews(String query) async {
    if (query.isEmpty) {
      emit(SearchInitial());
      return;
    }

    emit(SearchLoading());
    try {
      final response = await apiService.searchNews(query: query);
      if (response.articles != null && response.articles!.isNotEmpty) {
        emit(SearchSuccess(response.articles!));
      } else {
        emit(SearchError("No results found for '$query'"));
      }
    } catch (e) {
      emit(SearchError("Search failed: ${e.toString()}"));
    }
  }
}