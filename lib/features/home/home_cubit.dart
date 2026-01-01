import 'package:bloc/bloc.dart';
import 'package:dio/dio.dart';
import 'package:meta/meta.dart';

import '../../model/article_model.dart';
import 'home_state.dart';

// part of 'home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  HomeCubit() : super(HomeInitial());

  final dio = Dio();

  Future<void> getHeadLineDate() async {
    try {
      emit(HomeLoading());
      final Response response = await dio.get(
        "https://newsapi.org/v2/top-headlines",

        queryParameters: {
          'country': "us",

          'apiKey': "d2ef1aaa15ce40d28d819201d76a24f4",
        },
      );

      final articles = response.data["articles"] as List;
      print(articles);

      final data = articles.map((art) => Articles.fromJson(art)).toList();
      print(data);
      emit(HomeSuccess(data));
    } on DioException catch (e) {
      print(e.message ?? "There is an error");
      emit(HomeFailure(e.message ?? ""));
    } catch (e) {
      print(e.toString() ?? "");
    }
  }

  Future<void> getSearchData({required String query}) async {
    try {
      emit(HomeLoading());
      final Response response = await dio.get(
        "https://newsapi.org/v2/everything",

        queryParameters: {
          'q': query,

          'apiKey': "d2ef1aaa15ce40d28d819201d76a24f4",
        },
      );

      final articles = response.data["articles"] as List;
      print(articles);

      final data = articles.map((art) => Articles.fromJson(art)).toList();
      print(data);
      emit(HomeSuccess(data));
    } on DioException catch (e) {
      print(e.message ?? "There is an error");
      emit(HomeFailure(e.message ?? ""));
    } catch (e) {
      print(e.toString() ?? "");
    }
  }
}
