import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:projects/core/resources/app_colors.dart';
import 'package:projects/features/home/home_state.dart';
import 'package:projects/features/widget/news_item.dart';

import '../explore/Search_results.dart';
import '../explore/explore.dart';
import 'home_cubit.dart';

class Home extends StatelessWidget {

   Home({super.key});

   // final List<String> categories = [
   //   "All",
   //   "Politic",
   //   "Sport",
   //   "Education",
   //   "Health",
   // ];

   List<String> titles = ["travel", "Technology", "Business", "Entertainment"];

  @override
  Widget build(BuildContext context) {
    //List<String> news_image = ["asset/image/one _news.png","asset/image/tow_news.png","asset/image/three_news.png","asset/image/four_news.png"];
    //List<String> news_title =["Moustafa Shokry","Rana Mohy ","Bola Shokry","Poula Razak"];
    return BlocProvider(
  create: (context) => HomeCubit()..getHeadLineDate(),
  child: Scaffold(

      backgroundColor: Colors.grey.shade100,

      appBar: AppBar(

        elevation: 0,
        scrolledUnderElevation: 0,
        backgroundColor: Colors.grey.shade100,

        leading: Padding(
          padding: const EdgeInsets.fromLTRB(16,10,10,10),
          child: Container(
            decoration: BoxDecoration(borderRadius: BorderRadius.circular(50),

              color: Colors.white,

            ),

            child: Icon(Icons.menu),

          ),

        ),

        actions: [

          Padding(
            padding: const EdgeInsets.fromLTRB(16,10,4,10),
            child: Container(
              decoration: BoxDecoration(borderRadius: BorderRadius.circular(50),

                color: Colors.white,

              ),

              child: GestureDetector(
                onTap: () => Navigator.of(context).push(
                    MaterialPageRoute(builder: (context) => Explore(),)),

                  child: Icon(Icons.search)),

            ),

          ),


          Padding(
            padding: const EdgeInsets.fromLTRB(10,10,10,10),
            child: Container(
              decoration: BoxDecoration(borderRadius: BorderRadius.circular(50),

                color: Colors.white,

              ),

              child: SvgPicture.asset("asset/icons/notification.svg",
                colorFilter: ColorFilter.mode(Colors.black, BlendMode.srcIn),
              ),

              ),

            ),


        ],


      ),

      body: BlocBuilder<HomeCubit, HomeState>(
  builder: (context, state) {

    print("==========$state=======");

    if(state is HomeLoading){
      return Center(child: CircularProgressIndicator(),);
    }
    if(state is HomeFailure){
      return Center(child: Text(state.msg),);
    }


    if(state is HomeSuccess) {
      return Column(

        children: [

          Padding(
            padding: const EdgeInsets.all(10.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,

              children: [
                Text("Breaking News",

                  style: TextStyle(
                    color: AppColors.primary_color,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),

                ),


                Text("Show More",
                  style: TextStyle(
                      color: AppColors.secondary_color,
                      fontSize: 16,
                      fontWeight: FontWeight.w600
                  ),

                ),

              ],


            ),
          ),

          Image.asset("asset/image/main _pic.png"),


          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(

              mainAxisAlignment: MainAxisAlignment.spaceEvenly,

              children: [

                ElevatedButton(onPressed: () {
                  Navigator.of(context).push(
                      MaterialPageRoute(builder: (context) =>SearchResults(search: 'Technology',),));
                },
                    style: ElevatedButton.styleFrom(
                      // backgroundColor: AppColors.selected_color,

                    ),
                    child: Text("Technology",
                      style: TextStyle(
                        fontSize: 16,
                        color: AppColors.primary_color,
                      ),

                    )),

                ElevatedButton(onPressed: () {
                  Navigator.of(context).push(
                      MaterialPageRoute(builder: (context) =>SearchResults(search: 'Business',),));

                },
                    style: ElevatedButton.styleFrom(
                      //  backgroundColor: AppColors.selected_color,

                    ),
                    child: Text("Business",
                      style: TextStyle(
                        fontSize: 16,
                        color: AppColors.primary_color,
                      ),

                    )),


                ElevatedButton(onPressed: () {
                  Navigator.of(context).push(
                      MaterialPageRoute(builder: (context) =>SearchResults(search: 'Entertainment',),));

                },
                    style: ElevatedButton.styleFrom(
                      // backgroundColor: AppColors.selected_color,

                    ),
                    child: Text("Entertainment",
                      style: TextStyle(
                        fontSize: 16,
                        color: AppColors.primary_color,
                      ),

                    )),


              ],


            ),
          ),

          Padding(
            padding: const EdgeInsets.all(10.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,

              children: [
                Text("News For You",

                  style: TextStyle(
                    color: AppColors.primary_color,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),

                ),


                Text("Show More",
                  style: TextStyle(
                      color: AppColors.secondary_color,
                      fontSize: 16,
                      fontWeight: FontWeight.w600
                  ),

                ),

              ],


            ),
          ),

          Expanded(
            child: ListView.builder(
              itemCount: state.model.length - 1,

              itemBuilder: (context, index) =>
                  NewsItem(image_news: state.model[index+1].urlToImage ??"",
                    title_news: state.model[index].title ??"",

                  ),

            ),
          )
        ],


      );
    }
    return SizedBox();
  },
),




    ),
);
  }
}

