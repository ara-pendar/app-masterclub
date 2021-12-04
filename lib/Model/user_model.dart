import 'dart:convert';
import 'package:club_customer/Classes/all_rate.dart';
import 'package:club_customer/Classes/city.dart';
import 'package:club_customer/Classes/encyclopedia.dart';
import 'package:club_customer/Classes/history_user_score.dart';
import 'package:club_customer/Classes/news.dart';
import 'package:club_customer/Classes/result_status.dart';
import 'package:club_customer/Classes/state_shoptype.dart';
import 'package:club_customer/Classes/user_base_info.dart';
import 'package:club_customer/Classes/user_message.dart' as UserMessage;
import 'package:club_customer/Database/Classes/user_db.dart';
import 'package:club_customer/Database/LocalDatabase.dart';
import 'package:club_customer/ServerConnection/api_address.dart';
import 'package:club_customer/ServerConnection/dio_connection.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:club_customer/Classes/state_shoptype.dart' as StateShopBank;
import 'package:provider/provider.dart';

import 'main_model.dart';

class UserModel{

  var db=LocalDatabase.db;

  Future<UserBaseInfo?> login({required String username,required String password,String? firebaseToken}) async {

    String? token = await FirebaseMessaging.instance.getToken();

    Map<String, dynamic> data = {
      "username": username,
      "password": password,
      "FirebaseToken": token
    };

    DioConnection request=new DioConnection();
    try{
      ResponseRequest response=await request.makePostRequest(loginAddress,mapData: data);
      if(response.statusCode==200){
        var mapForDb=UserDb().mapForDbFromServer(response.jsonData["User"],username,password,response.jsonData["Token"]);
        await db.deleteData(tableName: UserDb.dbTableName);
        await db.insertData(tableName: UserDb.dbTableName, item: mapForDb);
        await checkFirebaseListener();
        return UserBaseInfo.fromMap(response.jsonData["userBaseInfo"]);
      }else if(response.statusCode==400){
        Fluttertoast.showToast(msg: "نام کاربری یا کلمه عبور صحیح نمی باشد", gravity: ToastGravity.CENTER);
      }

    }catch(e){
      debugPrint("error to login "+e.toString());
    }

    return null;

  }


  checkFirebaseListener() async {

    AndroidNotificationChannel channel = const AndroidNotificationChannel(
      'club_notification_id_pendar', // id
      'High Importance Notifications', // title
      importance: Importance.high,
    );

    FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin = FlutterLocalNotificationsPlugin();

    await flutterLocalNotificationsPlugin
        .resolvePlatformSpecificImplementation<
        AndroidFlutterLocalNotificationsPlugin>()
        ?.createNotificationChannel(channel);

    FirebaseMessaging.onMessage.listen((RemoteMessage message) {
      RemoteNotification? notification = message.notification;
      AndroidNotification? android = message.notification?.android;
      if (notification != null && android != null && !kIsWeb) {
        flutterLocalNotificationsPlugin.show(
            notification.hashCode,
            notification.title,
            notification.body,
            NotificationDetails(
              android: AndroidNotificationDetails(
                channel.id,
                channel.name,
                icon: 'launch_background',
              ),
            ));
      }
    });
  }

  Future<List<AllRate>?> getAllRating () async {

    DioConnection request=new DioConnection();
    try{
      ResponseRequest response=await request.makePostRequest(getAllRatesUrl);
      if(response.statusCode==200)
        return AllRate().getAllRate(response.jsonData["Rate"]);
    }catch(e){
      debugPrint("error to login "+e.toString());
    }

    return null;
  }

  Future<StateShopBankType?> getAllStatesAndShopType() async {
    DioConnection request=new DioConnection();
    try{
      ResponseRequest response=await request.makePostRequest(GetStateAndShopType);
      if(response.statusCode==200){
        return StateShopBank.StateShopBankType(states:StateShopBank.States().getAllStates(response.jsonData["States"]),
            shopType: StateShopBank.ShopType().getAllShopType(response.jsonData["GetShopTypes"]),
            bankType: StateShopBank.BankType().getList(response.jsonData["BankTypes"])  );
      }

    }catch(e){
      debugPrint("error to login "+e.toString());
    }
    Fluttertoast.showToast(msg: "خطا در دریافت اطلاعات",gravity: ToastGravity.CENTER);
    return null;
  }


