import 'package:flutter/material.dart';

import '../newsDetail/news_detail.dart';

class NewsItem extends StatelessWidget {

  final String image_news;
  final String title_news;


  const NewsItem({super.key, required this.image_news, required this.title_news});

  @override
  Widget build(BuildContext context) {
    return  Padding(
      padding: const EdgeInsets.all(8.0),
      child: GestureDetector(
        onTap: () => Navigator.of(context).push(
            MaterialPageRoute(builder:(context) => NewsDetail(image_news: image_news, title_news: title_news,),)),
        child: Row(
          spacing: 8,
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,

          children: [

            Expanded(
              flex: 2,
              child: Image.network(image_news,
                width: 148,
                height: 91,
                errorBuilder: (context, error, stackTrace) => Icon(Icons.error,
                  color: Colors.red,

                ),

              ),
            ),

            Expanded(
              flex: 4,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,

                children: [

                  Text(title_news,
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.bold,

                    ),

                  ),

                  Text("Chhattisgarh Polls: Ex Cong\n MLA Blames TS Deo For Losing\n Power",

                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,

                    ),


                  ),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,

                    children: [

                      Text("June 13,2024",

                        style: TextStyle(

                            color: Color(0xffD2B0B0)
                        ),


                      ),

                    ],
                  )

                ],
              ),
            )

          ],

        ),
      ),
    );

  }
}
