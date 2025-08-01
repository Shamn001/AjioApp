import 'package:flutter/material.dart';
import 'package:iconly/iconly.dart';
class Account extends StatelessWidget {
  const Account({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('My Account',
        style: TextStyle(fontWeight: FontWeight.bold),),
      ),
      body: SingleChildScrollView(
        child: Container(
          color: const Color.fromARGB(57, 144, 176, 206),
          child: Column(
            children: [
              SizedBox(height: 45,),
              Row(mainAxisAlignment: MainAxisAlignment.spaceAround,
              crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  CircleAvatar(
                    radius: 45,
                    backgroundColor: Colors.black,
                    child: Icon(IconlyLight.profile ,color: Colors.white,size: 40,),
                  ),
                  Container(
                    height: 50,
                    width: 240,
                    decoration: BoxDecoration(
                      color: Colors.black,
                      borderRadius: BorderRadius.circular(10)
                    ),
                    child: Center(
                      child: Text('Sign in / join',
                      style: TextStyle(
                        color: Colors.white
                      ),),
                    ),
                  ),
                  
                ],
              ),
              SizedBox(height: 45,),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 10),
                color: Colors.white,
                height: 50,
                child: Row(
                  children: [
                    Text('Customer Care',),
                    Spacer(),
                    Icon(Icons.arrow_forward_ios_rounded,size: 15,)
                  ],
                ),
              ),
              SizedBox(height: 1,),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 10),
                color: Colors.white,
                height: 65,
                child: Row( 
                  children: [
                    Column( crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text('Invite Friends & Earn',),
                        Text('You get ₹100 SuperCash for every friend',
                        style: TextStyle(
                          fontSize: 10
                        ),)
                      ],
                    ),
                    Spacer(),
                    Icon(Icons.arrow_forward_ios_rounded,size: 15,)
                  ],
                ),
              ),
              SizedBox(height: 10),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 10),
                color: Colors.white,
                height: 50,
                child: Row(
                  children: [
                    Text('Notification',),
                    Spacer(),
                    Icon(Icons.arrow_forward_ios_rounded,size: 15,)
                  ],
                ),
              ),
              SizedBox(height: 20),
              ListView.builder(
                scrollDirection: Axis.vertical,
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                itemCount: 7,
                itemBuilder: (context , index) => Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    border: Border(
                      bottom: BorderSide(
                        color: Color.fromARGB(57, 144, 176, 206)
                      ))
                  ),
                  padding: EdgeInsets.symmetric(horizontal: 10),
                  
                  height: 50,
                  child: Row(
                    children: [
                    Text('Notification',),
                    Spacer(),
                    Icon(Icons.arrow_forward_ios_rounded,size: 15,),
                  ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}