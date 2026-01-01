 // part of 'home_cubit.dart';
// import "package:news_app/model/article_model.dart";

import '../../model/article_model.dart';

abstract class HomeState {}

class HomeInitial extends HomeState{}

class HomeLoading extends HomeState{}

class HomeSuccess extends HomeState{

  final List<Articles> model;
  HomeSuccess(this.model);
}

class HomeFailure extends HomeState{

  final String msg;
  HomeFailure(this.msg);


}



