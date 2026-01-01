import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';

class SearchResultItem extends StatelessWidget {
  final String resultImage;
  final String resultTitle;
  final String resultDescription;
  final String resultDate;

  const SearchResultItem({
    super.key,
    required this.resultImage,
    required this.resultTitle,
    this.resultDescription = '',
    this.resultDate = '',
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    resultTitle,
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  SizedBox(height: 4),
                  if (resultDescription.isNotEmpty)
                    Text(
                      resultDescription,
                      style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  SizedBox(height: 8),
                  if (resultDate.isNotEmpty)
                    Text(
                      resultDate,
                      style: TextStyle(color: Color(0xffD2B0B0)),
                    ),
                ],
              ),
            ),
          ),
          Image.network(
            resultImage,
            width: 100,
            height: 100,
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) {
              return Container(
                width: 100,
                height: 100,
                color: Colors.grey[300],
                child: Icon(Icons.error),
              );
            },
          ),
        ],
      ),
    );
  }
}