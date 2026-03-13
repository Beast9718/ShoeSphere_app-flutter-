import 'package:flutter/material.dart';
class ProductCard extends StatelessWidget {
  final String title;
  final String image;
  final double price;
  const ProductCard({super.key,
  required this.title,
    required  this.image,
    required this.price,
  }
      );

  @override
  Widget build(BuildContext context) {
    return Container(


      decoration: BoxDecoration(
        border: Border.all(
          color: Colors.grey, // Default border color
          width: 2.0,
        ),
        borderRadius: BorderRadius.circular(12.0),
        color: Colors.white38,
      ),

      padding: EdgeInsets.all(16.0),
margin: EdgeInsets.all (20),


      child:Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title,style: TextStyle(
            fontSize: 19,
            fontWeight: FontWeight.bold,
          ),),
          Text('$price',
          style: TextStyle(
            fontSize: 17,
          ),),
          Center(child: Image.asset(image,
          fit: BoxFit.cover,
          height: 300,
          width: double.infinity,),),

        ],


      ),
    );
  }
}
