import 'package:flutter/material.dart';
import 'global_variables.dart';
import 'product_card_widget.dart';
class HomeBody extends StatefulWidget{
  const HomeBody({super.key});
  @override
  State<HomeBody> createState() {
    return _HomeBodyState();
  }
}
class _HomeBodyState extends State<HomeBody>{
  int selectedFilterIndex = 0;
  static const List<String> filters  = ["All","Nike","Adidas","Puma","Reebok","Bata"];
  void search(){}

  @override
   Widget build(BuildContext context)
  {
    return SafeArea(
        // child: SingleChildScrollView(
          child: Column(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        SizedBox(height: 10,),
        Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Padding(padding: EdgeInsets.all(15),
              child: Text("Shoes\nCollection",
                style : TextStyle(
                    fontFamily: "LemonMilk",
                    fontSize: 20,
                    fontWeight: FontWeight.bold
                ),
              ),),
            Expanded( child:
            TextField(
                decoration: InputDecoration(
                    hintText: "search",
                    prefixIcon : IconButton(
                      onPressed: search,
                      icon: Icon(Icons.search)
                      ,)
                )
            )
            )
          ],
        ),
        SizedBox(height: 10,),
        SizedBox(height: 80,
            child:
            ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: filters.length ,
                itemBuilder: (context,index){
                  return Padding(padding: EdgeInsetsGeometry.all(5),
                      child: GestureDetector(
                          onTap: (){setState(() {
                            if(selectedFilterIndex!=index){
                              // chipColors[selectedFilterIndex]=Color.fromRGBO;
                              selectedFilterIndex=index;
                            }else {
                              selectedFilterIndex = 0;
                            }
                          });},
                          child: Chip(
                              backgroundColor: (selectedFilterIndex==index)? Color.fromRGBO(
                                  255, 181, 22, 1.0):Color.fromRGBO(230, 255, 255, 1.0),
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                              label:
                              Text(filters[index])
                          )
                      )
                  );
                })
        ),
        Expanded(
            child:
                Padding(padding: EdgeInsets.symmetric(horizontal: 8),
            child:
            ListView.builder(
              itemCount: Products.length,
                itemBuilder: (context,index) {
                  if (selectedFilterIndex == 0 ) {
                    return ProductCard(
                      title: Products[index]["name"] as String,
                      url: Products[index]["image"].toString(),
                      price: Products[index]["price"].toString(),
                      index: index,
                    );
                  }
                  else if (Products[index]["company"] == filters[selectedFilterIndex]){
                    return ProductCard(
                    title: Products[index]["name"] as String,
                    url: Products[index]["image"].toString(),
                    price: Products[index]["price"].toString(),
                    index: index,
                  );}
                  return SizedBox.shrink();

                }
            )
        )
        )
      ],
    ),
    // ),
    );
  }

}