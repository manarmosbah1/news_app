import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../../../core/models/news_model.dart';

class NewsDetailHeader extends StatelessWidget {
  final Article article;

  const NewsDetailHeader({super.key, required this.article});

  @override
  Widget build(BuildContext context) {
    const String defaultImageUrl = "https://images.unsplash.com/photo-1504711434969-e33886168f5c?q=80&w=1000&auto=format&fit=crop";

    return Stack(
      children: [
        CachedNetworkImage(
          imageUrl: (article.urlToImage != null && article.urlToImage!.isNotEmpty)
              ? article.urlToImage!
              : defaultImageUrl,
          width: double.infinity,
          height: 400.h,
          fit: BoxFit.cover,
          placeholder: (context, url) => Container(
            height: 400.h,
            color: Colors.grey[200],
            child: const Center(child: CircularProgressIndicator()),
          ),
          errorWidget: (context, url, error) => Image.network(
            defaultImageUrl,
            height: 400.h,
            width: double.infinity,
            fit: BoxFit.cover,
          ),
        ),
        Positioned(
          top: 50.h,
          left: 20.w,
          child: CircleAvatar(
            backgroundColor: Colors.black26,
            child: IconButton(
              icon: const Icon(Icons.arrow_back, color: Colors.white),
              onPressed: () => Navigator.pop(context),
            ),
          ),
        ),
      ],
    );
  }
}