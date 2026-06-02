import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'package:product_api_task/data/app_exception.dart';
import 'package:product_api_task/data/network/base_api_service.dart';
import 'package:http/http.dart' as http;

class NetworkApiService extends BaseApiService{
  @override
  Future<dynamic> getApiResponse(String url) async {
    dynamic responseJson;
    try{
final response = await http.get(Uri.parse(url)).timeout(const Duration(seconds: 30),);
responseJson = _returnResponse(response);
    } on SocketException{
      throw FetchDataException("No Internet Connection");
    }
    on TimeoutException{
      throw FetchDataException("Request Timeout");
    }
return responseJson;
  }
  /*returnResponse start here*/
dynamic _returnResponse(http.Response response){
  switch(response.statusCode){
    case 200:
      return response.body.isNotEmpty?jsonDecode(response.body):null;
    case 201:
      return response.body.isNotEmpty?jsonDecode(response.body):null;
    case 400:
      throw BadDataException(response.body.toString(),);
    case 401:
    case 403:
      throw UnAuthorizedException(response.body.toString(),);
    case 404:
      throw NotFoundException(response.body.toString(),);
    case 500:
      throw FetchDataException("Internal Server Error");
    case 502:
      throw FetchDataException("Bad Gateway");
    case 503:
      throw FetchDataException("Server Unavailable");
    default:
      throw FetchDataException("Error Occurred with status code: ${response.statusCode}");
  }

}
/*returnResponse end here*/

}