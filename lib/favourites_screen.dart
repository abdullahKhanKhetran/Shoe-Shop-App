import 'package:flutter/material.dart';
import 'product_card_widget.dart';
import 'package:provider/provider.dart';
import 'package:shopping_app/stuff_provider.dart';
import 'global_variables.dart';
class Favourites extends StatefulWidget{
  const Favourites({super.key});
  @override
  State<StatefulWidget> createState() {
    return FavouritesState();
  }
}
class FavouritesState extends State<Favourites>{

  @override
  Widget build(BuildContext context)
  {final favourites = Provider.of<StuffProvider>(context).favs;
    return Scaffold(
      appBar: AppBar(title: Text("Favourites"),),
      body : SafeArea(
          child: (favourites.isEmpty)?Center(child: Text("Favourites is Empty"),):
          Column(
            children: [
              Expanded(
                child: ListView.builder(itemCount: favourites.length,
                    itemBuilder: (context,index){
                      return ProductCard(
                          title: Products[favourites[index]]["name"] as String,
                          url: Products[favourites[index]]["image"] as String,
                          price: Products[favourites[index]]["price"].toString(),
                          index: favourites[index]);
                    }
                ),
              ),
            ],
          )
      ),
    );
  }

}