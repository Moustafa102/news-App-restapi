import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:projects/core/resources/app_icons.dart';

import '../home/home_cubit.dart';
import 'Search_results.dart';

class Explore extends StatefulWidget {
  const Explore({super.key});

  @override
  State<Explore> createState() => _ExploreState();
}

class _ExploreState extends State<Explore> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
          body: Padding(
    padding: const EdgeInsets.fromLTRB(30, 50, 20, 0),
    child: Column(

      children: [

        Row(
          children: [
            Expanded(
              child: TextFormField(
                onFieldSubmitted: (value) => Navigator.of(context).push(MaterialPageRoute(builder: (context) => SearchResults(search: value,),)),
                decoration: InputDecoration(filled: true,
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                  fillColor: Color(0xffF0EFF0),
                  //hint: Text("Explore"),

                  prefixIcon: Icon(Icons.search_rounded,
                    color: Color(0xff8A8184),
                  ),

                  suffixIcon: Padding(
                    padding: const EdgeInsets.all(12.0),
                    child: SvgPicture.asset(AppIcons.remove_icon,


                    ),
                  )

              ),

              ),
            ),
            SizedBox(height: 100,),

            Padding(
              padding: const EdgeInsets.all(8.0),
              child: GestureDetector(
                onTap: () =>Navigator.pop(context),
                child: Text("Cancel",
                  style: TextStyle(
                    color: Color(0xff0E0AB1)
                  ),
                
                ),
              ),
            ),

          ],

        ),

      ],

    ),
          ),
    );
  }
}
