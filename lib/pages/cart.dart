import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shoesphere_app/pages/cart_provider.dart';

class Cart extends StatelessWidget {
  const Cart({super.key});

  @override
  Widget build(BuildContext context) {
    final cart=Provider.of<CartProvider>(context).cart;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Cart'),
        centerTitle: true,
      
      ),
      body: ListView.builder(
        itemCount: cart.length,
      itemBuilder: (context,index){
        final cartItem=cart[index];
        return ListTile(
          leading: CircleAvatar(child: Image.asset(cartItem['image']as String,
          fit: BoxFit.contain,

          ),
          
          ),
          title: Text(cartItem['title']as String),
          subtitle: Text('Size:${cartItem['size']}' ),
          trailing: IconButton(onPressed: () {
            showDialog(context: context, builder: (context) {
              return AlertDialog(
                title: Text('delete product',style: TextStyle(
                  fontSize: 18,
                ),),
                content: Text('are you syre you want to remove the prodeuct'),
                actions: [
                 
                   TextButton(onPressed: (){
                     Navigator.of(context).pop();
                   }, child: Text('no',style: TextStyle(color: Colors.blue),)),
                    TextButton(onPressed: (){
                     Provider.of<CartProvider>(context,listen: false).removeProduct(cartItem);
                      Navigator.of(context).pop();
                    }, child: Text('yes',style: TextStyle(color: Colors.red),)),
                ],

              );
            },
            );
           
          }
            ,icon: Icon(Icons.delete_forever),
            color: Colors.red,),


        );
       
      
      },),

    );
  }
}
