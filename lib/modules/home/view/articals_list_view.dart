import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/models/category_data.dart';
import 'package:news_app/modules/home/cubit/article_cubit.dart';
import 'package:shimmer_animation/shimmer_animation.dart';

class ArticalsListView extends StatefulWidget {
  final CategoryData selectedCategory;

  const ArticalsListView({super.key, required this.selectedCategory});

  @override
  _ArticalsListViewState createState() => _ArticalsListViewState();
}

class _ArticalsListViewState extends State<ArticalsListView> {
  int selectedIndex = 0;

  /*final List<SourceData> _sourceList = [
  SourceData(sourceId: "bbc", sourceName: "BBC"),
  SourceData(sourceId: "bbc", sourceName: "BBC"),
  SourceData(sourceId: "bbc", sourceName: "BBC"),
  SourceData(sourceId: "bbc", sourceName: "BBC"),
  SourceData(sourceId: "bbc", sourceName: "BBC"),
  SourceData(sourceId: "bbc", sourceName: "BBC"),
  SourceData(sourceId: "bbc", sourceName: "BBC"),
  SourceData(sourceId: "bbc", sourceName: "BBC"),
  SourceData(sourceId: "bbc", sourceName: "BBC"),
  SourceData(sourceId: "bbc", sourceName: "BBC"),
];*/
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          ArticleCubit()..getAllSources(widget.selectedCategory.categoryId),

      child: Column(
        spacing: 10,
        children: [
          SizedBox(height: 15),
          BlocBuilder<ArticleCubit, ArticleState>(
            builder: (context, state) {
              var viewModel = context.read<ArticleCubit>();
              switch (state) {
                case loadinArticlesState():
                  {
                    return Shimmer(
                      duration: Duration(seconds: 1),
                      interval: Duration(milliseconds: 500),
                      child: Container(
                        height: 40,
                        width: double.infinity,
                        margin: EdgeInsets.symmetric(horizontal: 20),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(8),
                          color: Colors.grey.shade300,
                        ),
                      ),
                    );
                  }
                case ArticleLoadedState():
                  {
                    return DefaultTabController(
                      length: viewModel.sourceList.length,
                      child: TabBar(
                        onTap: viewModel.changeTabIndex,
                        isScrollable: true,
                        indicatorColor: Colors.black,
                        padding: EdgeInsets.zero,
                        labelPadding: EdgeInsets.symmetric(horizontal: 12.0),
                        indicatorPadding: EdgeInsets.zero,
                        tabAlignment: TabAlignment.start,
                        dividerColor: Colors.transparent,
                        tabs: viewModel.sourceList.map((sourceData) {
                          return Text(
                            sourceData.sourceName,

                            style: TextStyle(
                              fontSize:
                                  viewModel.sourceList.indexOf(sourceData) ==
                                      viewModel.selectedIndex
                                  ? 18
                                  : 14,
                              fontWeight: FontWeight.w500,
                              color: Colors.black,
                            ),
                          );
                        }).toList(),
                      ),
                    );
                  }
              }
              /*if(state is ArticleLoadedState){
              state.articleList;
            }*/
              /*return viewModel.isLoadingSources?
            Shimmer(
              duration: Duration(seconds: 1),
              interval: Duration(milliseconds: 500),
              child: Container(height:40 ,width:double.infinity,margin: EdgeInsets.symmetric(horizontal: 20),decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8),
                color: Colors.grey.shade300,
              ),
              ),
            ):
            DefaultTabController(
              length: viewModel.sourceList.length,
              child: TabBar(
                onTap: viewModel.changeTabIndex,
                isScrollable: true,
                indicatorColor:Colors.black ,
                padding: EdgeInsets.zero,
                labelPadding: EdgeInsets.symmetric(horizontal: 12.0),
                indicatorPadding: EdgeInsets.zero,
                tabAlignment: TabAlignment.start,
                dividerColor: Colors.transparent,
                tabs: viewModel.sourceList.map((sourceData) {
                  return Text( sourceData.sourceName,

                    style: TextStyle(
                      fontSize:viewModel.sourceList.indexOf(sourceData)==viewModel.selectedIndex
                          ? 18
                          : 14,
                      fontWeight: FontWeight.w500,
                      color: Colors.black,
                    ),);
                }).toList(),
              ),

            );
          },),*/

              /* Consumer<ArticalsViewModel>(builder: (context, viewModel, child) {
            return Expanded(
              child: ListView.builder(
                physics: ClampingScrollPhysics(),
                itemBuilder: (context,index){
                  return viewModel.isLoadingArticles?Shimmer(
                    child: Container(
                      height: 360,
                      width:double.infinity,
                      margin: EdgeInsets.symmetric(horizontal: 20,vertical: 10),
                      padding: EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        border:Border.all(
                          color: Color(0xFFA0A0A0),
                        ),
                        borderRadius: BorderRadius.circular(16.0),
                      ),
                    ),
                  ) :Container(
                    margin: EdgeInsets.symmetric(horizontal: 20,vertical: 10.0),
                    padding: EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(16.0),
                      border:Border.all(
                        color: Colors.black26,
                      ),
                      color: Colors.grey.shade300,
                    ),
                    child: Column(
                      spacing: 10,
                      children: [
                        CachedNetworkImage(
                          imageUrl: viewModel.articleList[index].urlToImage,
                          imageBuilder: (context, imageProvider) => Container(
                            height: 220,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(16.0),
                              image: DecorationImage(
                                image: imageProvider,
                                fit: BoxFit.cover,

                              ),
                            ),
                          ),
                          placeholder: (context, url) => SizedBox(
                              height:220,
                              child: Center(child: CircularProgressIndicator())),
                          errorWidget: (context, url, error) => Container(
                            height: 220,
                            child: Icon(Icons.error,
                              size: 50,
                              color: Colors.red,),
                          ),
                        ),
                        Text(viewModel.articleList[index].title,
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
                            color: Color(0xFF171717),
                            height: 1.1,
                          ),
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              child: Text("By : ${viewModel.articleList[index].source.sourceName}", style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w500,
                                color: Color(0xFFA0A0A0),
                              ),
                              ),
                            ),
                            Text(viewModel.articleList[index].publishedAt,
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w500,
                                color: Color(0xFFA0A0A0),
                              ),
                            ),


                          ],
                        ),
                      ],
                    ),
                  );
                },
                itemCount: viewModel.isLoadingArticles?5:viewModel.articleList.length,
              ),
            );
          },)*/
              /*FutureBuilder(
            future: ApiServices.getAllArticles(sourceList[selectedIndex].sourceId),
            builder: (context, snapshot) {
              if(snapshot.hasError){
                return Text(snapshot.error.toString());


              }
              if(snapshot.connectionState == ConnectionState.waiting){
                return Center(child: CircularProgressIndicator());


              }
              List<ArticleData> articleList =snapshot.data??[];
              return ;
            },
          ),*/
            },
          ),
        ],
      ),
    );
  }
}
