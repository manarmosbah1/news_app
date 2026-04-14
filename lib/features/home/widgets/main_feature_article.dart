import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../../../core/app_themes/app_style.dart';
import '../../../core/models/news_model.dart';

class MainFeatureArticle extends StatelessWidget {
  final Article article;

  const MainFeatureArticle({super.key, required this.article});

  @override
  Widget build(BuildContext context) {

    const String defaultImageUrl = "https://images.unsplash.com/photo-1504711434969-e33886168f5c?q=80&w=1000&auto=format&fit=crop";

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(12.r),
          child: CachedNetworkImage(

            imageUrl: (article.urlToImage != null && article.urlToImage!.isNotEmpty)
                ? article.urlToImage!
                : defaultImageUrl,
            width: double.infinity,
            height: 220.h,
            fit: BoxFit.cover,
            placeholder: (context, url) => Container(
              height: 220.h,
              color: Colors.grey[200],
              child: const Center(child: CircularProgressIndicator()),
            ),

            errorWidget: (context, url, error) => Image.network(
              defaultImageUrl,
              height: 220.h,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),
        ),
        SizedBox(height: 12.h),
        Text(
          article.title ?? "No Title",
          style: AppTextStyles.articleTitle.copyWith(fontSize: 18.sp),
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
        ),
        SizedBox(height: 4.h),
        Text(
          "${article.author ?? "Unknown"}  •  ${article.publishedAt ?? ""}",
          style: AppTextStyles.author.copyWith(fontSize: 12.sp),
        ),
      ],
    );
  }
}