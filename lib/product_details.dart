import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shopping_app/stuff_provider.dart';
import 'global_variables.dart';
class ProductDetails extends StatefulWidget {
  final int index;
  const ProductDetails(this.index,{super.key});
  @override
  State<ProductDetails> createState() => _ProductDetailsState();
}
class _ProductDetailsState extends State<ProductDetails>{
  int selectedSize = 0 ;

  void addToCart() {
    if (selectedSize == 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Please Select Size"),),);
      return;
    } else {
      Map<String, dynamic> product = {
        "id": widget.index,
        "company": Products[widget.index]["company"],
        "name": Products[widget.index]["name"],
        "price": Products[widget.index]["price"],
        "image": Products[widget.index]["image"],
        "size": selectedSize
      };
      Provider.of<StuffProvider>(context,listen: false).addProduct(product);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("shoe of size $selectedSize added to cart"),),);
    }
  }
  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: Text(
          "Product Details",
          style: TextStyle(fontFamily: "Nexa")
        ),
      ),
      body:  OrientationBuilder(
          builder: (context, orientation) {
            if (orientation == Orientation.portrait) {
              return _buildPortraitUI();
            } else {
              return _buildLandscapeUI();
            }
          },
        ),
      );
    }

    Widget _buildPortraitUI() {
      return Column(
        children: [
          Expanded(child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "\$${Products[widget.index]["price"].toString()}",
                    style: TextStyle(
                        fontFamily: "LemonMilk",fontSize: 20,
                      color: Colors.black.withValues(alpha: 0.5)
                    ),
                  ),
                  Text(
                      Products[widget.index]["name"].toString(),
                    style: TextStyle(
                        fontFamily: "LemonMilk",fontSize: 16
                    ),
                  ),
                ],
              )
          )
          ),
          Container(
            height: 300,
            width: double.infinity,
            margin: EdgeInsets.all(10),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(30),
              image: DecorationImage(fit: BoxFit.cover,
                  image: Image.asset(Products[widget.index]["image"].toString()).image),
            ),
          ),
          SizedBox(
              child:
              Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.all(6.0),
                    child: Text("Sizes"
                      ,style: TextStyle(fontFamily: "LemonMilk",fontSize: 16),
                    ),
                  ),
                  SizedBox(
                    width: double.infinity,height: 100,
                    child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        itemCount: (Products[widget.index]["Sizes"]as List<int>).length,
                        itemBuilder: (context,index){
                          return Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: GestureDetector(
                                onTap: (){setState(() {
                                  if(selectedSize!=(Products[widget.index]["Sizes"]! as List<int>)[index]){
                                    // chipColors[selectedFilterIndex]=Color.fromRGBO;
                                    selectedSize=(Products[widget.index]["Sizes"]! as List<int>)[index];
                                  }else {
                                    selectedSize = 0;
                                  }
                                });},
                                child: Chip(
                                    backgroundColor: (selectedSize==(Products[widget.index]["Sizes"]! as List<int>)[index])? Color.fromRGBO(
                                        255, 181, 22, 1.0):Color.fromRGBO(230, 255, 255, 1.0),
                                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                                    label:
                                    Text((Products[widget.index]["Sizes"]! as List<int>)[index].toString())
                                )
                            ),
                          );
                        }
                    ),
                  ),
                ],
              )
          ),Expanded( child:
              Container(

                color: Color.fromRGBO(255, 181, 22, 1.0),
                child: Center(child: ElevatedButton(onPressed: addToCart, child: Text("Add to Cart"))),
              )
          )
        ],
      );
    }

    Widget _buildLandscapeUI() {
      return Row(
        children: [
          Container(
            height: double.infinity,
            width: 300,
            margin: EdgeInsets.all(10),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(30),
              image: DecorationImage(fit: BoxFit.cover,
                  image: Image.asset(Products[widget.index]["image"].toString()).image),
            ),
          ),
          Expanded(
                child:
                Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(6.0),
                      child: Text("Sizes"
                        ,style: TextStyle(fontFamily: "LemonMilk",fontSize: 16),
                      ),
                    ),
                    SizedBox(
                      width: double.infinity,height: 100,
                      child: ListView.builder(
                          scrollDirection: Axis.horizontal,
                          itemCount: (Products[widget.index]["Sizes"]as List<int>).length,
                          itemBuilder: (context,index){
                            return Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: GestureDetector(
                                  onTap: (){setState(() {
                                    if(selectedSize!=(Products[widget.index]["Sizes"]! as List<int>)[index]){
                                      // chipColors[selectedFilterIndex]=Color.fromRGBO;
                                      selectedSize=(Products[widget.index]["Sizes"]! as List<int>)[index];
                                    }else {
                                      selectedSize = 0;
                                    }
                                  });},
                                  child: Chip(
                                      backgroundColor: (selectedSize==(Products[widget.index]["Sizes"]! as List<int>)[index])? Color.fromRGBO(
                                          255, 181, 22, 1.0):Color.fromRGBO(230, 255, 255, 1.0),
                                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                                      label:
                                      Text((Products[widget.index]["Sizes"]! as List<int>)[index].toString())
                                  )
                              ),
                            );
                          }
                      ),
                    ),
                        Expanded( child:
                        Container(
                        color: Color.fromRGBO(230,255,255,1),
                        child: Center(child: ElevatedButton(onPressed: addToCart , child: Text("Add to Cart"))),
                        )
                      )
                  ],
                )
            ),
        ],
      );
    }
}