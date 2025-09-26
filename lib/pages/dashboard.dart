import 'package:booking_apps_day_4/pages/support.dart';
import 'package:flutter/material.dart';
import 'package:google_nav_bar/google_nav_bar.dart';
import 'package:lottie/lottie.dart';

class Dashboard extends StatefulWidget {
  const Dashboard({super.key});

  @override
  State<Dashboard> createState() => _DashboardState();
}

class _DashboardState extends State<Dashboard> {
  int _selectedIndex = 0;
  bool isVisible = true;
  bool isClaimed = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Searchbar
              Row(
                children: [
                  Padding(
                    padding: const EdgeInsets.only(left: 16.0, right: 8),
                    child: SizedBox(
                      height: 42,
                      width: 320,
                      child: TextField(
                        decoration: InputDecoration(
                          prefixIcon: Icon(Icons.search_rounded, size: 24),
                          hintText: "Find services, food, or places",
                          hintStyle: TextStyle(
                            fontWeight: FontWeight.w300,
                            fontSize: 14,
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(
                              50.0,
                            ), // Rounded corners
                            borderSide: BorderSide(
                              color: Colors
                                  .black12, // Green border for enabled state
                              width: 1.0,
                            ),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(
                              50.0,
                            ), // Rounded corners
                            borderSide: BorderSide(
                              color:
                                  Colors.blue, // Blue border for focused state
                              width: 2.0,
                            ),
                          ),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(
                              50.0,
                            ), // Default border
                          ),
                          fillColor: Colors.grey[100],
                          filled: true,
                        ),
                      ),
                    ),
                  ),
                  CircleAvatar(
                    radius: 24,
                    backgroundColor: Colors.black12,
                    child: CircleAvatar(
                      radius: 23,
                      backgroundColor: Colors.white,
                      child: Icon(
                        Icons.person,
                        color: Colors.deepOrange,
                        size: 32,
                      ),
                    ),
                  ),
                ],
              ),
              // Location
              Padding(
                padding: const EdgeInsets.only(left: 16.0, top: 8),
                child: Row(
                  children: [
                    CircleAvatar(
                      radius: 13,
                      backgroundColor: Colors.black12,
                      child: CircleAvatar(
                        radius: 12,
                        backgroundColor: Colors.white,
                        child: Icon(
                          Icons.my_location,
                          color: Colors.black87,
                          size: 14,
                        ),
                      ),
                    ),
                    SizedBox(width: 6),
                    Text(
                      "Cimahi, Jawa Barat",
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 13,
                      ),
                    ),
                    Icon(Icons.arrow_drop_down_rounded),
                  ],
                ),
              ),
              // Ads
              Padding(
                padding: const EdgeInsets.only(left: 16.0, top: 8, right: 12),
                child: Container(
                  width: double.infinity,
                  height: 180,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(24),
                    color: Colors.deepOrangeAccent,
                  ),
                  child: Row(
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              "New member discount!",
                              style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.w300,
                                fontSize: 16,
                              ),
                            ),
                            Text(
                              "Up to 60%",
                              style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 28,
                              ),
                            ),
                            ElevatedButton(
                              onPressed: () {
                                setState(() {
                                  isClaimed = !isClaimed;
                                });
                              },
                              child: Text(
                                isClaimed ? "Claimed" : "Claim now!",
                                style: TextStyle(
                                  color: Colors.black,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(
                        width: 160,
                        child: Lottie.network(
                          'https://lottie.host/22141038-2c64-41dc-a7c1-854d7584a677/T74bJTyCFp.json',
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              // Balance
              Padding(
                padding: const EdgeInsets.only(left: 16.0, top: 8, right: 12),
                child: Container(
                  height: 80,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(24),
                    color: Colors.white,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black12,
                        blurRadius: 4,
                        offset: Offset(0, 0),
                      ),
                    ],
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      SizedBox(width: 12),
                      CircleAvatar(
                        radius: 19,
                        child: CircleAvatar(
                          radius: 18,
                          backgroundColor: Colors.white,
                          child: Icon(
                            Icons.wallet,
                            color: Colors.deepOrangeAccent,
                          ),
                        ),
                      ),
                      SizedBox(width: 8),
                      Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Text("Balance"),
                              SizedBox(width: 4),
                              GestureDetector(
                                onTap: () {
                                  // Handle visibility toggle
                                  setState(() {
                                    isVisible = !isVisible;
                                  });
                                },
                                child: Icon(
                                  !isVisible
                                      ? Icons.visibility_off_outlined
                                      : Icons.visibility_outlined,
                                  size: 16,
                                  color: Colors.black45,
                                ),
                              ),
                            ],
                          ),
                          Text(
                            isVisible ? "Rp. 100.000" : "******",
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ],
                      ),
                      Spacer(),
                      Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          CircleAvatar(
                            radius: 18,
                            backgroundColor: Colors.deepOrangeAccent,
                            child: Icon(
                              Icons.payments_outlined,
                              color: Colors.white,
                            ),
                          ),
                          Text(
                            "Pay",
                            style: TextStyle(fontWeight: FontWeight.w500),
                          ),
                        ],
                      ),
                      SizedBox(width: 8),
                      Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          CircleAvatar(
                            radius: 18,
                            backgroundColor: Colors.deepOrangeAccent,
                            child: Icon(Icons.add_sharp, color: Colors.white),
                          ),
                          Text(
                            "Top Up",
                            style: TextStyle(fontWeight: FontWeight.w500),
                          ),
                        ],
                      ),
                      SizedBox(width: 8),
                      Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          CircleAvatar(
                            radius: 18,
                            backgroundColor: Colors.deepOrangeAccent,
                            child: Icon(
                              Icons.more_horiz_rounded,
                              color: Colors.white,
                            ),
                          ),
                          Text(
                            "More",
                            style: TextStyle(fontWeight: FontWeight.w500),
                          ),
                        ],
                      ),
                      SizedBox(width: 12),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 16),
              // Services
              GestureDetector(
                onTap: () {
                  // Navigate to services page
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (context) => Scaffold(
                        appBar: AppBar(title: Text("Services")),
                        body: Center(child: Text("Services Page")),
                      ),
                    ),
                  );
                },
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    Column(
                      children: [
                        Image.asset("assets/image/icon1.png", width: 80),
                        Text(
                          "Bike",
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                    Column(
                      children: [
                        Image.asset("assets/image/icon2.png", width: 80),
                        Text(
                          "Car",
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                    Column(
                      children: [
                        Image.asset("assets/image/icon3.png", width: 80),
                        Text(
                          "Bycicle",
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                    Column(
                      children: [
                        Image.asset("assets/image/icon4.png", width: 80),
                        Text(
                          "Limo",
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Column(
                    children: [
                      Image.asset("assets/image/icon5.png", width: 80),
                      Text(
                        "Truck",
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                  Column(
                    children: [
                      Image.asset("assets/image/icon6.png", width: 80),
                      Text(
                        "Pick Up",
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                  Column(
                    children: [
                      Image.asset("assets/image/icon7.png", width: 80),
                      Text(
                        "Heli",
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                  Column(
                    children: [
                      SizedBox(height: 24),
                      SizedBox(
                        height: 40,
                        width: 80,
                        child: CircleAvatar(
                          backgroundColor: Colors.deepOrangeAccent,
                          radius: 20,
                          child: Icon(
                            Icons.more_horiz_rounded,
                            color: Colors.white,
                          ),
                        ),
                      ),
                      SizedBox(height: 15),
                      Text(
                        "See More",
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              // Mission
              Padding(
                padding: const EdgeInsets.only(left: 16.0, top: 12, right: 12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Mission",
                      style: TextStyle(
                        fontWeight: FontWeight.w700,
                        fontSize: 24,
                      ),
                    ),
                    Text("Complete your mission and get rewards!"),
                    SizedBox(height: 12),
                    Mission(),
                    SizedBox(height: 12),
                    Mission(
                      number: "2",
                      title: "Make your first transaction",
                      bgColor: Colors.green[400],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(blurRadius: 20, color: Colors.black.withOpacity(.1)),
          ],
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 15.0, vertical: 8),
            child: GNav(
              rippleColor: Colors.deepOrange[300]!,
              hoverColor: Colors.deepOrange[100]!,
              gap: 8,
              activeColor: Colors.deepOrange,
              iconSize: 24,
              padding: EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              duration: Duration(milliseconds: 400),
              tabBackgroundColor: Colors.white!,
              tabActiveBorder: Border.all(color: Colors.deepOrange, width: 1),
              tabBorderRadius: 24,
              color: Colors.black,
              tabs: [
                GButton(icon: Icons.home_filled, text: 'Home'),
                GButton(icon: Icons.card_giftcard, text: 'Mission'),
                GButton(icon: Icons.receipt_long, text: 'Transaction'),
                GButton(icon: Icons.chat, text: 'Chat'),
              ],
              selectedIndex: _selectedIndex,
              onTabChange: (index) {
                setState(() {
                  _selectedIndex = index;
                });
              },
            ),
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.white70,
        onPressed: () {
          // Navigate to chat page
          Navigator.of(
            context,
          ).push(MaterialPageRoute(builder: (context) => ChatSupport()));
        },
        child: Image.asset("assets/image/cs.png"),
      ),
    );
  }
}

class Mission extends StatefulWidget {
  final String? number;
  final String? title;
  final Color? bgColor;
  const Mission({this.number, this.title, this.bgColor, super.key});

  @override
  State<Mission> createState() => _MissionState();
}

class _MissionState extends State<Mission> {
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 50,
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        color: widget.bgColor ?? Colors.deepOrange[400],
      ),
      child: Row(
        children: [
          SizedBox(width: 12),
          CircleAvatar(
            backgroundColor: Colors.white,
            foregroundColor: Colors.deepOrange,
            radius: 14,
            child: Text(
              widget.number ?? "1",
              style: TextStyle(
                color: widget.bgColor ?? Colors.deepOrange,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          SizedBox(width: 12),
          Text(
            widget.title ?? "Complete your profile",
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w600,
              fontSize: 16,
            ),
          ),
          Spacer(),
          Icon(Icons.arrow_forward_ios_rounded, color: Colors.white),
          SizedBox(width: 12),
        ],
      ),
    );
  }
}
