import 'package:flutter/material.dart';
import 'package:news_app/constants/colors.dart';
import 'package:news_app/constants/fonts.dart';
import 'package:news_app/home/widgets/categoryBar.dart';
import 'package:news_app/network/api_service.dart';

import '../data/articlesModel.dart';
import '../data/newsModel.dart';
import 'newsDetailScreen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
ApiService apiService=ApiService();
int selectedIndex=0;
bool isLoading=false;
List <Article> articles =[];

final List<String> categories = [
  'All',
  'Sports',
  'Health',
  'Entertainment',
  'Technology',
  'Business',
];
@override
void initState() {
    super.initState();
    fetchNews();
  }

Future<void> fetchNews() async {
  setState(() {
    isLoading = true;
  });

  try {
    ArticlesList result;

    if (selectedIndex == 0) {
      // Fetch all news
      result = await apiService.getEverything();
    } else {
      String category = categories[selectedIndex];
      result = await apiService.getNewsByCategory(category);
    }

    setState(() {
      articles = result.articles;
      isLoading = false;
    });
  } on Exception catch (e) {
    print(e);
    setState(() {
      isLoading = false;
    });
  }

}

void onCategorySelected(int index) {
  setState(() {
    selectedIndex = index;
  });
  fetchNews();
}


  @override
  Widget build(BuildContext context) {
    return Scaffold( backgroundColor: AppColor.softBlue,
      body:Container( decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color(0xFF1E3A8A),
            Color(0xFF2563EB),
          ],
        ),
      ),

        child: Center(child: SafeArea(
          child: Column(
            children: [ CategoryBar(selectedIndex: selectedIndex, onCategorySelected: onCategorySelected, categories: categories,),
              Expanded(
                child: ListView.builder(itemCount: articles.length,itemBuilder: (context,index){
                  final article=articles[index];
                  return newsCard(context,article);
                }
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

Widget newsCard(BuildContext context,Article article) {
  return InkWell( onTap:() {

    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => NewsDetailsScreen(article: article)),
    );
  },
    child: Container(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration( color: AppColor.darkCharcoal,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(

            blurRadius: 10,
            offset: const Offset(0, 6),
          ),
        ],

      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (article.imageUrl != null)
              Image.network(
                article.imageUrl!,
                height: 180,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
    
            Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    article.title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: AppFonts.textStyle16white
                    ),

                  const SizedBox(height: 6),
                  Text(
                    article.description ?? '',
                    maxLines: 3,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: Colors.grey.shade700,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    ),
  );
}

