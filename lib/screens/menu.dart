import 'dart:math';

import 'package:flutter/material.dart';
import 'package:food_app/screens/data.dart';

class Menu extends StatelessWidget {
  Menu({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: Color(0xffFFFDFE),
        body: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Menu",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
                  ),
                  Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(99),
                        color: Colors.white,
                        boxShadow: [
                          BoxShadow(
                            color: Color.fromRGBO(0, 0, 0, 0.07),
                            offset: Offset(0, 2),
                            blurRadius: 6,
                          ),
                        ]),
                    child: Icon(Icons.search),
                  ),
                ],
              ),
              SizedBox(
                height: 20,
              ),
              category_list(category: categories),
              SizedBox(
                height: 24,
              ),
              Stack(clipBehavior: Clip.none, children: [
                Container(
                  width: double.infinity,
                  height: 100,
                  padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(16),
                      gradient: LinearGradient(
                          colors: [Color(0xffFFDFC8), Color(0xffF6C5A3)],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight)),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "20% OFF",
                        style: TextStyle(
                            fontSize: 34,
                            fontWeight: FontWeight.bold,
                            color: Colors.white),
                      ),
                      Text(
                        "On all nigiri sets",
                        style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
                            color: Colors.white),
                      ),
                    ],
                  ),
                ),
                Positioned(
                    left: 164,
                    top: -19,
                    child: Transform.rotate(
                        angle: -171.91 * pi,
                        child: Image.asset("lib/assets/Image2.png"))),
              ]),
              SizedBox(
                height: 32,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Popular Dishes",
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
                  ),
                  Text(
                    "See All",
                    style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color: Color(0xffff593c)),
                  ),
                ],
              ),
              SizedBox(height: 12,),
              Expanded(
                  child: GridView.builder(
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        crossAxisSpacing: 13,
                        mainAxisSpacing: 16,
                        childAspectRatio: 8 / 9,
                      ),
                      itemCount: 4,
                      itemBuilder: (context, index) {
                        return Container(
                            padding: EdgeInsets.all(12),
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(16),
                                color: Colors.white,
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black.withOpacity(0.12),
                                    offset: Offset(0, 4),
                                    blurRadius: 16,
                                  )
                                ]),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Container(
                                  padding: EdgeInsets.symmetric(horizontal: 20),
                                  child: Image.asset(
                                    exploreSushi[1].menuItems[index].image,
                                    height: 110,
                                    width: 110,
                                    fit: BoxFit.cover,
                                  ),
                                ),
                                SizedBox(
                                  height: 7,
                                ),
                                Text(
                                  exploreSushi[1].menuItems[index].name,
                                  style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w700),
                                ),
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text("${exploreSushi[1].menuItems[index].price}\$"),
                                    Stack(children: [
                                      Container(
                                        width: 20,
                                        height: 20,
                                        padding: EdgeInsets.symmetric(
                                            horizontal: 4, vertical: 7),
                                        decoration: BoxDecoration(
                                            borderRadius:
                                                BorderRadius.circular(99),
                                            color: Color(0xffff593c)),
                                      ),
                                      Icon(
                                        Icons.add,
                                        color: Colors.white,
                                        size: 20,
                                      )
                                    ])
                                  ],
                                )
                              ],
                            ));
                      }))
            ],
          ),
        ),
      ),
    );
  }
}

class category_list extends StatefulWidget {
    category_list({
    super.key,
    required this.category,
  });

  final List<String> category;

  @override
  State<category_list> createState() => _category_listState();
}

class _category_listState extends State<category_list> {
   int selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 35,
      child: ListView.builder(
          scrollDirection: Axis.horizontal,
          itemCount: widget.category.length,
          itemBuilder: (context, index) {
             final bool isSelected = selectedIndex == index;
            return GestureDetector(
              onTap: () {
                setState(() {
                selectedIndex = index;
              });

              },
              child:AnimatedContainer(
              duration: const Duration(milliseconds: 100),
                margin: EdgeInsets.only(right: 8),
                padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(99),
                    color: isSelected ? Color(0xffff593c): Colors.white,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.06),
                        offset: Offset(0, 4),
                        blurRadius: 6,
                      )
                    ]),
                child: Text(
                  widget.category[index],
                  style: TextStyle(color:isSelected ? Colors.white: Color(0xff8E8E93)),
                ),
              ),
            );
          }),
    );
  }
}
