import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../home/home_cubit.dart';
import '../home/home_state.dart';
import '../widget/news_item.dart';
import '../widget/search_reasut_item.dart';
import 'explore.dart';

class SearchResults extends StatelessWidget {
  SearchResults({super.key, required this.search});

  final String search;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => HomeCubit()..getSearchData(query: search),
      child: Scaffold(
        appBar: AppBar(
          elevation: 0,
          scrolledUnderElevation: 0,
          backgroundColor: Colors.grey.shade100,
          leading: GestureDetector(
            onTap: () =>Navigator.pop(context),
              child: Icon(Icons.arrow_back,)),
          title: Text(
            "Search results",
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 18,
              color: Color(0xff231F20),
            ),
          ),
          centerTitle: true,
        ),
        backgroundColor: Colors.grey.shade100,
        body: BlocBuilder<HomeCubit, HomeState>(
          builder: (context, state) {
            if (state is HomeLoading) {
              return Center(child: CircularProgressIndicator());
            }
            if (state is HomeFailure) {
              return Center(child: Text(state.msg));
            }

            if (state is HomeSuccess) {
              return ListView.builder(
                itemCount: state.model.length > 6 ? 6 : state.model.length,
                itemBuilder: (context, index) => SearchResultItem(
                  resultImage: state.model[index].urlToImage ?? "",
                  resultTitle: state.model[index].title ?? "",
                  resultDate: state.model[index].publishedAt ?? "",
                  resultDescription: state.model[index].description ?? "",
                ),
              );
            }
            return SizedBox();
          },
        ),
      ),
    );
  }
}