part of 'article_cubit.dart';

@immutable
sealed class ArticleState {}

final class loadinArticlesState extends ArticleState {}

final class ArticleLoadedState extends ArticleState {
  final List<ArticleData> articleList;

  ArticleLoadedState({required this.articleList});
}
