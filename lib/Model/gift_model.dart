import 'package:club_customer/Classes/gift.dart';
import 'package:club_customer/Classes/user_requested_gift.dart';
import 'package:club_customer/Database/Classes/user_db.dart';
import 'package:club_customer/Database/LocalDatabase.dart';
import 'package:club_customer/ServerConnection/api_address.dart';
import 'package:club_customer/ServerConnection/dio_connection.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';

class GiftModel{

  var db=LocalDatabase.db;

  Future<List<Gift>> getPossibleGift({required int count}) async {

    var userDatabase=await db.getData(tableName: UserDb.dbTableName);

    var user=UserDb.mapFromDb(Map<String,dynamic>.from(userDatabase[0]));

    DioConnection request=new DioConnection();

    try{
      ResponseRequest response=await request.makePostRequest(getPossibleGiftUrl,mapData: {"Id":count},bearTokenActive: true,token: user.token);
      if(response.statusCode==200){
        return Gift().getAllGifts(response.jsonData["Gifts"]);
      }
    }catch(e,stackTrace){
      print(stackTrace);
      debugPrint("error to login "+e.toString());
    }

    Fluttertoast.showToast(msg: "خطا در دریافت اطلاعات",gravity: ToastGravity.CENTER);
    throw new Exception();
  }

  Future<List<Gift>> getAllGift({required int count}) async {

    var userDatabase=await db.getData(tableName: UserDb.dbTableName);

    var user=UserDb.mapFromDb( Map<String,dynamic>.from(userDatabase[0]));

    DioConnection request=new DioConnection();

    try{
      ResponseRequest response=await request.makePostRequest(getAllGiftUrl,mapData: {"Id":count},bearTokenActive: true,token: user.token);
      if(response.statusCode==200){
        return Gift().getAllGifts(response.jsonData["Gifts"]);
      }
    }catch(e){
      debugPrint("error to login "+e.toString());
    }

    Fluttertoast.showToast(msg: "خطا در دریافت اطلاعات",gravity: ToastGravity.CENTER);
    throw new Exception();
  }

  Future<List<UserRequestedGift>> getUserGift({required int count}) async {

    var userDatabase=await db.getData(tableName: UserDb.dbTableName);

    var user=UserDb.mapFromDb(Map<String,dynamic>.from(userDatabase[0]));

    DioConnection request=new DioConnection();

    try{
      ResponseRequest response=await request.makePostRequest(getUserGiftUrl,mapData: {"Id":count},bearTokenActive: true,token: user.token);
      if(response.statusCode==200){
        return UserRequestedGift().getListFromMap(response.jsonData["Gifts"]);
      }
    }catch(e,stackTrace){
      print(stackTrace);
      debugPrint("error to login "+e.toString());
    }

    Fluttertoast.showToast(msg: "خطا در دریافت اطلاعات",gravity: ToastGravity.CENTER);
    throw new Exception();
  }

  Future<ResultValue?> checkGift(int giftId) async {
    ResultValue resultValue=new ResultValue();
    var userDatabase=await db.getData(tableName: UserDb.dbTableName);

    var user=UserDb.mapFromDb(Map<String,dynamic>.from(userDatabase[0]));

    DioConnection request=new DioConnection();

    try{
      ResponseRequest response=await request.makePostRequest(checkGiftUrl,mapData: {"Id":giftId},bearTokenActive: true,token: user.token);
      if(response.statusCode==200){
        resultValue.isSuccessed=response.jsonData["ResultStatus"]["IsSuccessed"];
        resultValue.message=response.jsonData["ResultStatus"]["Message"];
        var test=resultValue;
        return resultValue;
      }
    }catch(e){
      debugPrint("error to login "+e.toString());
    }

    Fluttertoast.showToast(msg: "خطا در دریافت اطلاعات",gravity: ToastGravity.CENTER);
    return null;
  }

}

class ResultValue{
  String? title;
  String? message;
  bool? isSuccessed;
}