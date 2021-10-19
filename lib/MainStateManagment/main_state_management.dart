import 'package:club_customer/Classes/user_base_info.dart';
import 'package:flutter/material.dart';

class MainStateManagement extends ChangeNotifier{
  bool seeUserMassage=false;
  bool addReview=false;
  GlobalKey? bottomNavigateKey;
  BuildContext? context;


  MainStateManagement(GlobalKey _bottomNavigate,BuildContext context) {
    bottomNavigateKey=_bottomNavigate;
    this.context=context;
  }



}