import 'package:flutter/material.dart';
import 'package:news_app/constants/colors.dart';
class CategoryBar extends StatelessWidget {
  final int selectedIndex;
  final Function(int) onCategorySelected;
  final List<String> categories;

  const CategoryBar({
    Key? key,
    required this.selectedIndex,
    required this.onCategorySelected, required this.categories,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {


    return Padding(
      padding: const EdgeInsets.all(10.0),
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 5),
        child: SizedBox(
          height: 50,
          child: ListView.builder(
            shrinkWrap: true,
            scrollDirection: Axis.horizontal,
            itemCount: categories.length,
            itemBuilder: (context, index) {
              return GestureDetector(
                onTap: () => onCategorySelected(index),
                child: SizedBox(
                  width: 120,
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child:Container(
                      decoration: BoxDecoration(
                        gradient: selectedIndex == index
                            ? LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: [
                            AppColor.darkCharcoal,
                            Color(0xFF2563EB),
                          ],
                        )

                            : null,
                        color: selectedIndex == index
                            ? null
                            : Colors.grey,
                        borderRadius: BorderRadius.circular(10),
                      ),


                    child: Center(
                        child: Text(
                          categories[index],
                          style: const TextStyle(color: Colors.white,fontWeight: FontWeight.bold),
                        ),
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}