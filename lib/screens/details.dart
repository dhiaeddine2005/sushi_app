import 'package:flutter/material.dart';
import 'package:food_app/classes/MenuItem.dart';
import 'package:food_app/classes/SushiRestaurant.dart';
import 'package:food_app/screens/data.dart';
import 'package:food_app/screens/menu.dart';

class Details extends StatefulWidget {
  const Details({super.key, required this.food});
  final SushiRestaurant food;

  @override
  State<Details> createState() => _DetailsState();
}

class _DetailsState extends State<Details> {
  double prix = 0;
  List<MenuItem> order = [];

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: Color(0xffFFFDFE),
        body: Column(
          children: [
            Stack(
              clipBehavior: Clip.none,
              children: [
                Container(
                  width: double.infinity,
                  height: 274,
                  color: Color(0xffFFEFE3),
                ),
                Positioned(
                    top: 45,
                    left: 25,
                    child: Image.asset(
                      "lib/assets/Image3.png",
                      width: 350,
                      height: 320,
                      fit: BoxFit.cover,
                    )),
                Padding(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 20.0, vertical: 40),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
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
                        child: IconButton(
                            onPressed: () {
                              Navigator.pop(context);
                            },
                            icon: Icon(Icons.arrow_back)),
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
                        child: Icon(Icons.favorite_border_outlined),
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(
                      left: 20.0, right: 20, top: 210, bottom: 20),
                  child: Container(
                    padding: EdgeInsets.all(16),
                    width: double.infinity,
                    height: 150,
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(16),
                        color: Colors.white,
                        boxShadow: [
                          BoxShadow(
                            color: Color.fromRGBO(0, 0, 0, 0.08),
                            offset: Offset(0, 8),
                            blurRadius: 24,
                          ),
                        ]),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              widget.food.name,
                              style: TextStyle(
                                  fontSize: 20, fontWeight: FontWeight.w700),
                            ),
                            Text(
                              "\$\$",
                              style: TextStyle(
                                  color: Color(0xffff593c), fontSize: 16),
                            )
                          ],
                        ),
                        Row(
                          children: [
                            Icon(
                              Icons.star,
                              color: Color(0xffff593c),
                              size: 20,
                            ),
                            SizedBox(
                              width: 4,
                            ),
                            Text("${widget.food.rating}",
                                style: TextStyle(
                                  fontSize: 14,
                                )),
                            SizedBox(
                              width: 4,
                            ),
                            Text(
                              "(${widget.food.reviews} reviews)",
                              style: TextStyle(color: Color(0xff8e8e93)),
                            ),
                            SizedBox(
                              width: 16,
                            ),
                            Icon(
                              Icons.access_time_filled,
                              color: Color(0xffff593c),
                              size: 20,
                            ),
                            SizedBox(
                              width: 4,
                            ),
                            Text(widget.food.deliveryTime),
                          ],
                        ),
                        Text(
                          widget.food.description,
                          style: TextStyle(color: Color(0xff8e8e93)),
                        ),
                        SizedBox(
                          height: 16,
                        ),
                        Row(
                          children: [
                            caty(txt: widget.food.tags[0]),
                            caty(txt: widget.food.tags[1]),
                            caty(txt: widget.food.tags[2]),
                            caty(txt: widget.food.tags[3]),
                          ],
                        )
                      ],
                    ),
                  ),
                )
              ],
            ),
            Padding(
              padding: const EdgeInsets.only(left: 20.0),
              child: category_list(category: categories),
            ),
            SizedBox(
              height: 20,
            ),
            Expanded(
                child: GridView.builder(
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: 0,
                      mainAxisSpacing: 16,
                      childAspectRatio: 8 / 8,
                    ),
                    itemCount: widget.food.menuItems.length,
                    itemBuilder: (context, index) {
                      return Container(
                          margin: EdgeInsets.symmetric(horizontal: 13),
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
                                  widget.food.menuItems[index].image,
                                  height: 110,
                                  width: 110,
                                  fit: BoxFit.cover,
                                ),
                              ),
                              SizedBox(
                                height: 10,
                              ),
                              Text(
                                widget.food.menuItems[index].name,
                                style: TextStyle(
                                    fontSize: 16, fontWeight: FontWeight.w700),
                              ),
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                      "${widget.food.menuItems[index].price}\$"),
                                  Container(
                                    width: 28,
                                    height: 28,
                                    decoration: const BoxDecoration(
                                      color: Color(0xffff593c),
                                      shape: BoxShape.circle,
                                    ),
                                    child: IconButton(
                                      padding: EdgeInsets
                                          .zero, // remove internal padding
                                      constraints:
                                          const BoxConstraints(), // remove default min size (48x48)
                                      icon: const Icon(
                                        Icons.add,
                                        size: 20,
                                        color: Colors.white,
                                      ),
                                      onPressed: () {
                                        setState(() {
                                          prix += widget
                                              .food.menuItems[index].price;
                                          order.add(
                                              widget.food.menuItems[index]);
                                        });
                                      },
                                    ),
                                  ),
                                ],
                              )
                            ],
                          ));
                    })),
            Container(
              padding: EdgeInsets.only(left: 20, right: 20, top: 8),
              width: double.infinity,
              decoration: BoxDecoration(
                boxShadow: [
                  BoxShadow(
                      offset: Offset(0, 0),
                      blurRadius: 12,
                      color: Colors.black.withOpacity(0.1))
                ],
                color: Colors.white,
              ),
              height: 60,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "\$${prix}",
                        style: TextStyle(
                            fontWeight: FontWeight.w700, fontSize: 18),
                      ),
                      Text(
                        "Total ${order.length} item",
                        style: TextStyle(color: Color(0xff8e8e93)),
                      ),
                    ],
                  ),
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(99),
                        color: Color(0xffff593c)),
                    child: Text(
                      "Go to orders",
                      style: TextStyle(color: Colors.white),
                    ),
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

class caty extends StatelessWidget {
  caty({
    super.key,
    required this.txt,
  });
  final String txt;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(right: 8),
      padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(99),
        color: Color(0xffF7F8FA),
      ),
      child: Text(
        txt,
        style: TextStyle(color: Color(0xff808087)),
      ),
    );
  }
}
