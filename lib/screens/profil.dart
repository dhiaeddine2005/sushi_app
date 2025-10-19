import 'package:flutter/material.dart';

class Profil extends StatelessWidget {
  const Profil({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
        child: Scaffold(
      backgroundColor: Color(0xffFFFDFE),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Profil",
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
                  child: Icon(Icons.settings),
                ),
              ],
            ),
            SizedBox(
              height: 20,
            ),
            Container(
              padding: EdgeInsets.all(12),
              width: double.infinity,
              height: 197,
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  color: Colors.white,
                  boxShadow: [
                    BoxShadow(
                        color: Colors.black.withOpacity(0.08),
                        offset: Offset(0, 2),
                        blurRadius: 16)
                  ]),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          Image.asset(
                            "lib/assets/Profile photo.png",
                            width: 64,
                            height: 64,
                          ),
                          SizedBox(
                            width: 12,
                          ),
                          Text(
                            "M. Takahashi",
                            style: TextStyle(
                                fontSize: 20, fontWeight: FontWeight.w700),
                          ),
                        ],
                      ),
                      Container(
                        padding:
                            EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(99),
                            color: Color(0xfffff2f2)),
                        child: Text(
                          "edit",
                          style: TextStyle(color: Color(0xffff593c)),
                        ),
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
                      Container(
                        padding:
                            EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(16),
                            color: Color(0xfff7f8fa)),
                        child: Column(
                          children: [
                            Text("45"),
                            Text("Orders"),
                          ],
                        ),
                      ),
                      Container(
                        padding:
                            EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(16),
                            color: Color(0xfff7f8fa)),
                        child: Column(
                          children: [
                            Text("12"),
                            Text("Favorites"),
                          ],
                        ),
                      ),
                      Container(
                        padding:
                            EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(16),
                            color: Color(0xfff7f8fa)),
                        child: Column(
                          children: [
                            Text("5"),
                            Text("Vouchers"),
                          ],
                        ),
                      ),
                    ],
                  )
                ],
              ),
            ),
            SizedBox(
              height: 20,
            ),
            Container(
              width: double.infinity,
              padding: EdgeInsets.all(12),
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  color: Colors.white,
                  boxShadow: [
                    BoxShadow(
                        offset: Offset(0, 4),
                        color: Colors.black.withOpacity(0.12),
                        blurRadius: 16)
                  ]),
              child: Column(
                children: [
                  info(titl: "My Orders",desc: "View past & ongoing orders",ic:Icons.access_time ,),
                  SizedBox(height: 8,),
                  Divider(
                    color: Color(0xffEFEFF6),
                    thickness: 1,
                  ),
                  SizedBox(height: 8,),
                  info(titl: "Favorites",desc: "See your saved dishes",ic:Icons.favorite_border_rounded ,),
                  SizedBox(height: 8,),
                  Divider(
                    color: Color(0xffEFEFF6),
                    thickness: 1,
                  ),
                  SizedBox(height: 8,),
                  info(titl: "My Vouchers",desc: "Check available discounts",ic:Icons.local_activity_outlined ,),
                  SizedBox(height: 8,),
                  Divider(
                    color: Color(0xffEFEFF6),
                    thickness: 1,
                  ),
                  SizedBox(height: 8,),
                  info(titl: "Payment Methods",desc: "Manage cards & wallets",ic:Icons.credit_card ,),
                  ],
              ),
            ),
            SizedBox(height: 16,),
            Container(
              width: double.infinity,
              padding: EdgeInsets.all(12),
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  color: Colors.white,
                  boxShadow: [
                    BoxShadow(
                        offset: Offset(0, 4),
                        color: Colors.black.withOpacity(0.12),
                        blurRadius: 16)
                  ]),
                  child: info(titl: "Help & Support",desc: "Contact us or FAQs",ic:Icons.live_help_outlined ,),
                  ),
          ],
        ),
      ),
    ));
  }
}

class info extends StatelessWidget {
   info({
    super.key,required this.desc,required this.ic,required this.titl
  });
  String titl;
  String desc;
  IconData ic;
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            Container(
              padding: EdgeInsets.all(10),
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  color: Color(0xffF7F8FA)),
              child: Icon(
                ic ,
                size: 20,
                color: Color(0xff808087),
              ),
            ),
            SizedBox(
              width: 12,
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  titl,
                  style: TextStyle(fontWeight: FontWeight.w700, fontSize: 18),
                ),
                Text(
                  desc,
                  style: TextStyle(color: Color(0xff8e8e93)),
                ),
              ],
            ),
          ],
        ),
        IconButton(
            onPressed: () {},
            icon: Icon(
              Icons.arrow_forward_ios,
              color: Color(0xff828282),
            ))
      ],
    );
  }
}
