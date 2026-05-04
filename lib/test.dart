import 'package:flutter/material.dart';

class Test extends StatelessWidget {
  const Test({super.key});

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      appBar: AppBar(title: Text('test'),),
      body: ListView(
        
        shrinkWrap: true,
        children: [
          Text('hello this is the list'),
          Container(width: 20,height: 50,color: Colors.amber,),
          Text('hello this is the list'),
          ListView.separated(
            separatorBuilder: (context, index) {
              return Divider();
            },
           shrinkWrap: true,
          itemCount: 5,
          physics: NeverScrollableScrollPhysics(),
          itemBuilder: (context, index) {
            return Column(
            crossAxisAlignment:CrossAxisAlignment.start,
            children: [
            Container(
              color: Colors.red,
              width: 100,
              height: 100,
              child: Text('hello',textAlign:TextAlign.center,),
            ),
            Container(
              color: Colors.purple,
              width: 150,
              height: 150,
            ),
            Container(
              color: Colors.amber,
              child: 
              Column(
                children: [
                  Text('hey'),
                  IconButton(onPressed: (){}, icon: Icon(Icons.abc)),
                ],
              ),
            )
        
          ],);
          },
          
        ),],
      )
    );
  }
}