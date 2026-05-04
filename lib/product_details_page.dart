// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shop_app_flutter/cart_provider.dart';

class productPage extends StatefulWidget {
  final Map<String,Object> products;  

   productPage({
    
    Key? key,
    required this.products,
  }) : super(key: key);

  @override
  State<productPage> createState() => _productPageState();
}

class _productPageState extends State<productPage> {
 
    int amount=0;
 int  p=0;
 int totalamount=0;
  @override
  Widget build(BuildContext context) {
    return  Scaffold(
     appBar: AppBar(title: Text('Details'),) ,
     body: Column(
     
      children: [
        Center(child: Text(widget.products['title'] as String,style:  Theme.of(context).textTheme.titleLarge,)),
        const Spacer(),
        Padding(
          padding: const EdgeInsets.all(16.0),
          child: Image.asset(widget.products['imageurl'] as String,height: 500,),
        ),
        const Spacer(flex: 2,),
        Container(
          height: 210, 
           decoration: BoxDecoration(  color: Color.fromRGBO(225, 234, 248, 1) ,borderRadius: BorderRadius.circular(40)),
          child: Column(
            crossAxisAlignment:CrossAxisAlignment.center,
            children: [
              // SizedBox(height: 10,),
              Padding(
                padding: const EdgeInsets.all(14.0),
                child: Text(" ${widget.products['price']} SAR",style: Theme.of(context).textTheme.titleLarge,),
              ),
              SizedBox(
                height: 50,
                child: ListView.builder(
                  scrollDirection:Axis.horizontal,
                     itemCount:(widget.products['amount'] as List<int>).length,
                  itemBuilder: (context,index){
                  final numberofpieace=(widget.products['amount'] as List<int>)[index];
                  final price=(widget.products['price'] as int);
                  return Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: GestureDetector(
                       onTap: () {
                         setState(() {
                           amount=numberofpieace;
                           p=price;  
                           totalamount = 0;
                           totalamount=amount*p;
                         });
                       },
                      child: Chip(backgroundColor:amount==numberofpieace? Colors.amber: null,label: Text(numberofpieace.toString()))),
                  );
                             
                },
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(20.0),
                child: ElevatedButton.icon(onPressed:(){

                  if(amount!=0){
 ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('added to cart')));
                  
                  Provider.of<cartProvider>(context,listen: false).addProduct({'id':widget.products['id'],
  'title':widget.products['title'],
  'price':widget.products['price'],
  'imageurl':widget.products['imageurl'],
  'comapany':widget.products['company'],
  'amount':amount,}
  
  );
             Provider.of<cartProvider>(context,listen: false).addPrice(totalamount);

                  }else{
                    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('please select amount')));
                  } 
       

                },style: ElevatedButton.styleFrom(  backgroundColor:  Color.fromRGBO(254, 206, 1, 1),
                    minimumSize: Size(double.infinity, 50)), icon: Icon(Icons.add_shopping_cart), label: Text('Add To Cart',style: TextStyle(color: Colors.black),),),
              ),
            ],
          
          ),
        
        )
      ],
     ),
    );
  }
}
