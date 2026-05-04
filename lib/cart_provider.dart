import 'package:flutter/material.dart';

class cartProvider extends ChangeNotifier{
  final List<Map<String,dynamic>>cart=[];
  final List<int> price=[];
   int totalPrice=0;
  void addProduct(Map<String,dynamic> product){
       cart.add(product);
       notifyListeners();// to automaclly sees the change
  }

  void deleteProduct(Map<String,dynamic> product){
     cart.remove(product);
      notifyListeners();
       calculateCartPrice();
  }

  void addPrice(int total)
  {
        price.add(total);
         notifyListeners();
           calculateCartPrice();
  }
 void removePrice(int total)
  {
        price.remove(total);
         notifyListeners();
         calculateCartPrice();
         
  }

int  calculateCartPrice(){
    totalPrice = 0;
  for(int i=0;i<price.length;i++){
      totalPrice+=price[i];
     notifyListeners();
  }
  return totalPrice;
}


}