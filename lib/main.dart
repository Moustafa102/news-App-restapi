import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:projects/features/home/home_cubit.dart';

import 'features/explore/explore.dart';
import 'features/home/view.dart';
import 'features/newsDetail/news_detail.dart';
import 'features/explore/Search_results.dart';
import 'features/splashScreen/splash_screen.dart';
import 'features/widget/search_reasut_item.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => HomeCubit(),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,

        title: 'Flutter Demo',
        theme: ThemeData(


        ),
        home: SplashScreen(),
      ),
    );
  }
}
