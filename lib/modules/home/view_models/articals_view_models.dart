import 'package:flutter/cupertino.dart';
import 'package:news_app/models/article_data.dart';
import 'package:news_app/models/source_data.dart';
import 'package:news_app/network/api_services.dart';

class ArticalsViewModel extends ChangeNotifier {
  bool _isLoadingSources = true;
  bool _isLoadingArticles = true;

  int _selectedIndex = 0;
  List<SourceData> _sourceList = [];
  List<ArticleData> _articleList = [];

  bool get isLoadingArticles => _isLoadingArticles;

  bool get isLoadingSources => _isLoadingSources;

  int get selectedIndex => _selectedIndex;

  List<SourceData> get sourceList => _sourceList;

  List<ArticleData> get articleList => _articleList;

  Future<void> getAllSources(String categoryId) async {
    try {
      _sourceList = await ApiServices.getAllSources(categoryId);
      changeLoadingSourcesState(false);
      getAllArticles(_sourceList[_selectedIndex].sourceId);
    } catch (error) {
      throw Exception();
    }
    notifyListeners();
  }

  Future<void> getAllArticles(String sourceID) async {
    try {
      _articleList = await ApiServices.getAllArticles(sourceID);
      changeLoadingArticleState(false);
    } catch (error) {
      throw Exception();
    }
    notifyListeners();
  }

  void changeTabIndex(int index) {
    _selectedIndex = index;
    getAllArticles(_sourceList[_selectedIndex].sourceId);
    notifyListeners();
  }

  void changeLoadingSourcesState(bool value) {
    _isLoadingSources = value;
    notifyListeners();
  }

  void changeLoadingArticleState(bool value) {
    _isLoadingArticles = value;
    notifyListeners();
  }
}
