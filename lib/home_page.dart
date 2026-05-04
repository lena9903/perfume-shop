import 'package:flutter/material.dart';
import 'package:shop_app_flutter/cart_page.dart';
import 'main_page.dart';


class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
 int currentpage=0;
 List<Widget> pages=[main_page(),cart_page()];
  @override
  Widget build(BuildContext context) {

    return Scaffold(
      body: IndexedStack(
        index: currentpage,
        children: pages,
      ),
      bottomNavigationBar: BottomNavigationBar(selectedItemColor:Colors.amber,selectedFontSize: 0,unselectedFontSize: 0,currentIndex: currentpage,onTap: (value) {
        setState(() {
          currentpage=value;
        });
      },items: const [
        BottomNavigationBarItem(icon: Icon(Icons.home,size: 32,), label: '',),
        BottomNavigationBarItem(icon: Icon(Icons.shopping_cart,size: 32,), label: '')
      ]),
    );
  }
}
