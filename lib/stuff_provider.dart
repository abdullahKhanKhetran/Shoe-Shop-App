import 'package:flutter/material.dart';

class StuffProvider extends ChangeNotifier {
  List<Map<String,dynamic>> cart = [];
  addProduct(Map<String,dynamic> product){
    cart.add(product);
    notifyListeners();
  }
  removeProduct(Map<String,dynamic> cartproduct){
    cart.removeWhere((product)=>product["id"]==cartproduct["id"]&&product["size"]==cartproduct["size"]);
    notifyListeners();

  }
  List<int> favs = [];
  addProductToFav(int index){
    favs.add(index);
    notifyListeners();
  }
  removeProductFromFav (int index){
    favs.remove(index);
    notifyListeners();

  }

}