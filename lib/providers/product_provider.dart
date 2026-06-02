import 'package:flutter/cupertino.dart';
import 'package:product_api_task/models/product_model.dart';
import 'package:product_api_task/services/api_service.dart';

import '../data/status.dart';

class ProductProvider with ChangeNotifier{
  ProductProvider(){
    fetchProducts();
  }
  final ApiService _apiService = ApiService();
  List<ProductModel> _products=[];
  List<ProductModel> get products=>_products;
  Status _status=Status.idle;
  Status get status=>_status;
  String _error="";
  String get error=>_error;
  /*fetchProducts start here*/
Future<void> fetchProducts() async {
  _status = Status.LOADING;
  notifyListeners();
  print("Fetched Started");
  try{
final response = await _apiService.getProducts();
print("Response:$response");
  _products=response;
  _status=Status.COMPLETED;
  print("Products:$_products");

  }
  catch(e){
    print("Error :$e");
    _status = Status.ERROR;
    _error = e.toString();
  }
  notifyListeners();
}
/*fetchProducts end here*/
bool _isExpanded=false;
bool get isExpanded=>_isExpanded;
/*toggleDescription start here*/
void toggleDescription(){
  _isExpanded = !_isExpanded;
  notifyListeners();
}
/*toggleDescription end here*/
/*resetToggleDescription start here*/
  void resetToggleDescription(){
    _isExpanded = false;
    notifyListeners();
  }
/*resetToggleDescription end here*/
String _searchQuery="";
String get searchQuery=>_searchQuery;
/*searchProducts start here*/
void searchProducts(String value){
  _searchQuery=value;
  notifyListeners();
}
/*searchProducts end here*/
/*filteredProducts start here*/
List<ProductModel> get filteredProducts{
  if(_searchQuery.isEmpty){
    return _products;
  }
  return _products.where((product) => product.title.toLowerCase().contains(_searchQuery.toLowerCase())).toList();
}
/*filteredProducts end here*/
  final TextEditingController  searchController=TextEditingController();
/*clearSearchController start here*/
void clearSearchController(){
  searchController.clear();
  _searchQuery="";
  notifyListeners();
}
/*clearSearchController end here*/
@override
  void dispose() {
    searchController.clear();
    super.dispose();
  }
}