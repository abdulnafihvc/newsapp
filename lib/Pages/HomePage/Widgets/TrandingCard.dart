import 'package:flutter/material.dart';

class Trandingcard extends StatelessWidget {
  final String imageUrl;
  final String tag ;
  final String time ;
  final String title ;
  final String author ; 

  const Trandingcard({
    super.key,
    required this.imageUrl,
    required this.tag,
    required this.time,
    required this.title,
    required this.author,
  });


  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(right: 10),
      padding: EdgeInsets.all(10),
      //height: 300,
      width: 280,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        color: Theme.of(context).colorScheme.primaryContainer,
      ),
      child: Column(
        children: [
          Container(
            height: 200,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10.0),
              color: Theme.of(context).colorScheme.background,
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(10.0),
              child: Image.network(imageUrl,
            fit: BoxFit.values[2]),
            ),
          ),
          SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "$tag",
                style: Theme.of(context).textTheme.labelSmall,
              ),
              Text("$time", style: Theme.of(context).textTheme.labelSmall),
            ],
          ),
          SizedBox(height: 5),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Flexible(
                child: Text(
                  "$title",
                  maxLines: 2,
                  style: Theme.of(context).textTheme.bodyMedium,
                  
                ),
              ),
              Icon(
                Icons.bookmark_border_outlined,
                color: Theme.of(context).colorScheme.primary,
              ),
            ],
          ),
          SizedBox(height: 10.0),
          Row(
            children: [
              SizedBox(width: 10),
              CircleAvatar(
                radius: 15,
                backgroundColor: Theme.of(context).colorScheme.primary,
              ),

              SizedBox(width: 7),
              Text("$author"),
            ],
          ),
        ],
      ),
    );
  }
}
