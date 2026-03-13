import 'package:flutter/material.dart';
import 'package:shoesphere_app/pages/product_details.dart';
import 'package:shoesphere_app/pages/products_card.dart';
import 'collection.dart';
class ProductList extends StatefulWidget {
  const ProductList({super.key});

  @override
  State<ProductList> createState() => _ProductListState();
}

class _ProductListState extends State<ProductList> {
  final List<String> filters = ['all', 'adidas', 'puma', 'nike'];
  String selectedFilter='' ;
  @override
  void initState() {
    super.initState();
    selectedFilter = filters[0];
  }
  @override
  Widget build(BuildContext context) {
    return Column(
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 30),
            child: SafeArea(
              child: Row(
                children: [
                  Text(
                    'SHOE\n SPHERE',
                    style: TextStyle(fontSize: 35, fontWeight: FontWeight.bold),
                  ),
                  Expanded(
                    child: TextField(
                      decoration: InputDecoration(
                        hintText: 'search',
                        hintStyle: TextStyle(fontSize: 18),
                        prefixIcon: Icon(Icons.search),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.horizontal(
                            left: Radius.circular(200),
                          ),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.horizontal(
                            left: Radius.circular(200),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          SizedBox(height: 5),
          SizedBox(
            height: 110,
            child: ListView.builder(
              padding: EdgeInsets.only(top: 10),
              scrollDirection: Axis.horizontal,
              itemCount: filters.length,
              itemBuilder: (context, index) {
                final filter = filters[index];

                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  child: GestureDetector(
                    onTap: () {
                      setState(() {
                        selectedFilter=filter;
                      });
                    },
                    child: Chip(
                      label: Text(
                        filter,
                        style: TextStyle(
                          fontSize: 15,
                          color: selectedFilter == filter
                              ? Colors.black54
                              : Colors.grey,
                        ),
                      ),
                      backgroundColor: selectedFilter == filter
                          ? Colors.yellow
                          : Color.fromRGBO(225, 225, 225, 1),
                      padding: EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 13,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(200),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),

          Expanded(
            child: ListView.builder(
              scrollDirection: Axis.vertical,
              itemCount: products.length,
              itemBuilder: (context, index) {
                final product = products[index];
                return GestureDetector(
                  onTap: () {
                    Navigator.of(
                      context,
                    ).push(MaterialPageRoute(builder: (context) {
                      return ProductDetails(product: product);
                    },
                    ),
                    );
                  },
                  child: ProductCard(
                    title: product['title'] as String,
                    price: product['price'] as double,
                    image: product['image'] as String,
                  ),
                );
              },
            ),
          ),
        ],
      );
  }
}
