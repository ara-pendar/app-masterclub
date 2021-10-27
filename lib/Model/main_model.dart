import 'dart:io' show Platform;

import 'package:club_customer/Classes/user_base_info.dart';
import 'package:club_customer/Database/Classes/user_db.dart';
import 'package:club_customer/Database/LocalDatabase.dart';
import 'package:club_customer/ServerConnection/api_address.dart';
import 'package:club_customer/ServerConnection/dio_connection.dart';
import 'package:club_customer/UI/MainPage/main_page.dart';
import 'package:club_customer/UI/User/LoginAndRegister/login_page.dart';
import 'package:connectivity/connectivity.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';


class MainModel extends ChangeNotifier {

  bool errorToLoad = false;
  var db = LocalDatabase.db;
  UserBaseInfo? userBaseInfo;
  UserDb? user;

  MainModel();

  startApp({required GlobalKey<
      ScaffoldState> scaffoldKey, required BuildContext context}) async {
    var resultConnectivity = await checkConnectivity();
    if (!resultConnectivity) {
      final snackBar = SnackBar(
          duration: Duration(minutes: 10),
          behavior: SnackBarBehavior.floating,
          content: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: <Widget>[
                Text('شما به اینترنت متصل نیستید', style:
                TextStyle(fontFamily: 'Yekan')),
                FlatButton(
                  onPressed: () async {
                    startApp(scaffoldKey: scaffoldKey, context: context);
                    ScaffoldMessenger.of(context).hideCurrentSnackBar();
                    errorToLoad = false;
                    notifyListeners();
                    return;
                  },
                  child: Text('تلاش دوباره', style:
                  TextStyle(
                      color: Colors.blue, fontFamily: 'Yekan'
                  )),
                )
              ]
          )

      );
      ScaffoldMessenger.of(context).showSnackBar(snackBar);
      errorToLoad = true;
      notifyListeners();
      return;
    }

    var checkUser = await db.getData(tableName: UserDb.dbTableName);
/*    return Navigator.pushReplacement(
        context, MaterialPageRoute(builder: (context) => LoginPage()));*/

    if (checkUser.isEmpty) {
      return Navigator.pushReplacement(
          context, MaterialPageRoute(builder: (context) => LoginPage()));
    } else {
      var result = await getUserBaseDataFromServer();

      if (result == null) {
        return Navigator.pushReplacement(
            context, MaterialPageRoute(builder: (context) => LoginPage()));
      }

      userBaseInfo = result;
      return Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => MainPage()));
    }
  }

  logout() async {
    await db.deleteData(tableName: UserDb.dbTableName);
    user = null;
    userBaseInfo = null;
    notifyListeners();
  }

  Future<bool> checkConnectivity() async {
    var check = await Connectivity().checkConnectivity();
    if (check == ConnectivityResult.mobile || check == ConnectivityResult.wifi)
      return true;
    else
      return false;
  }

  setUserData() async {
    var userDatabase = await db.getData(tableName: UserDb.dbTableName);
    user = UserDb.mapFromDb(Map<String, dynamic>.from(userDatabase[0]));
    notifyListeners();
  }

  updateUserBaseInfo(UserBaseInfo userBaseInfo) {
    this.userBaseInfo = userBaseInfo;
    notifyListeners();
  }

  Future<UserBaseInfo?> getUserBaseDataFromServer() async {
    var userDatabase = await db.getData(tableName: UserDb.dbTableName);

    user = UserDb.mapFromDb(Map<String, dynamic>.from(userDatabase[0]));

    String? token = await FirebaseMessaging.instance.getToken();

    Map<String, dynamic> data = {
      "username": user?.username,
      "password": user?.password,
      "FirebaseToken": token
    };



    DioConnection request = new DioConnection();

    try {
      ResponseRequest response = await request.makePostRequest(loginAddress, mapData:data);

      if (response.statusCode == 200) {
        var mapForDb = UserDb().mapForDbFromServer(response.jsonData["User"], user?.username ?? "", user?.password ?? "", response.jsonData["Token"]);
        await db.deleteData(tableName: UserDb.dbTableName);
        await db.insertData(tableName: UserDb.dbTableName, item: mapForDb);
        return UserBaseInfo.fromMap(response.jsonData["userBaseInfo"]);
      }
    } catch (e) {
      debugPrint("error to login " + e.toString());
    }

    return null;
  }

}