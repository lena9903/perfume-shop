import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shop_app_flutter/cart_provider.dart';
import 'package:shop_app_flutter/payment_page.dart';



class cart_page extends StatefulWidget {
  const cart_page({super.key});

  @override
  State<cart_page> createState() => _cart_pageState();
}

class _cart_pageState extends State<cart_page> {
  @override
  Widget build(BuildContext context) {
   
    final cart=Provider.of<cartProvider>(context).cart;
    final hello=Provider.of<cartProvider>(context).price;
       int price=Provider.of<cartProvider>(context).calculateCartPrice();
    return  Scaffold(
      appBar: AppBar(title: Text('Cart'),),
      body:
      Column(
        children: [
          SizedBox(
            height:500,
            child: ListView.builder(itemCount: cart.length,itemBuilder: (context,index){
               final cartitem=cart[index];
               final hh=hello[index];
            
               
               return ListTile(
                leading:CircleAvatar(backgroundImage:AssetImage(cartitem['imageurl'].toString()) ,radius:25 ) ,
                trailing: IconButton(onPressed: (){
                  showDialog(context: context, builder: (context){
                    return AlertDialog(title:Text('Delete Product',style: Theme.of(context).textTheme.titleMedium,),content: Text("are you sure you want to remove the product from your cart?"),
                    actions:[TextButton(onPressed: (){
                 Provider.of<cartProvider>(context,listen: false).removePrice(hh);
                      Provider.of<cartProvider>(context,listen: false).deleteProduct(cartitem);
                      Navigator.of(context).pop();
                
                    }, child:const  Text('yes', style: TextStyle(color: Colors.red)),),TextButton(onPressed: (){   Navigator.of(context).pop();}, child:  Text('no',   style: TextStyle(color: Colors.blue)))]);
                  });
                }, icon: const Icon(Icons.delete,color: Colors.red,)),
                  title: Text(cartitem['title'].toString(),style:Theme.of(context).textTheme.bodySmall,),
                
                  
                  subtitle: Text('amount: ${cartitem['amount']}'),
               );
          
            }),
          ),
          const SizedBox(
            height: 120,
          ),
          SizedBox(
           width: double.infinity,
            child: Container(
              decoration:BoxDecoration(borderRadius: BorderRadius.circular(20),     color: Color.fromRGBO(225, 234, 248, 1),),
         
              child: 
              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Text('Total=${price} SAR',style: Theme.of(context).textTheme.titleLarge,),
                  ),
                  ElevatedButton.icon(style:ElevatedButton.styleFrom(minimumSize:Size(200, 50),backgroundColor:Color.fromARGB(255, 255, 255, 255)),onPressed: (){
                   if(price!=0)(   Navigator.of(context).push(MaterialPageRoute(builder: (context){
                     return payment_page();
                    })));
                    else{
                     showDialog(context: context, builder: (context){
                      return  AlertDialog(title: Text("error",style: Theme.of(context).textTheme.titleMedium,),content: Text("your cart is empty please select items"),actions: [TextButton(onPressed: (){Navigator.of(context).pop();}, child: Text('ok'))],);;
                     });
                    }
                 
                  }, icon: Icon(Icons.payment), label: Text('PAY'))
                ],
              )
               
               
            ),
          )
        ],
      )
      
    );
  }
}