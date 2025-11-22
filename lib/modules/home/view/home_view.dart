import 'package:flutter/material.dart';
import 'package:news_app/gen/assets.gen.dart';
import 'package:news_app/main.dart';
import 'package:news_app/models/category_data.dart';
import 'package:news_app/modules/home/view/articals_list_view.dart';
import 'package:news_app/modules/home/view/custom_drawer_view.dart';
import 'package:news_app/modules/home/widgets/category_item.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  CategoryData? selectedCategory;
  List<CategoryData> categoryList = [
    CategoryData(
      categoryId: "general",
      categoryName: "General",
      categoryImage: Assets.images.generalImg.path,
    ),
    CategoryData(
      categoryId: "business",
      categoryName: "Business",
      categoryImage: Assets.images.businessImg.path,
    ),
    CategoryData(
      categoryId: "sports",
      categoryName: "Sports",
      categoryImage: Assets.images.sportsImg.path,
    ),
    CategoryData(
      categoryId: "technology",
      categoryName: "Technology",
      categoryImage: Assets.images.techImg.path,
    ),
    CategoryData(
      categoryId: "health",
      categoryName: "Health",
      categoryImage: Assets.images.healthImg.path,
    ),
    CategoryData(
      categoryId: "science",
      categoryName: "Science",
      categoryImage: Assets.images.scienceImg.path,
    ),
    CategoryData(
      categoryId: "entertainment",
      categoryName: "Entertainment",
      categoryImage: Assets.images.entertainmentImg.path,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          selectedCategory == null ? "Home" : selectedCategory!.categoryName,
        ),
        centerTitle: true,
        actions: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12.0),
            child: Icon(Icons.search, size: 30),
          ),
        ],
      ),
      drawer: CustomDrawerView(
        onTap: () {
          setState(() {
            selectedCategory = null;
            navigatorKey.currentState!.pop();
          });
        },
      ),
      body: selectedCategory == null
          ? Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              child: SingleChildScrollView(
                physics: ClampingScrollPhysics(),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(height: 20),
                    Text(
                      "Good Morning \n Here is Some News For You",
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.w500,
                        color: Color(0xFF171717),
                        height: 1.1,
                      ),
                    ),
                    ...categoryList.map((CategoryData) {
                      return CategoryItem(
                        categoryData: CategoryData,
                        index: categoryList.indexOf(CategoryData),
                        onTap: onSelectCategory,
                      );
                    }),
                  ],
                ),
              ),
            )
          : ArticalsListView(selectedCategory: selectedCategory!),
    );
  }

  void onSelectCategory(CategoryData categoryData) {
    setState(() {
      selectedCategory = categoryData;
    });
  }
}
