import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../core/app_themes/app_style.dart';
import '../../../core/models/news_model.dart';


class NewsContentCard extends StatelessWidget {
  final Article article;

  const NewsContentCard({
    super.key,
    required this.article,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,

      constraints: BoxConstraints(
        minHeight: MediaQuery.of(context).size.height - 350.h,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(32.r),
          topRight: Radius.circular(32.r),
        ),
      ),
      padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 32.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            article.title ?? "No Title",
            style: AppTextStyles.articleTitle.copyWith(fontSize: 22.sp),
          ),
          SizedBox(height: 12.h),
          Text(
            "${article.author ?? "Unknown Author"} - ${article.publishedAt ?? ""}",
            style: AppTextStyles.author.copyWith(fontSize: 12.sp),
          ),
          SizedBox(height: 24.h),
          Text(
            article.content ?? article.description ?? "No Content Available",
            style: AppTextStyles.body.copyWith(fontSize: 16.sp),
          ),

          SizedBox(height: 50.h),
        ],
      ),
    );
  }
}