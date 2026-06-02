class AppException implements Exception{
String? message;
String? prefix;
AppException([this.message,this.prefix]);
@override
  String toString() {
    return "${prefix??""}${message??""}";
  }
}
/*FetchDataException start here*/
class FetchDataException extends AppException{
  FetchDataException([String? message]):super(message,"Error During Communication: ");
}
/*FetchDataException end here*/
/*BadDataException start here*/
class BadDataException extends AppException{
  BadDataException([String? message]):super(message,"Invalid Request: ");
}
/*BadDataException end here*/
/*UnAuthorizedException start here*/
class UnAuthorizedException extends AppException{
  UnAuthorizedException([String? message]):super(message,"UnAuthorized Request: ");
}
/*UnAuthorizedException end here*/
/*InvalidInputException start here*/
class InvalidInputException extends AppException{
  InvalidInputException([String? message]):super(message,"Invalid Input:");
}
/*InvalidInputException end here*/
/*NotFoundException start here*/
class NotFoundException extends AppException{
  NotFoundException([String? message]):super(message,"Resource Not Found:");
}
/*NotFoundException end here*/