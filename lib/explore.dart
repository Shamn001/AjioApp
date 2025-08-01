import 'package:flutter/material.dart';
import 'package:iconly/iconly.dart';

class Explore extends StatelessWidget {
  const Explore({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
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
                    padding: const EdgeInsets.all(8.0),
                    child: Image.asset('assets/slogo.png',
                    height: 14,
                    width: 14),
                  ),
                  hintText: 'Searcch by product ,brand...',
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
      ),
      body: SizedBox(
            height: 100,
            child: Image.asset('assets/gifBnr1.webp')
          ),
    );
  }
}