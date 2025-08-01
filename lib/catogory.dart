import 'package:flutter/material.dart';
import 'package:iconly/iconly.dart';

class Catogory extends StatelessWidget {
  const Catogory({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: SizedBox(
          height: 40,
          child: Text('Search By Category',
          style: TextStyle(fontWeight: FontWeight.w300),),
        ),
            actions: [
              Spacer(),
              Icon(Icons.favorite_outline_outlined,
              size: 30,),
              SizedBox(width: 10,),
              Icon(IconlyLight.bag,
              size: 30,),
              SizedBox(width: 10,)
            ],
      ),
      body: GridView.builder(
            itemCount: 8,
            shrinkWrap: true,

            physics: NeverScrollableScrollPhysics(),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2,
            mainAxisExtent: 169),
            itemBuilder: (context,index)=>Container(
              
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                image: DecorationImage(image: AssetImage('assets/mg1.avif'),
                
                )
              ),
              child: Column(
                children: [
                  Text('New'),
                  Text('Season')
                ],
              ),
            )),
    );
  }
}