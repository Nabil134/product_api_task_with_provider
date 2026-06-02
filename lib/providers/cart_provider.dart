import 'package:flutter/cupertino.dart';

import '../models/product_model.dart';

class CartProvider with ChangeNotifier{
  final List<ProductModel> _cartItems=[];
  List<ProductModel> get cartItems=>_cartItems;
  /*addToCart start here*/
void addToCart(ProductModel product){
  final index = _cartItems.indexWhere((item) => item.id==product.id);
  if(index>=0){
    _cartItems[index].qty++;
  }
  else{
    _cartItems.add(ProductModel(id: product.id, title: product.title, price: product.price, description:product.description, category: product.category, image: product.image),);
  }
  notifyListeners();

}
/*addToCart end here*/
/*isInCart start here*/
bool isInCart(int id)=>_cartItems.any((item) => item.id==id);
/*isInCart end here*/
/*increaseQuantity start here*/
void increaseQuantity(int id){
  final index= _cartItems.indexWhere((item) => item.id==id);
  if(index>=0){
    _cartItems[index].qty++;
    notifyListeners();
  }
}
/*increaseQuantity end here*/
/*decreaseQuantity start here*/
  void decreaseQuantity(int id){
    final index= _cartItems.indexWhere((item) => item.id==id);
    if(index>=0){
      if(_cartItems[index].qty>1){
        _cartItems[index].qty--;
      }
      else{
        _cartItems.removeAt(index);
      }
    }
    notifyListeners();
  }
/*decreaseQuantity end here*/
/*removeFromCart start here*/
  void removeFromCart(int id){
   _cartItems.removeWhere((item) => item.id==id);
   notifyListeners();
  }
/*removeFromCart end here*/
/*subTotal start here*/
double get subTotal{
  return _cartItems.fold(0.0, (sum, item) => sum + (item.price*item.qty), );
}
/*subTotal end here*/
/*subTotal start here*/
  double get deliveryCharges{
    return _cartItems.isEmpty?0:5.0;
  }
/*subTotal end here*/
/*total start here*/
  double get total{
    return subTotal + deliveryCharges;
  }
/*total end here*/
}