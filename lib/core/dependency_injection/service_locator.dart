import 'package:get_it/get_it.dart';
import 'package:dio/dio.dart';

import '../../features/home/cubit/cubit.dart';
import '../../features/search/cubit/cubit.dart';
import '../data_source/api_service.dart';


final getIt = GetIt.instance;

void setupServiceLocator() {

  getIt.registerLazySingleton<Dio>(() => Dio());


  getIt.registerLazySingleton<ApiService>(() => ApiService(getIt<Dio>()));


  getIt.registerFactory<NewsCubit>(() => NewsCubit(getIt<ApiService>()));
  getIt.registerFactory<SearchCubit>(() => SearchCubit(getIt<ApiService>()));
}