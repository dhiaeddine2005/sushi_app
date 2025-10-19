import 'package:flutter/material.dart';

class Orders extends StatelessWidget {
  const Orders({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "My Orders",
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
              Text(
                "Order Summary",
                style: TextStyle(fontWeight: FontWeight.w700, fontSize: 18),
              ),
              SizedBox(
                height: 16,
              ),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 12, vertical: 16),
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16),
                    color: Colors.white,
                    boxShadow: [
                      BoxShadow(
                          offset: Offset(0, 4),
                          blurRadius: 16,
                          color: Colors.black.withOpacity(0.12))
                    ]),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Image.asset(
                          "lib/assets/card8.png",
                          width: 88,
                          height: 88,
                          fit: BoxFit.cover,
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Row(
                              children: [
                                Text(
                                  "Salmon Nigiri Set",
                                  style: TextStyle(fontWeight: FontWeight.w700),
                                ),
                                SizedBox(
                                  width: 50,
                                ),
                                Text("\$12.50"),
                              ],
                            ),
                            Text(
                              "Delicious salmon nigiri with fresh wasabi",
                              style: TextStyle(
                                  color: Color(0xff8e8e93), fontSize: 12),
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                            SizedBox(
                              height: 6,
                            ),
                            Container(
                              padding: EdgeInsets.symmetric(
                                  horizontal: 3, vertical: 2),
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(99),
                                  color: Color(0xfff7f8fa)),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Icon(
                                    Icons.remove,
                                    size: 18,
                                  ),
                                  Text("1"),
                                  Icon(
                                    Icons.add,
                                    size: 18,
                                  ),
                                ],
                              ),
                            )
                          ],
                        )
                      ],
                    ),
                    Divider(
                      color: Color(0xffEFEFF6),
                      thickness: 1,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text("Total 2 Items",
                            style: TextStyle(
                                color: Color(0xff8e8e93), fontSize: 14)),
                        Text(
                          "\$25.00",
                        ),
                      ],
                    ),
                    SizedBox(
                      height: 16,
                    ),
                    Container(
                      padding:
                          EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                      width: double.infinity,
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(99),
                          color: Color(0xffff593c)),
                      child: Center(
                          child: Text("data",
                              style: TextStyle(
                                  color: Colors.white, fontSize: 18))),
                    )
                  ],
                ),
              ),
              SizedBox(
                height: 16,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Ordered Items",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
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
              Expanded(
                  child: ListView.builder(
                      itemCount: 2,
                      itemBuilder: (context, index) {
                        return Container(
                          padding: EdgeInsets.all(12),
                          margin: EdgeInsets.symmetric(vertical: 8),
                          decoration: BoxDecoration(borderRadius: BorderRadius.circular(16),color: Colors.white,boxShadow: [
                            BoxShadow(
                              offset: Offset(0, 4),
                              blurRadius: 16,
                              color: Colors.black.withOpacity(0.12),
                            )
                          ]),
                          child: Row(
                            children: [
                              Image.asset("lib/assets/card9.png",width:88 ,height:88 ,fit: BoxFit.cover,),
                              SizedBox(width: 14,),
                              Column(
                                mainAxisSize: MainAxisSize.max,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text("Japanese Sushi Bento",style: TextStyle(fontWeight: FontWeight.w700,fontSize: 16),),
                                  Text("Delivery  123 Tokyo Lane",style: TextStyle(color: Color(0xff8e8e93),fontSize: 12),),
                                  Text("From Sushi World",style: TextStyle(color: Color(0xff8e8e93),fontSize: 12),),
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text("Arriving",style: TextStyle(color: Color(0xffff593c),fontSize: 12),),
                                      SizedBox(width: 114,),
                                      Container(
                                        padding: EdgeInsets.symmetric(horizontal: 16,vertical: 4),
                                        decoration: BoxDecoration(borderRadius: BorderRadius.circular(99),color: Color(0xffff593c)),
                                        child: Text("track",style: TextStyle(fontSize: 16,color: Colors.white),),
                                      )
                                    ],
                                  )
                                ],
                              )
                            ],
                          ),
                          
                        );
                      }))
            ],
          ),
        ),
      ),
    );
  }
}
