import 'package:flutter/material.dart';

class TabAll extends StatelessWidget {
  const TabAll({super.key});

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
    final List<String> pageImage = [
      'assets/slider1.avif',
      'assets/slider2.avif',
      'assets/slider3.avif',
      'assets/slider4.avif',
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
              itemCount: pageImage.length,     
              itemBuilder: (context ,index)=>Container(
                decoration: BoxDecoration(
                  image: DecorationImage(image: AssetImage(pageImage[index]),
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
          SizedBox(
            height: 100,
            child: Image.asset('assets/gifBnr1.webp')
          ),
          GridView.builder(
            itemCount: 9,
            shrinkWrap: true,

            physics: NeverScrollableScrollPhysics(),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 3,
            mainAxisExtent: 169),
            itemBuilder: (context,index)=>Container(
              
              decoration: BoxDecoration(
                image: DecorationImage(image: AssetImage('assets/mg1.avif'),
                )
              ),
            )),
            SizedBox(
            height: 50,
            child: Image.asset('assets/gifBnr2.webp')
          ),
        ],
      ),
    );
  }
}