import 'package:product_api_task/data/network/base_api_service.dart';
import 'package:product_api_task/data/network/network_api_service.dart';
import 'package:product_api_task/models/product_model.dart';
import 'package:product_api_task/utils/app_url.dart';

class ApiService{
  final BaseApiService _apiService=NetworkApiService();
  /*getProducts start here*/
Future<List<ProductModel>> getProducts() async {
 final response = await  _apiService.getApiResponse(AppUrl.baseUrl + AppUrl.products);
 if(response==null || response is! List ) return [];
 return response .map((item) => ProductModel.fromJson(item)).toList();
}
/*getProducts end here*/
}