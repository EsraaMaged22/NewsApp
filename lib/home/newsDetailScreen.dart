import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:news_app/constants/fonts.dart';
import '../constants/colors.dart';
import '../data/newsModel.dart';
class NewsDetailsScreen extends StatelessWidget {
  final Article article;

   const NewsDetailsScreen({super.key, required this.article});

  @override
  Widget build(BuildContext context) {
    return Scaffold( backgroundColor: AppColor.darkCharcoal,
      appBar: AppBar( backgroundColor: AppColor.darkCharcoal ,iconTheme: IconThemeData(color: Colors.white,size: 30),
        title: Padding(
          padding: const EdgeInsets.all(70),
          child: Text(' Details',style: GoogleFonts.poppins(fontSize: 30,color: Colors.white),),),
        ),

      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect( borderRadius: BorderRadius.circular(20),
              child: Image.network(
                article.imageUrl,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    article.title,
                    style: GoogleFonts.poppins(fontSize: 24,color: Colors.white)
                    ),
                  const SizedBox(height: 12),
                  Divider(color: Colors.white,),
                  Text(
                    article.description ?? 'No description',
                    style: AppFonts.textStyle16gray
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
