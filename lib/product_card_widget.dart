import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shopping_app/stuff_provider.dart';
import 'global_variables.dart';
import 'package:shopping_app/product_details.dart';
class ProductCard extends StatefulWidget{
  final String title;
  final String url;
  final String price;
  final int index;
  final bool isInCart ;
  final int size;
  const ProductCard({super.key,
    required this.title,
    required this.url,
    required this.price,
    required this.index,
    this.isInCart = false,
    this.size=0
  });

  @override
  State<ProductCard> createState() => _ProductCardState();
}

class _ProductCardState extends State<ProductCard> {
  @override
  Widget build(BuildContext context) {

      final  favos = Provider.of<StuffProvider>(context).favs;
    return Padding(padding: EdgeInsets.all(12),
        child: GestureDetector(
          onTap: ()  async {
            await Navigator.push(context, MaterialPageRoute(builder: (context)=>ProductDetails(widget.index)));
            setState(() {

            });
          },
          child: Container(padding: EdgeInsets.all(12),
          decoration: BoxDecoration(
              color: Colors.black,
            borderRadius: BorderRadius.circular(30),
            image: DecorationImage(image: Image.asset(widget.url).image,
            fit: BoxFit.cover,
            alignment: Alignment.centerRight)
          ),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Stack(children: [
                Align(
                  alignment: Alignment.topRight,
                  child: IconButton(onPressed: (){
                      if(favos.contains(widget.index)){
                        Provider.of<StuffProvider>(context, listen: false).
                        removeProductFromFav(widget.index);
                      }
                      else{
                        Provider.of<StuffProvider>(context, listen: false).
                        addProductToFav(widget.index);
                      }
                  },
                      icon: Icon(color : Colors.white,
                        favos.contains(widget.index)?Icons.favorite:Icons.favorite_border,
                      shadows: [BoxShadow(color: Colors.black,blurRadius: 10,spreadRadius: 1)],)
                  ),
                )
                ,Text(
                widget.title,
                style: Theme.of(context).textTheme.titleMedium,
              ),
              ]),
              Stack(
                children :[ Text(widget.isInCart?"\$${widget.price}\nSize : ${widget.size}":
                  "\$${widget.price}",
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(fontWeight: FontWeight.bold),
                ),
                  Align(
                    alignment: Alignment.topRight,
                    child: IconButton(onPressed: () {
                      if (widget.isInCart) {
                      showDialog(context: context, builder: (context){
                        return AlertDialog(title: Text("Delete From Cart",style: Theme.of(context).textTheme.bodyMedium,),
                        content: Text("Are you sure you want to delete this item from cart ?",
                        style: TextStyle(fontSize: 16),),
                        actions: [
                          TextButton(onPressed: (){Navigator.of(context).pop();},
                              child: Text("No",style: TextStyle(color: Colors.blue),)),
                          TextButton(onPressed: (){

                              Map<String,dynamic> product = {
                                "id" : Products[widget.index]["id"],
                                "company" : Products[widget.index]["company"],
                                "name" : Products[widget.index]["name"],
                                "price" : Products[widget.index]["price"],
                                "image" : Products[widget.index]["image"],
                                "size" : widget.size
                              };
                              Provider.of<StuffProvider>(context, listen: false).
                              removeProduct(product);
                               Navigator.of(context).pop();
                            },child: Text("Yes",style: TextStyle(color: Colors.red),),)
                        ],);
                      });}
                        else {
                        Navigator.push(context, MaterialPageRoute(
                            builder: (context) =>
                                ProductDetails(widget.index)));
                      }
                    },
                        icon: Icon(color : Colors.white,
                            widget.isInCart?Icons.remove_shopping_cart:Icons.add_shopping_cart_outlined,
                          shadows: [BoxShadow(color: Colors.black,blurRadius: 10,spreadRadius: 1)],)
                    ),
                  )
                ]
              ),
              // SizedBox(height: 10,),
              // ClipRRect(
              //   borderRadius: BorderRadius.circular(30),
              //   child:  Image.asset(url),
              // )
            ],
          )
          ),
        )
    );
  }
}