  Future<List<City>?> getCityBasedOnState({required int stateId}) async {

    DioConnection request=new DioConnection();
    try{
      ResponseRequest response=await request.makePostRequest(GetCity,mapData: {"Id":stateId});
      if(response.statusCode==200){
        return City().getAllShopType(response.jsonData["Cities"]);
      }

    }catch(e){
      debugPrint("error to login "+e.toString());
    }
    Fluttertoast.showToast(msg: "خطا در دریافت اطلاعات",gravity: ToastGravity.CENTER);
    return null;
  }


  Future<bool> singUpUser(UserDb userDb) async {
    DioConnection request=new DioConnection();

    String? token = await FirebaseMessaging.instance.getToken();

    Map<String,dynamic> mapData={
      "Name":userDb.userFirstName,
      "Family":userDb.userFamily,
      "Mobile":userDb.userMobile,
      "NationalCode":userDb.userNationalCode,
      "BranchName":userDb.userBranchName,
      "CityId":userDb.userCityId,
      "storeTypeId":userDb.storeTypeId,
      "MobileTempCode":userDb.code,
      "AccountNumber":userDb.accountNumber,
      "CardNumber":userDb.cardNumber,
      "BranchAddress":userDb.branchAddress,
      "BankTypeId":userDb.bankTypeId,
      "PostalCode":userDb.postalCode,
      "FirebaseToken": token
    };

    try{
      ResponseRequest response=await request.makePostRequest(SingUp,mapData:mapData );
      if(response.statusCode==200){
        return true;
      }else if(response.statusCode==400){
      Fluttertoast.showToast(msg: response.jsonData["Message"],gravity: ToastGravity.CENTER);
      return false;
      }
    }catch(e){
      debugPrint("error to login "+e.toString());
    }

    Fluttertoast.showToast(msg: "خطا در ثبت اطلاعات",gravity: ToastGravity.CENTER);
    return false;
  }


  Future<bool> editUser(UserDb userDb) async {
    DioConnection request=new DioConnection();

    Map<String,dynamic> mapData={
      "Name":userDb.userFirstName,
      "Family":userDb.userFamily,
      "NationalCode":userDb.userNationalCode,
      "BranchName":userDb.userBranchName,
      "Mobile":userDb.userMobile,
      "CityId":userDb.userCityId,
      "StoreTypeId":userDb.storeTypeId,
    };

    try{
      ResponseRequest response=await request.makePostRequest(EditUser,mapData:mapData,bearTokenActive: true,token: userDb.token );
      if(response.statusCode==200){

        Map<String,dynamic> mapDataForDb={
          "userFirstName":userDb.userFirstName,
          "userFamily":userDb.userFamily,
          "userNationalCode":userDb.userNationalCode,
          "userBranchName":userDb.userBranchName,
          "userMobile":userDb.userMobile,
          "userCityId":userDb.userCityId,
        };

        await db.updateData(UserDb.dbTableName,mapDataForDb);
        return true;
      }
    }catch(e){
      debugPrint("error to login "+e.toString());
    }

    Fluttertoast.showToast(msg: "خطا در ثبت اطلاعات",gravity: ToastGravity.CENTER);
    return false;
  }

