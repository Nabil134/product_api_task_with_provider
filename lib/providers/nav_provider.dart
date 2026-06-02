import 'package:flutter/cupertino.dart';

class NavProvider with ChangeNotifier{
  int _currentIndex=0;
  int get currentIndex=>_currentIndex;
  /*changeIndex start here*/
void changeIndex(int index){
  _currentIndex = index;
  notifyListeners();
}
/*changeIndex end here*/
}