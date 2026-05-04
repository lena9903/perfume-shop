import 'package:flutter/material.dart';

class product_card extends StatelessWidget {
  final String title;
  final String data;
   final String image;

   final Color color;

   

  const product_card({super.key, required this.title, required this.data, required this.image, required this.color, });

  @override
  Widget build(BuildContext context) {
    return  Container(
      margin: const EdgeInsets.all(20 ),
     decoration: BoxDecoration(borderRadius: BorderRadius.circular(20),
     color:color,),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
           crossAxisAlignment : CrossAxisAlignment.start,
          children: [
            Text(title,style: Theme.of(context).textTheme.titleMedium,),
            SizedBox(height: 5,),
            Text('$data SAR',style:  Theme.of(context).textTheme.bodySmall,),
            SizedBox(height: 5,),
            Center(child: Image(image: AssetImage(image),height: 350, )),
          ],
        ),
      ),
    );// used container rather than card because i dont want elevation
  }
}