  Future<ResultStatus?> addNewCard({required BuildContext context,
    String? sellerName,required String code,required bool hasBuyDirectly}) async {
    var userDatabase=await db.getData(tableName: UserDb.dbTableName);

    var user=UserDb.mapFromDb(Map<String,dynamic>.from(userDatabase[0]));

    DioConnection request=new DioConnection();

    try{
      ResponseRequest response=await request.makePostRequest(addNewUrl,
          mapData: {"Code":code,"sellerName":sellerName,"HasBuyDirectly":hasBuyDirectly},
          bearTokenActive: true,token: user.token);
      if(response.statusCode==200){
        ResultStatus resultStatus=new ResultStatus();
        Map data=response.jsonData["ResultStatus"];
        resultStatus.title=data["Title"];
        resultStatus.isSucceed=data["IsSuccessed"];
        resultStatus.message=data["Message"].toString().toLowerCase().replaceAll("<br/>", "");

        var userBaseInfo=Provider.of<MainModel>(context,listen: false).userBaseInfo;

        userBaseInfo!.rate=response.jsonData["Rate"];
        userBaseInfo.totalRegisteredCard=response.jsonData["Total"];
        userBaseInfo.scoreTotal=response.jsonData["ScoreAll"];
        userBaseInfo.score=response.jsonData["Score"];

        Provider.of<MainModel>(context,listen: false).updateUserBaseInfo(userBaseInfo);

        return resultStatus;

      }
    }catch(e){
      debugPrint("error to login "+e.toString());
    }

    Fluttertoast.showToast(msg: "خطا در دریافت اطلاعات",gravity: ToastGravity.CENTER);
    return null;
  }


  Future<List<HistoryUserScore>?> getUserScore({required int code}) async {

    var userDatabase=await db.getData(tableName: UserDb.dbTableName);

    var user=UserDb.mapFromDb(Map<String,dynamic>.from(userDatabase[0]));

    DioConnection request=new DioConnection();

    try{
      ResponseRequest response=await request.makePostRequest(userScoreUrl, mapData: {"Code":code},
          bearTokenActive: true,token: user.token);
      if(response.statusCode==200){
        return HistoryUserScore().getListHistory(response.jsonData["userScore"]);
      }
    }catch(e){
      debugPrint("error to login "+e.toString());
    }

    Fluttertoast.showToast(msg: "خطا در دریافت اطلاعات",gravity: ToastGravity.CENTER);
    return null;
  }

  Future<bool> validateMobile({required String mobile}) async {

    DioConnection request=new DioConnection();

    try{
      ResponseRequest response=await request.makePostRequest(validateMobileUrl, mapData: {"Mobile":mobile});
      if(response.statusCode==200){
        return true;
      }else if(response.statusCode==400){
        Fluttertoast.showToast(msg: response.jsonData["Message"],gravity: ToastGravity.CENTER);
        return false;
      }
    }catch(e){
      debugPrint("error to login "+e.toString());
    }

    Fluttertoast.showToast(msg: "خطا در دریافت اطلاعات",gravity: ToastGravity.CENTER);
    return false;

  }

  Future<bool> forgetPassword({required String mobile,required String nationalCode}) async {

    DioConnection request=new DioConnection();

    try{
      ResponseRequest response=await request.makePostRequest(ForgetPasswordUrl, mapData: {"Mobile":mobile,"NationalNo":nationalCode});
      if(response.statusCode==200){
        Fluttertoast.showToast(msg: response.jsonData["Message"],gravity: ToastGravity.CENTER);
        return true;
      }else if(response.statusCode==400){
        Fluttertoast.showToast(msg: response.jsonData["Message"],gravity: ToastGravity.CENTER);
        return false;
      }
    }catch(e){
      debugPrint("error to login "+e.toString());
    }

    Fluttertoast.showToast(msg: "خطا در دریافت اطلاعات",gravity: ToastGravity.CENTER);
    return false;

  }

  Future<StateShopBankType?> validateCode({required String mobile,required String code}) async {

    DioConnection request=new DioConnection();

    try{
      ResponseRequest response=await request.makePostRequest(validateCodeUrl, mapData: {"Mobile":mobile,"Code":code});
      if(response.statusCode==200){
        return StateShopBank.StateShopBankType(states:StateShopBank.States().getAllStates(response.jsonData["States"]),
            shopType: StateShopBank.ShopType().getAllShopType(response.jsonData["GetShopTypes"]),
            bankType: StateShopBank.BankType().getList(response.jsonData["BankTypes"]) );
      }else if(response.statusCode==400){
        Fluttertoast.showToast(msg: response.jsonData["Message"],gravity: ToastGravity.CENTER);
        return null;
      }
    }catch(e){
      debugPrint("error to login "+e.toString());
    }

    Fluttertoast.showToast(msg: "خطا در دریافت اطلاعات",gravity: ToastGravity.CENTER);
    return null;

  }

