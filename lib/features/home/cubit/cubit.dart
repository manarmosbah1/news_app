import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/features/home/cubit/state.dart';

import '../../../core/data_source/api_service.dart';




class NewsCubit extends Cubit<NewsState> {
  final ApiService apiService;

  NewsCubit(this.apiService) : super(NewsInitial());

  Future<void> getTopHeadlines() async {
    emit(NewsLoading());
    try {
      final response = await apiService.getTopHeadlines();
      if (response.articles != null && response.articles!.isNotEmpty) {
        emit(NewsSuccess(response.articles!));
      } else {
        emit(NewsError("No news found"));
      }
    } catch (e) {
      emit(NewsError("Failed to fetch news: ${e.toString()}"));
    }
  }
}