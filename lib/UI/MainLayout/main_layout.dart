import 'package:club_customer/UI/MainPage/main_page.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:provider/provider.dart';

class MainLayout extends StatefulWidget {
@override
_MainLayoutState createState() => _MainLayoutState();
}

class _MainLayoutState extends State<MainLayout> {

  @override
  setState(fn) {
    if(mounted)
      super.setState(fn);
  }

  @override
  Widget build(BuildContext context) {

    return WillPopScope(
      onWillPop: () {
        return onWillPop();
      },
      child: Scaffold(
          body: MainPage(),
      ),
    );
  }

  late DateTime currentBackPressTime;

  Future<bool> onWillPop() {
    DateTime now = DateTime.now();
    if (currentBackPressTime == null ||
        now.difference(currentBackPressTime) > Duration(seconds: 2)) {
      currentBackPressTime = now;
      Fluttertoast.showToast(msg: "برای خروج دو مرتبه روی دکمه بازگشت بزنید");
      return Future.value(false);
    }
    return Future.value(true);
  }
}
