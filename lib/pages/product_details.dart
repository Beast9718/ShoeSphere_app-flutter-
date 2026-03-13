

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shoesphere_app/pages/cart_provider.dart';
import 'package:shoesphere_app/pages/collection.dart';


class ProductDetails extends StatefulWidget {
  
  final Map<String, Object> product;


  const ProductDetails({super.key, required this.product});


  @override
  State<ProductDetails> createState() => _ProductDetailsState();

}

class _ProductDetailsState extends State<ProductDetails> {
 int? selected_size=0;
  
  void onTap(){
    if(selected_size!=0){  Provider.of<CartProvider>(context,listen: false).addProduct({
    'id':widget.product['id']as String,
    'title':widget.product['title']as String,
    'price':widget.product['price']as double,
    'size':selected_size as int ,
    'image':widget.product['image']as String,
    },
  
); ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(content: Text('item adeed sucksexfully'))
    
  );
}
else{
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(content: Text('select a size before proceedick'))
    
  );
}
   
  }
  @override
  // void initState() {
  //   // TODO: implement initState
  //   super.initState();
  //   selected_size=(products[0]['sizes'] as List<int>)[];
  // }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Details'), centerTitle: true),
      body: Column(
        // crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Center(
            child: Text(
              widget.product['title'] as String,
              style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
            ),
          ),
          const Spacer(flex: 1),
          Image.asset(
            widget.product['image'] as String,
            fit: BoxFit.fill,
            width: double.infinity,
            height: 350,
          ),
          const Spacer(flex: 2),
          Container(
            height: 200,
            decoration: BoxDecoration(
              color: Colors.black12,
              borderRadius: BorderRadius.circular(40),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 8.0),
                  child: Text(
                    '\$${widget.product['price']}',
                    style: TextStyle(fontSize: 20),
                  ),
                ),

                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 8.0),
                  child: SizedBox(
                    height: 50, // Set a fixed height for horizontal ListView
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: (products[0]['sizes'] as List<int>).length,
                      itemBuilder: (context, index) {
                        final size = (products[0]['sizes'] as List<int>)[index];
                        return Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 5.0),
                          child: GestureDetector(
                            onTap: (){
                             setState(() {
                               selected_size=size;
                             });

                            },
                            child: Chip(
                              label: Text(size.toString(),style: TextStyle(
                                color:selected_size==size?Colors.black:Colors.black38,
                              ),),
                              padding: EdgeInsets.symmetric(
                                horizontal: 20,
                                vertical: 7,
                              ),
                              backgroundColor:  selected_size==size?Colors.yellow:Colors.white54,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10),
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ),

                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 8.0),
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      elevation: 10,
                      backgroundColor: Colors.yellow,

                    ),
                    onPressed: () {
                     onTap();
                    },
                    child: SizedBox(width: 150,
                      child: Row(
                        children: [Icon(Icons.shopping_cart),
                          Text('  Add to cart',style: TextStyle(
                            fontSize: 18
                          ),),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
