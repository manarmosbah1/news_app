import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart'; // إضافة الـ Bloc
import 'package:flutter_screenutil/flutter_screenutil.dart';
 // الـ Cubit
import 'package:news_app/features/search/widgets/custom_search_field.dart';
 // صفحة التفاصيل
import 'package:news_app/core/common_widgets/news_tile_widget.dart'; // الـ Tile

import '../../core/app_themes/app_color.dart';
import '../../core/app_themes/app_style.dart';
import '../../core/dependency_injection/service_locator.dart';
import '../news_details/details_screen.dart';
import 'cubit/cubit.dart';
import 'cubit/state.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final TextEditingController _searchController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    // 1. توفير الـ SearchCubit للشاشة من خلال الـ GetIt
    return BlocProvider(
      create: (context) => getIt<SearchCubit>(),
      child: Scaffold(
        backgroundColor: Colors.white,
        body: SafeArea(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 10.h),
            child: Column(
              children: [
                // Search Bar Row
                Row(
                  children: [
                    Expanded(
                      child: Builder(builder: (context) {
                        return CustomSearchField(
                          controller: _searchController,
                          onClear: () {
                            _searchController.clear();
                            setState(() {});
                          },
                          // 2. ربط الـ Submit بتاع الكيبورد بالـ Cubit
                          onSubmitted: (value) {
                            if (value.isNotEmpty) {
                              context.read<SearchCubit>().searchNews(value);
                            }
                          },
                        );
                      }),
                    ),
                    SizedBox(width: 12.w),
                    GestureDetector(
                      onTap: () => Navigator.pop(context),
                      child: Text(
                        "Cancel",
                        style: AppTextStyles.button.copyWith(
                          color: AppColors.primary,
                          fontSize: 16.sp,
                        ),
                      ),
                    ),
                  ],
                ),

                SizedBox(height: 20.h),

                // 3. منطقة عرض النتائج المربوطة بالـ Cubit
                Expanded(
                  child: BlocBuilder<SearchCubit, SearchState>(
                    builder: (context, state) {
                      if (state is SearchLoading) {
                        return const Center(child: CircularProgressIndicator());
                      }

                      else if (state is SearchSuccess) {
                        if (state.articles.isEmpty) {
                          return const Center(child: Text("No results found."));
                        }
                        return ListView.builder(
                          itemCount: state.articles.length,
                          itemBuilder: (context, index) {
                            final article = state.articles[index];
                            return NewsTile(
                              article: article,
                              onTap: () => Navigator.push(context, MaterialPageRoute(
                                builder: (_) => NewsDetailsScreen(article: article),
                              )),
                            );
                          },
                        );
                      }

                      else if (state is SearchError) {
                        return Center(child: Text(state.message));
                      }

                      // الحالة الابتدائية قبل البحث
                      return Center(
                        child: Text(
                          "Start exploring news...",
                          style: AppTextStyles.author,
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}