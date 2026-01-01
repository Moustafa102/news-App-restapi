import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:projects/model/article_model.dart';

import '../home/home_cubit.dart';
import '../widget/news_item.dart';

class NewsDetail extends StatelessWidget {
  final String image_news;
  final String title_news;
  const NewsDetail({super.key, required this.image_news, required this.title_news});




  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,

      appBar: AppBar(
        backgroundColor: Colors.grey.shade100,

        leading: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Container(
            decoration: BoxDecoration(borderRadius: BorderRadius.circular(25),
              color: Colors.white,
            ),
            child: GestureDetector(
              onTap: () => Navigator.pop(context),
              child: Icon(Icons.arrow_back_ios_new,
                color: Color(0xff000000),
              ),
            ),
          ),
        ),

        title: Text("News Detail",
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),

        ),
        centerTitle: true,

        actions: [

          Padding(
            padding: const EdgeInsets.fromLTRB(16, 10, 4, 10),
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(50),

                color: Colors.white,

              ),

              child: Icon(Icons.bookmark_border_sharp),

            ),

          ),

        ],

      ),


      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          spacing: 10,

          children: [

            Expanded(
              flex: 2,
              child: Image.network(image_news ,
                errorBuilder: (context, error, stackTrace) => Icon(Icons.error_outline),


              ),
            ),

            Row(

              mainAxisAlignment: MainAxisAlignment.spaceBetween,

              children: [
                Expanded(
                  flex: 4,
                  child: Text(title_news,
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                    ),
                    maxLines: 3,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),

                Row(
                  children: [

                    //Icon(Icons.favorite_border),

                    //Text("204"),

                  ],
                )

              ],

            ),

            Text(
              "India vs USA Highlights: Suryakumar Yadav's stunning half-century lead  IND to T20 World Cup 2024 Super 8 stage",
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),

            ),

            Text("""Xiaomi India has denied exiting the offline market for smart TV sales
The rebuttal comes in response to a claim made by  Super Plastronics
Pvt Ltd chief executive officer, Avneet Singh Marwah,  that Xiaomi had
closed its offline television sales last year,  apparently because it had
ceased to serve as a viable business option""",
              style: TextStyle(

                  fontSize: 11,
                  fontWeight: FontWeight.bold
              ),

            ),

            Text(
              """In a statement shared with FE over email, a company spokesperson said  that, “Xiaomi has a strong retail presence across multiple offline  channels besides Mi stores and Mi Homes including multi-brand stores, Mi  Preferred Partners as well as large format stores like Reliance,  Vijay Sales, Poorvika, Sangeetha, etc,” adding that brick-and-mortar  channels have been contributing to 50 percent of its smart TV sales in  the country""",
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 11,

              ),
            ),

            Text(
              """Underscoring the importance of offline to showcase “the superior quality  of Xiaomi smart TVs, and compare it with other marginal, fragmented  players,” the spokesperson reiterated that Xiaomi will continue to  strengthen its offline business across all categories, smart TVs  included, giving the best experience and choices across channels to its  customers.""",
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 11,

              ),
            ),

          ],
        ),
      ),


    );
  }
}
