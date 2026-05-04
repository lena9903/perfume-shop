import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shop_app_flutter/cart_provider.dart';

class payment_page extends StatefulWidget {
  const payment_page({super.key});

  @override
  State<payment_page> createState() => _payment_pageState();
}

class _payment_pageState extends State<payment_page> {
     final List<String> paymentMethods=['paypal',"cash","visa"];
   String filter4p='';
    void initState() {
    super.initState();
    filter4p = paymentMethods[0];
  }
  @override
  Widget build(BuildContext context) {
 
   
     
    
    final cart=Provider.of<cartProvider>(context).cart;
    // final hello=Provider.of<cartProvider>(context).price;
    return  Scaffold(
      appBar: AppBar(
        title: Text('payment'),
      ),
      body: 
      Column(
        children: [
       Card(
        elevation: 0,
        child: 
  Column(
    children: [
      Padding(
        padding: const EdgeInsets.all(16.0),
        child: Text('your items',style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold),),
      ),

       SizedBox(
        height: 500,
         child: ListView.builder(itemCount: cart.length,itemBuilder: (context,index){
          final cartitem=cart[index];
         return ListTile(leading: CircleAvatar(backgroundImage: AssetImage(cartitem['imageurl'] as String),radius: 30,),title:Text(cartitem['title'].toString()),subtitle: Text('amount: ${cartitem['amount'].toString()}'),);
         }),
       ),
       
    ],
  ),
       ),
     Spacer(),
       Padding(
         padding: const EdgeInsets.all(5.0),
         child: Container(
          decoration: BoxDecoration(color:  Color.fromRGBO(216, 240, 253, 1),borderRadius: BorderRadius.all(Radius.circular(30))),
          child: 
         Padding(
           padding: const EdgeInsets.all(30.0),
           child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Text(' select payment method:',style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold),),
              ),
               SizedBox(
                 height: 60,
                 child: ListView.builder(scrollDirection:Axis.horizontal,itemCount: paymentMethods.length,itemBuilder: (context,index){
                      String p=paymentMethods[index];
                   return GestureDetector(
                    onTap: (){
                      setState(() {
                            filter4p=p;
                      });
                    },
                     child: Padding(
                       padding: const EdgeInsets.all(8),
                       child: Chip(  backgroundColor: filter4p==p
                                  ?  Colors.amber
                                  : null  ,label:Text(p,style:TextStyle(fontSize: 18) ,),shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(30)),    ),
                     ),
                   );
                 }),
               ),
             
         
            ],
           ),
         )
         
         
         ),
       ),
     

        ],
      ),
    );
  }
}