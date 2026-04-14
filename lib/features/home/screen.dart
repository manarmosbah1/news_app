import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../core/app_themes/app_color.dart';
import '../../core/app_themes/app_style.dart';
import '../../core/common_widgets/news_tile_widget.dart';

import '../../core/dependency_injection/service_locator.dart';
import '../news_details/details_screen.dart';
import '../search/screen.dart';
import 'cubit/cubit.dart';
import 'cubit/state.dart';
import 'widgets/custom_category_chip.dart';
import 'widgets/main_feature_article.dart';

class ExploreScreen extends StatelessWidget {
  const ExploreScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(

      create: (context) => getIt<NewsCubit>()..getTopHeadlines(),
      child: Scaffold(
        backgroundColor: Colors.white,
        body: SafeArea(
          child: BlocBuilder<NewsCubit, NewsState>(
            builder: (context, state) {
              if (state is NewsLoading) {
                return const Center(child: CircularProgressIndicator(color: AppColors.primary));
              }

              else if (state is NewsSuccess) {
                final articles = state.articles;

                return SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // --- الـ Header المخصص (البحث على اليسار والكلمة على اليمين) ---
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 20.h),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            // أيقونة البحث (الجهة اليسرى)
                            IconButton(
                              onPressed: () {
                                Navigator.push(
                                    context,
                                    MaterialPageRoute(builder: (_) => const SearchScreen())
                                );
                              },
                              icon: Icon(Icons.search, size: 28.sp, color: AppColors.primaryText),
                            ),


                            Text(
                              "Explore",
                              style: AppTextStyles.header.copyWith(fontSize: 32.sp),
                            ),
                          ],
                        ),
                      ),


                      SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        padding: EdgeInsets.symmetric(horizontal: 16.w),
                        child: Row(
                          children: [
                            const CustomCategoryChip(label: "General", isSelected: true),
                            SizedBox(width: 8.w),
                            const CustomCategoryChip(label: "Technology"),
                            SizedBox(width: 8.w),
                            const CustomCategoryChip(label: "Business"),
                          ],
                        ),
                      ),

                      Padding(
                        padding: EdgeInsets.all(16.w),
                        child: Column(
                          children: [

                            if (articles.isNotEmpty)
                              GestureDetector(
                                onTap: () => Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) => NewsDetailsScreen(article: articles[0]),
                                  ),
                                ),
                                child: MainFeatureArticle(article: articles[0]),
                              ),

                            SizedBox(height: 24.h),

                            // قائمة الأخبار المتبقية
                            ListView.builder(
                              shrinkWrap: true,
                              physics: const NeverScrollableScrollPhysics(),
                              itemCount: articles.length > 1 ? articles.length - 1 : 0,
                              itemBuilder: (context, index) {

                                final currentArticle = articles[index + 1];
                                return NewsTile(
                                  article: currentArticle,
                                  onTap: () => Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (_) => NewsDetailsScreen(article: currentArticle),
                                    ),
                                  ),
                                );
                              },
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              }

              else if (state is NewsError) {
                return Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(state.message),
                      SizedBox(height: 10.h),
                      ElevatedButton(
                        onPressed: () => context.read<NewsCubit>().getTopHeadlines(),
                        child: const Text("Retry"),
                      ),
                    ],
                  ),
                );
              }

              return const SizedBox.shrink();
            },
          ),
        ),
      ),
    );
  }
}