import 'package:ajio/tabs/home_kitchen.dart';
import 'package:ajio/tabs/kids.dart';
import 'package:ajio/tabs/men.dart';
import 'package:ajio/tabs/sale.dart';
import 'package:ajio/tabs/tab_all.dart';
import 'package:ajio/tabs/women.dart';
import 'package:flutter/material.dart';
import 'package:iconly/iconly.dart';


class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 6,
      child: Scaffold(
        appBar: AppBar(
          title: SizedBox(
            height: 40,
            child: TextField(
                  decoration: InputDecoration(
                    filled: true,
                    fillColor:  const Color.fromARGB(126, 214, 214, 235),
                    enabledBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: Colors.transparent),
                      borderRadius: BorderRadius.circular(10)
                    ),
                    prefixIcon: Padding(
                      padding: const EdgeInsets.all(6.0),
                      child: Image.asset('assets/slogo.png',
                      height: 14,
                      width: 14),
                    ),
                    hintText: 'Search by product ,brand...',
                    hintStyle: TextStyle(
                      color: Colors.grey,
                      fontSize: 12
                    ),
                    suffixIcon: Icon(IconlyLight.camera, size: 20,)
                  ),
                ),
          ),
              actions: [
                Icon(IconlyLight.notification,
                size: 30,),
                SizedBox(width: 10,),
                Icon(Icons.favorite_outline_outlined,
                size: 30,),
                SizedBox(width: 10,),
                Icon(IconlyLight.bag,
                size: 30,),
                SizedBox(width: 10,)
              ],
        bottom: PreferredSize(
          preferredSize: Size.fromHeight(90),
          child: Column(mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                height: 0.2,
                decoration: BoxDecoration(
                  color: Colors.transparent,
                  boxShadow: 
                  [
                    BoxShadow(
                      color: Colors.black,
                      offset: Offset(0, 0.5),
                      blurRadius: 1,
                    )
                  ]
                ),
              ),
              SizedBox(height: 5,),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Row(
                  children: [
                    SizedBox(height: 10,),
                    Icon(Icons.location_on,size: 20,),
                    Text('No location found',
                    style: TextStyle(
                      fontWeight: FontWeight.w300)),
                    Spacer(flex: 1,),
                    Text('Enter location',
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: 13,
                      color: const Color.fromARGB(255, 53, 117, 172)
                    ),)
                  ],
                ),
              ),
              Container(
                height: 0.2,
                decoration: BoxDecoration(
                  color: Colors.transparent,
                  boxShadow: 
                  [
                    BoxShadow(
                      color: Colors.black,
                      offset: Offset(0, 0.5),
                      blurRadius: 1,
                    )
                  ]
                ),
              ),
              TabBar(
                indicatorColor: Colors.black,
                dividerColor: Colors.transparent,
                labelColor: Colors.black,
                labelStyle: TextStyle(fontFamily: 'NuggetMed'),
                isScrollable: true,
                tabs: [
                Tab(icon: Icon(Icons.home)),
                Tab(child: Row(
                  children: [
                    CircleAvatar(
                      radius: 14,
                      backgroundImage: AssetImage('assets/mentab.avif'),
                    ),
                    Text('Men')
                  ],
                ),),
                Tab(child: Row(
                  children: [
                    CircleAvatar(
                      radius: 10,
                      backgroundImage: AssetImage('assets/womenTab.avif'),
                    ),
                    Text('Women')
                  ],
                ),),
                Tab(child: Row(
                  children: [
                    CircleAvatar(
                      radius: 10,
                      backgroundImage: AssetImage('assets/kidsTab.avif'),
                    ),
                    Text('Kids')
                  ],
                ),),
                Tab(child: Row(
                  children: [
                    CircleAvatar(
                      radius: 10,
                      backgroundImage: AssetImage('assets/saleTab.avif'),
                    ),
                    Text('Sale')
                  ],
                ),),
                Tab(child: Row(
                  children: [
                    CircleAvatar(
                      radius: 10,
                      backgroundImage: AssetImage('assets/h_aTab.avif'),
                    ),
                    Text('Home & Kitchen')
                  ],
                ),),
              ],)
            ],
          ),
        ),
      ),
      body: TabBarView(children: [
        TabAll(),
        Men(),
        Women(),
        Kids(),
        Sale(),
        HomeKitchen()
      ]
      ),
      ),
    );
  }
}