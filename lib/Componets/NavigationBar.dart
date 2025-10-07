import 'package:flutter/material.dart';
import 'package:modnews/Controller/BottomNavigationController.dart';
import 'package:get/get.dart';

class myBottomNav extends StatelessWidget {
  const myBottomNav({super.key});

  @override
  Widget build(BuildContext context) {
    BottomNavController controller = Get.put(BottomNavController());
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                padding: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                width: 200,
                height: 60,

                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.primaryContainer,
                  borderRadius: BorderRadius.circular(30.0),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    InkWell(
                      onTap: () {
                        controller.selectedIndex.value = 0;
                      },
                      child: Obx(
                        () => AnimatedContainer(
                          duration: Duration(milliseconds: 300,),
                          curve: Curves.bounceIn,
                          width: 40,
                          height: 40,
                          padding: EdgeInsets.all(5),
                          decoration: BoxDecoration(
                            color: controller.selectedIndex.value == 0
                                ? Theme.of(context).colorScheme.primary
                                : null,
                            borderRadius: BorderRadius.circular(100.0),
                          ),
                          child: Center(
                            child: Icon(
                              Icons.home,
                              size: 25,
                              color: controller.selectedIndex.value == 0
                                  ? Theme.of(context).colorScheme.onBackground
                                  : Theme.of(
                                      context,
                                    ).colorScheme.secondaryContainer,
                            ),
                          ),
                        ),
                      ),
                    ),
                    InkWell(
                      onTap: () {
                        controller.selectedIndex.value = 1;
                      },
                      child: Obx(
                        () => AnimatedContainer(
                          duration: Duration(milliseconds: 300,),
                          curve: Curves.bounceIn,
                          width: 40,
                          height: 40,
                          padding: EdgeInsets.all(5),
                          decoration: BoxDecoration(
                            color: controller.selectedIndex.value == 1
                                ? Theme.of(context).colorScheme.primary
                                : null,
                            borderRadius: BorderRadius.circular(100.0),
                          ),
                          child: Center(
                            child: Icon(
                              Icons.book,
                              size: 25,
                              color: controller.selectedIndex.value == 1
                                  ? Theme.of(context).colorScheme.onBackground
                                  : Theme.of(
                                      context,
                                    ).colorScheme.secondaryContainer,
                            ),
                          ),
                        ),
                      ),
                    ),
                    InkWell(
                      onTap: () {
                        controller.selectedIndex.value = 2;
                      },
                      child: Obx(
                        () => AnimatedContainer(
                          duration: Duration(milliseconds: 300,),
                          curve: Curves.bounceIn,
                          width: 40,
                          height: 40,
                          padding: EdgeInsets.all(5),
                          decoration: BoxDecoration(
                            color: controller.selectedIndex.value == 2
                                ? Theme.of(context).colorScheme.primary
                                : null,
                            borderRadius: BorderRadius.circular(100.0),
                          ),
                          child: Center(
                            child: Icon(
                              Icons.settings,
                              size: 25,
                              color: controller.selectedIndex.value == 2
                                  ? Theme.of(context).colorScheme.onBackground
                                  : Theme.of(
                                      context,
                                    ).colorScheme.secondaryContainer,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
