import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
// import 'package:shop_app_flutter/test.dart';
import 'cart_provider.dart';
import 'home_page.dart';
void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context)=> cartProvider(),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
            fontFamily: 'PlaypensSans',
            colorScheme:
                ColorScheme.fromSeed(seedColor:const  Color.fromRGBO(254, 206, 1, 1)),
                appBarTheme: const AppBarTheme(centerTitle: true,
                titleTextStyle: TextStyle(fontSize: 20,color: Colors.black)),
            inputDecorationTheme: const InputDecorationTheme(
                hintStyle: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
               
                prefixIconColor: Color(0xFF777777)),
            textTheme: const TextTheme(
              titleLarge: TextStyle(fontSize: 32,fontFamily: 'Comfortaa',
                    fontWeight: FontWeight.bold),
                titleMedium:
                    TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
                    bodySmall: TextStyle(fontWeight: FontWeight.bold,fontSize: 16),
                    ),
                    useMaterial3: true,
                    ),
                    
        title: 'perfume shop',
        home:HomePage(),
      ),
    );
  }
}
