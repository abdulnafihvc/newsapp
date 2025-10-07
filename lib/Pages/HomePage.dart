import 'package:flutter/material.dart';
import 'package:modnews/Componets/NavigationBar.dart';
import 'package:modnews/Pages/HomePage/Widgets/NewsTile.dart';
import 'package:modnews/Pages/HomePage/Widgets/TrandingCard.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "NEWSEEKERS",
          style: Theme.of(context).textTheme.headlineLarge,
        ),
      ),

      floatingActionButton: myBottomNav(),

      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: SingleChildScrollView(
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "hottest News",
                    style: Theme.of(context).textTheme.bodyLarge,
                  ),
                  Text(
                    "See All",
                    style: Theme.of(context).textTheme.labelSmall,
                  ),
                ],
              ),
              SizedBox(height: 20),
              const SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    Trandingcard(
                      imageUrl:
                          "https://img.mathrubhumi.com/view/acePublic/alias/contentid/1mbueof68e2e00ut8a0/1/haaland-jpg.webp?f=3%3A2&q=0.75&w=900",

                      title:
                          "We are watching the greatest goalscorer to ever play in English football’",

                      author: "nafihvc",

                      tag: "Tranding no 1",

                      time: "2h ago",
                    ),

                    Trandingcard(
                      imageUrl:
                          "https://static.cricbuzz.com/a/img/v1/595x396/i1/c768604/sidra-amin-has-been-reprimande.jpg",

                      title:
                          "Sidra Amin reprimanded for code of conduct breach during India clash’",

                      author: "nafihvc",

                      tag: "Tranding no 1",

                      time: "2h ago",
                    ),

                    Trandingcard(
                      imageUrl:
                          "https://www.aljazeera.com/wp-content/uploads/2025/10/2025-10-05T021814Z_1951303835_MT1USATODAY27250483_RTRMADP_3_MLS-NEW-ENGLAND-REVOLUTION-AT-INTER-MIAMI-CF-1759632337.jpg?resize=770%2C513&quality=80",

                      title:
                          "Lionel Messi assists Inter Miami back into win column against Revolution’",

                      author: "nafihvc",

                      tag: "Tranding no 1",

                      time: "2h ago",
                    ),
                  ],
                ),
              ),
              SizedBox(height: 15),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    " News For You",
                    style: Theme.of(context).textTheme.bodyLarge,
                  ),
                  Text(
                    "See All",
                    style: Theme.of(context).textTheme.labelSmall,
                  ),
                ],
              ),
              SizedBox(height: 15),
              Column(
                children: [
                  Newstile(
                    imageUrl:
                        "https://img.mathrubhumi.com/view/acePublic/alias/contentid/1mbueof68e2e00ut8a0/1/haaland-jpg.webp?f=3%3A2&q=0.75&w=900",

                    title:
                        "We are watching the greatest goalscorer to ever play in English football’",

                    author: "nafihvc",

                    time: "2h ago",
                  ),
                  Newstile(
                    imageUrl:
                        "https://static.cricbuzz.com/a/img/v1/595x396/i1/c768604/sidra-amin-has-been-reprimande.jpg",

                    title:
                        "Sidra Amin reprimanded for code of conduct breach during India clash’",

                    author: "nafihvc",

                    time: "2h ago",
                  ),
                  Newstile(
                    imageUrl:
                        "https://www.aljazeera.com/wp-content/uploads/2025/10/2025-10-05T021814Z_1951303835_MT1USATODAY27250483_RTRMADP_3_MLS-NEW-ENGLAND-REVOLUTION-AT-INTER-MIAMI-CF-1759632337.jpg?resize=770%2C513&quality=80",

                    title:
                        "Lionel Messi assists Inter Miami back into win column against Revolution’",

                    author: "nafihvc",

                    time: "2h ago",
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
