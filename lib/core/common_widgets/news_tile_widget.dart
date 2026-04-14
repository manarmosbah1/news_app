import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../../../core/app_themes/app_style.dart';
import '../../../core/models/news_model.dart';

class NewsTile extends StatelessWidget {
  final Article article;
  final VoidCallback onTap;

  const NewsTile({
    super.key,
    required this.article,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    const String defaultImageUrl = "https://www.freepik.com/free-photos-vectors/news-app";

    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: EdgeInsets.only(bottom: 16.h),
        child: Row(

          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            Expanded(
              child: Column(

                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    article.title ?? "No Title",
                    style: AppTextStyles.articleTitle.copyWith(fontSize: 16.sp),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  SizedBox(height: 8.h),


                  Text(
                    "${article.author ?? "Unknown"}  •  ${article.publishedAt ?? ""}",
                    style: AppTextStyles.author.copyWith(fontSize: 12.sp),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    softWrap: false,
                  ),
                ],
              ),
            ),

            SizedBox(width: 16.w),


            ClipRRect(
              borderRadius: BorderRadius.circular(8.r),
              child: CachedNetworkImage(
                imageUrl: (article.urlToImage != null && article.urlToImage!.isNotEmpty)
                    ? article.urlToImage!
                    : defaultImageUrl,
                width: 110.w,
                height: 80.h,
                fit: BoxFit.cover,
                placeholder: (context, url) => Container(
                  width: 110.w,
                  height: 80.h,
                  color: Colors.grey[200],
                ),
                errorWidget: (context, url, error) => Image.network(
                  defaultImageUrl,
                  width: 110.w,
                  height: 80.h,
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}