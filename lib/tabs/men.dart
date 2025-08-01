import 'package:flutter/material.dart';

class Men extends StatelessWidget {
  const Men({super.key});

  @override
  Widget build(BuildContext context) {
    final List<String> imagePath = [
      'assets/a1.png',
      'assets/a2.png',
      'assets/a3.png',
      'assets/a4.png',
      'assets/a5.png',
      'assets/a6.png',
      'assets/a7.png',
    ];
    return SingleChildScrollView(
      child: Column(
        children: [
          SizedBox(
            height: 80,
            child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: imagePath.length,
                      itemBuilder: (context , index) => Container(
                        width: 65,
                        decoration: BoxDecoration(
                          image: DecorationImage(image: AssetImage(imagePath[index]),
                          )
                        ),
                        margin: EdgeInsets.all(4),
                      )
                    ),
          ),
          SizedBox(
            height: 300,
            child: PageView.builder(
              itemCount: 5,
              itemBuilder: (context ,index)=>Container(
                decoration: BoxDecoration(
                  image: DecorationImage(image: AssetImage('assets/slider1.avif'),
                  fit: BoxFit.cover)
                ),
              )),
          ),
          SizedBox(
            height: 40,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: 4,
              itemBuilder: (context , index)=>Container(
                width: 350,
                decoration: BoxDecoration(
                  image: DecorationImage(image: AssetImage('assets/offList.avif'),
                  fit: BoxFit.fitWidth)
                ),
              )),
          ),
        ],
      ),
    );
  }
}