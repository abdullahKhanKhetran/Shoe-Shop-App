import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shopping_app/stuff_provider.dart';
import 'product_card_widget.dart';
class Cart extends StatefulWidget{
  const Cart({super.key});
  @override
  State<StatefulWidget> createState() {
    return CartState();
  }
}
class CartState extends State<Cart>{
  @override
  Widget build(BuildContext context)
  { final cart = Provider.of<StuffProvider>(context).cart;
    // print(cart.length);
    return Scaffold(

      appBar: AppBar(title: Text("Cart"),),
        body : SafeArea(
          child: (cart.isEmpty)?Center(child: Text("Cart is Empty"),):
          Column(
            children: [
              Expanded(
                child: ListView.builder(itemCount: cart.length,
                    itemBuilder: (context,index){
                  // print(cart[index]["name"]);
                  // print(cart[index]["price"]);
                  // print(cart[index]["image"]);
                  // print(cart[index]["size"]);
                  // print(cart[index]["id"]);
                  // print(cart[index]["company"]);
                  // print(cart[index]["size"]);

                      return ProductCard(
                          title: cart[index]["name"] as String,
                          url: cart[index]["image"] as String,
                          price: cart[index]["price"].toString(),
                          index: cart[index]["id"],
                          isInCart: true,
                          size: cart[index]["size"],);
                    }
                ),
              ),
            ],
          ),
        )
    );
  }

}