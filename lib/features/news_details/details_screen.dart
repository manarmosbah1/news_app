import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:news_app/features/news_details/widgets/news_content_card.dart';
import 'package:news_app/features/news_details/widgets/news_detail_header.dart';
import '../../core/models/news_model.dart';

class NewsDetailsScreen extends StatelessWidget {

  final Article article;

  const NewsDetailsScreen({
    super.key,
    required this.article,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SingleChildScrollView(
        child: Stack(
          children: [

            NewsDetailHeader(article: article),


            Padding(
              padding: EdgeInsets.only(top: 350.h),
              child: NewsContentCard(article: article),
            ),
          ],
        ),
      ),
    );
  }
}