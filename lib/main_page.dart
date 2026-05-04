import 'package:flutter/material.dart';
import 'global_variables.dart';
import 'product_cards.dart';
import 'product_details_page.dart';

class main_page extends StatefulWidget {
  const main_page({super.key});

  @override
  State<main_page> createState() => _main_pageState();
}

class _main_pageState extends State<main_page> {
  String statetapped = '';
  final List<String> filter = ['All', 'Unicornia', 'Enchanteur', 'MysticAuras'];

  @override
  void initState() {
    super.initState();
    statetapped = filter[0];
  }

  @override
  Widget build(BuildContext context) {
    const border = OutlineInputBorder(
      borderSide: BorderSide(color: Color.fromRGBO(225, 225, 255, 1)),
      borderRadius: BorderRadius.horizontal(left: Radius.circular(30)),
    );

    // Filter the products based on the selected company name
    List<Map<String, Object>> filteredProducts = statetapped == 'All'
        ? products
        : products.where((product) => product['comapany'] == statetapped).toList();

    return SafeArea(
      child: Column(
        children: [
          Row(
            children: [
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Text('Perfume\ncollection',
                    style: Theme.of(context).textTheme.titleLarge),
              ),
              const Expanded(
                child: TextField(
                  decoration: InputDecoration(
                    hintText: 'search',
                    prefixIcon: Icon(Icons.search),
                    border: border,
                    enabledBorder: border,
                    focusedBorder: border,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(
            height: 120,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: filter.length,
              itemBuilder: (context, index) {
                String filters = filter[index];
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                  child: GestureDetector(
                    onTap: () {
                      setState(() {
                        statetapped = filters;
                      });
                    },
                    child: Chip(
                      backgroundColor: statetapped == filters
                          ? Color.fromRGBO(254, 206, 1, 1)
                          : Color.fromRGBO(225, 234, 248, 1),
                      side: const BorderSide(
                          color: Color.fromRGBO(225, 234, 248, 1)),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30)),
                      label: Text(
                        filters,
                        style: TextStyle(fontSize: 16),
                      ),
                      padding: EdgeInsets.symmetric(
                          horizontal: 20, vertical: 15),
                    ),
                  ),
                );
              },
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: filteredProducts.length,
              itemBuilder: (context, index) {
                final t = filteredProducts[index];
                final String title = t['title'].toString();
                final String price = t['price'].toString();
                final String imageurl = t['imageurl'].toString();
                return GestureDetector(
                  onTap: () {
                    Navigator.of(context).push(MaterialPageRoute(builder: (context) {
                      return productPage(products: t);
                    }));
                  },
                  child: product_card(
                    title: title,
                    data: price,
                    image: imageurl,
                    color: index.isEven
                        ? Color.fromRGBO(216, 240, 253, 1)
                        : Color.fromRGBO(225, 234, 248, 1),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