  Future<List<UserMessage.Message>?> getUserMessage() async {
    var userDatabase=await db.getData(tableName: UserDb.dbTableName);
    var user=UserDb.mapFromDb(Map<String,dynamic>.from(userDatabase[0]));

    DioConnection request=new DioConnection();

    try{
      ResponseRequest response=await request.makeGetRequest(getAllUserMessageListUrl,bearTokenActive: true,token: user.token);
      if(response.statusCode==200){
       return UserMessage.Message().getList(List<Map<String,dynamic>>.from(response.jsonData["Messages"]));
      }
    }catch(e){
      debugPrint("error to login "+e.toString());
    }

    Fluttertoast.showToast(msg: "خطا در دریافت اطلاعات",gravity: ToastGravity.CENTER);
    return null;

  }

  Future<List<Encyclopedia>?> getEncyclopedia() async {

    DioConnection request=new DioConnection();

    try{
      ResponseRequest response=await request.makeGetRequest(getAllEncyclopediaListUrl);
      if(response.statusCode==200){
        return Encyclopedia().getList(List<Map<String,dynamic>>.from(response.jsonData["Encyclopedias"]));
      }
    }catch(e){
      debugPrint("error to login "+e.toString());
    }

    Fluttertoast.showToast(msg: "خطا در دریافت اطلاعات",gravity: ToastGravity.CENTER);
    return null;

  }
  Future<List<News>?> getNews() async {

    DioConnection request=new DioConnection();

    try{
      ResponseRequest response=await request.makePostRequest(getNewsUrl);
      if(response.statusCode==200){
        return News().getList(List<Map<String,dynamic>>.from(response.jsonData["News"]));
      }
    }catch(e){
      debugPrint("error to login "+e.toString());
    }

    Fluttertoast.showToast(msg: "خطا در دریافت اطلاعات",gravity: ToastGravity.CENTER);
    return null;

  }

  Future<List<Encyclopedia>?> getEncyclopediaForSlider() async {

    DioConnection request=new DioConnection();

    try{
      ResponseRequest response=await request.makeGetRequest(GetIndexPictureEncyclopediaListtUrl);
      if(response.statusCode==200){
        return Encyclopedia().getList(List<Map<String,dynamic>>.from(response.jsonData["Encyclopedias"]));
      }
    }catch(e){
      debugPrint("error to login "+e.toString());
    }

    Fluttertoast.showToast(msg: "خطا در دریافت اطلاعات",gravity: ToastGravity.CENTER);
    return null;

  }

  Future<bool> changePassword({required String oldPassword,required String newPassword}) async {

    var userDatabase=await db.getData(tableName: UserDb.dbTableName);
    var user=UserDb.mapFromDb(Map<String,dynamic>.from(userDatabase[0]));

    DioConnection request=new DioConnection();

    try{
      ResponseRequest response=await request.makePostRequest(ChangePasswordUrl, mapData: {"UserName":user.username,
        "OldPassword":oldPassword,"Password":newPassword});
      if(response.statusCode==200){
        user.password=newPassword;
        var mapForDbFromServer=UserDb().mapForDb(user);
        await db.deleteData(tableName: UserDb.dbTableName);
        await db.insertData(tableName: UserDb.dbTableName, item: mapForDbFromServer);

        Fluttertoast.showToast(msg: "رمز با موفقیت تغییر یافت",gravity: ToastGravity.CENTER);
        return true;
      }else if(response.statusCode==400){
        Fluttertoast.showToast(msg: response.jsonData["Message"],gravity: ToastGravity.CENTER);
        return false;
      }
    }catch(e){
      debugPrint("error to login "+e.toString());
    }

    Fluttertoast.showToast(msg: "خطا در دریافت اطلاعات",gravity: ToastGravity.CENTER);
    return false;
  }

}

