import 'package:flutter/material.dart';
import 'package:food_app/screens/data.dart';
import 'package:food_app/screens/details.dart';
import 'package:food_app/screens/notification.dart';

class home_page extends StatefulWidget {
  const home_page({super.key});

  @override
  State<home_page> createState() => _home_pageState();
}

class _home_pageState extends State<home_page> {
  List<bool> isFavorite = [false, false, false, false];

  @override
  Widget build(BuildContext context) {
    return SafeArea(
        child: Scaffold(
      backgroundColor: Color(0xffFFFDFE),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 20),
        child: Column(
          children: [
            Row(
              children: [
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
                  child: Icon(Icons.pin_drop_outlined),
                ),
                SizedBox(
                  width: 8,
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Deliver now",
                      style: TextStyle(color: Colors.grey, fontSize: 14),
                    ),
                    Text(
                      "123 Tokyo Lane",
                      style:
                          TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                    )
                  ],
                ),
                SizedBox(
                  width: 145,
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
                        )
                      ]),
                  child:Stack(
                    children:[
                      IconButton(
                        onPressed: () {
                          Navigator.push(context,
                              MaterialPageRoute(builder: (context) => Notif()));
                        }, icon:  Icon(Icons.notifications_outlined),),
                         Positioned(
                          left: 11,
                          top: 10,
                          child: Container(
                            width: 8,
                            height: 8,
                            decoration: BoxDecoration(color:mynotif.isNotEmpty ? Colors.red:Colors.transparent,borderRadius: BorderRadius.circular(99)),
                          ),
                        )
                    ] 
                  ),
                ),
              ],
            ),
            SizedBox(
              height: 28,
            ),
            Container(
              decoration: BoxDecoration(boxShadow: [
                BoxShadow(
                  color: Color.fromRGBO(0, 0, 0, 0.08),
                  offset: Offset(0, 2),
                  blurRadius: 16,
                )
              ]),
              child: TextField(
                decoration: InputDecoration(
                    prefixIcon: Icon(
                      Icons.search,
                    ),
                    hintText: "Search sushi, rolls, sashimi...",
                    suffixIcon: Icon(
                      Icons.mic,
                      color: Color(0xff8e8e93),
                    ),
                    filled: true,
                    fillColor: Colors.white,
                    border: OutlineInputBorder(
                      borderSide: BorderSide.none,
                      borderRadius: BorderRadius.circular(99),
                    )),
                style: TextStyle(color: Color(0xff8e8e93)),
              ),
            ),
            SizedBox(
              height: 28,
            ),
            SizedBox(
              height: 64,
              child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: sushiCategories.length,
                  itemBuilder: (context, index) {
                    return Container(
                      decoration: BoxDecoration(
                        boxShadow: [
                          BoxShadow(
                            color: Color.fromRGBO(0, 0, 0, 0.08),
                            offset: Offset(0, 4),
                            blurRadius: 12,
                          )
                        ],
                        borderRadius: BorderRadius.circular(16),
                        color: Colors.white,
                      ),
                      margin: EdgeInsets.only(right: 12),
                      padding:
                          EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                      height: 64,
                      width: 75,
                      child: Column(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Image.asset(
                              sushiCategories[index]["icon"],
                              height: 25,
                              width: 25,
                              fit: BoxFit.cover,
                            ),
                            SizedBox(
                              height: 6,
                            ),
                            Text(
                              sushiCategories[index]["name"],
                              style: TextStyle(
                                  fontSize: 11, fontWeight: FontWeight.w700),
                            )
                          ]),
                    );
                  }),
            ),
            SizedBox(
              height: 24,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Explore Sushi",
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
            SizedBox(
              height: 16,
            ),
            Expanded(
                child: GridView.builder(
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: 12,
                      mainAxisSpacing: 12,
                      childAspectRatio: 8 / 9.7,
                    ),
                    itemCount: exploreSushi.length,
                    itemBuilder: (context, index) {
                      return GestureDetector(
                        onTap: () {
                          Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (context) => Details(food:exploreSushi[index])));
                        },
                        child: Container(
                            padding: EdgeInsets.only(
                              left: 12,
                              top: 12,
                            ),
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
                              children: [
                                Padding(
                                  padding: const EdgeInsets.only(right: 10.0),
                                  child: Image.asset(
                                    exploreSushi[index].image,
                                    height: 110,
                                    width: 110,
                                    fit: BoxFit.cover,
                                  ),
                                ),
                                SizedBox(
                                  height: 3,
                                ),
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      exploreSushi[index].name,
                                      style: TextStyle(
                                          fontSize: 15,
                                          fontWeight: FontWeight.w700),
                                    ),
                                    IconButton(
                                      icon: Icon(
                                        isFavorite[index]
                                            ? Icons.favorite
                                            : Icons.favorite_border,
                                        size: 22,
                                        color: Color(0xffff593c),
                                      ),
                                      highlightColor: Colors.transparent,
                                      onPressed: () {
                                        setState(() {
                                          isFavorite[index] =
                                              !isFavorite[index];
                                        });
                                      },
                                    ),
                                  ],
                                ),
                                Row(
                                  children: [
                                    Icon(
                                      Icons.star,
                                      color: Color(0xffff593c),
                                    ),
                                    SizedBox(
                                      width: 4,
                                    ),
                                    Text("${exploreSushi[index].rating}",
                                        style: TextStyle(
                                            color: Color(0xff8e8e93))),
                                    SizedBox(
                                      width: 8,
                                    ),
                                    Text(
                                      exploreSushi[index].deliveryTime,
                                      style:
                                          TextStyle(color: Color(0xff8e8e93)),
                                    ),
                                  ],
                                )
                              ],
                            )),
                      );
                    }))
          ],
        ),
      ),
    ));
  }
}
