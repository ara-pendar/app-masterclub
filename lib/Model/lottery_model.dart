import 'package:club_customer/Classes/charge_operator.dart';
import 'package:club_customer/Classes/charge_price.dart';
import 'package:club_customer/Classes/lottery.dart';
import 'package:club_customer/Classes/result_status.dart';
import 'package:club_customer/Classes/winner.dart';
import 'package:club_customer/Database/Classes/user_db.dart';
import 'package:club_customer/Database/LocalDatabase.dart';
import 'package:club_customer/Model/user_model.dart';
import 'package:club_customer/ServerConnection/api_address.dart';
import 'package:club_customer/ServerConnection/dio_connection.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:provider/provider.dart';

import 'main_model.dart';

class LotteryModel extends ChangeNotifier {
  var db=LocalDatabase.db;

  Future<Map<TypeOfLottery,List<Lottery>>> getLotteryList() async {

    var userDatabase=await db.getData(tableName: UserDb.dbTableName);

    var user=UserDb.mapFromDb(Map<String,dynamic>.from(userDatabase[0]));

    DioConnection request=new DioConnection();

    try{
      ResponseRequest response=await request.makePostRequest(lotteryListUrl,bearTokenActive: true,token: user.token);

      if(response.statusCode==200){
        Map<TypeOfLottery,List<Lottery>> result=new Map();
        result.addAll({TypeOfLottery.Active:Lottery().getListOfMapLottery(response.jsonData["ActiveLottery"])});
        result.addAll({TypeOfLottery.InActive:Lottery().getListOfMapLottery(response.jsonData["InActiveLottery"])});
        return result;
      }
    }catch(e){
      debugPrint("error to login "+e.toString());
    }

    Fluttertoast.showToast(msg: "خطا در دریافت اطلاعات",gravity: ToastGravity.CENTER);
    throw new Exception();
  }


  Future<List<Winner>> getWinner(int id) async {

    var userDatabase=await db.getData(tableName: UserDb.dbTableName);

    var user=UserDb.mapFromDb(Map<String,dynamic>.from(userDatabase[0]));

    DioConnection request=new DioConnection();

    try{
      ResponseRequest response=await request.makePostRequest(lotteryDetailUrl,mapData: {"id":id},bearTokenActive: true,token: user.token);
      if(response.statusCode==200){
        return Winner().getListWinner(response.jsonData["winners"]);
      }
    }catch(e){
      debugPrint("error to login "+e.toString());
    }


    Fluttertoast.showToast(msg: "خطا در دریافت اطلاعات",gravity: ToastGravity.CENTER);
    throw new Exception();
  }

  Future<ResultStatus?> participate(int id) async {

    var userDatabase=await db.getData(tableName: UserDb.dbTableName);

    var user=UserDb.mapFromDb(Map<String,dynamic>.from(userDatabase[0]));

    DioConnection request=new DioConnection();

    try{
      ResponseRequest response=await request.makePostRequest(participateInLotteryDetailUrl,mapData: {"id":id},bearTokenActive: true,token: user.token);

      if(response.statusCode==200)
        return ResultStatus(title:response.jsonData["ResultStatus"]["Title"],message: response.jsonData["ResultStatus"]["Message"],isSucceed: response.jsonData["ResultStatus"]["IsSuccessed"]  );

    }catch(e){
      debugPrint("error to login "+e.toString());
    }

    Fluttertoast.showToast(msg: "خطا در دریافت اطلاعات",gravity: ToastGravity.CENTER);
    return null;
  }

  Future<List<ChargeOperator>?> getChargeCardOperator() async {

    DioConnection request=new DioConnection();

    try{
      ResponseRequest response=await request.makeGetRequest(GetChargeCardOperatorUrl);
      if(response.statusCode==200)
          return ChargeOperator().getList(List<Map<String,dynamic>>.from(response.jsonData["Operators"]));

    }catch(e){
      debugPrint("error to login "+e.toString());
    }

    Fluttertoast.showToast(msg: "خطا در دریافت اطلاعات",gravity: ToastGravity.CENTER);
    return null;
  }

  Future<List<ChargePrice>?> getChargePriceOperator(int id) async {

    DioConnection request=new DioConnection();

    try{
      ResponseRequest response=await request.makePostRequest(GetPriceChargeCardUrl,mapData: {"id":id});
      if(response.statusCode==200)
          return ChargePrice().getList(List<Map<String,dynamic>>.from(response.jsonData["Prices"]));

    }catch(e){
      debugPrint("error to login "+e.toString());
    }

    Fluttertoast.showToast(msg: "خطا در دریافت اطلاعات",gravity: ToastGravity.CENTER);
    return null;
  }

  Future<String?> checkConfirmChargeCard(int currentOperator, int currentChargeAmount) async {

    var userDatabase=await db.getData(tableName: UserDb.dbTableName);

    var user=UserDb.mapFromDb(Map<String,dynamic>.from(userDatabase[0]));

    DioConnection request=new DioConnection();

    try{
      ResponseRequest response=await request.makePostRequest(GetConfirmChargeCardUrl,
          mapData: {"ChargeCardPrice":currentChargeAmount,"ChargeCardOperator":currentOperator},
          bearTokenActive: true,token: user.token);
      if(response.statusCode==200)
        return response.jsonData["Message"];
      if(response.statusCode==400){
        Fluttertoast.showToast(msg: response.jsonData["Message"]);
        return null;
      }

    }catch(e){
      debugPrint("error to login "+e.toString());
    }

    Fluttertoast.showToast(msg: "خطا در دریافت اطلاعات",gravity: ToastGravity.CENTER);
    return null;
  }

  Future<String?> finalizedChargeCard(BuildContext context,int currentOperator, int currentChargeAmount) async {

    var userDatabase=await db.getData(tableName: UserDb.dbTableName);

    var user=UserDb.mapFromDb(Map<String,dynamic>.from(userDatabase[0]));

    DioConnection request=new DioConnection();

    try{
      ResponseRequest response=await request.makePostRequest(FinalizedChargeCardUrl,
          mapData: {"ChargeCardPrice":currentChargeAmount,"ChargeCardOperator":currentOperator}
          ,bearTokenActive: true,token: user.token
      );
      if(response.statusCode==200){

        var userBaseInfo=Provider.of<MainModel>(context,listen: false).userBaseInfo;

        userBaseInfo!.rate=response.jsonData["Rate"];
        userBaseInfo.totalRegisteredCard=response.jsonData["Total"];
        userBaseInfo.scoreTotal=response.jsonData["ScoreAll"];
        userBaseInfo.score=response.jsonData["Score"];

        Provider.of<MainModel>(context,listen: false).updateUserBaseInfo(userBaseInfo);

        return response.jsonData["Result"]["Message"];

      }

      if(response.statusCode==400){
        Fluttertoast.showToast(msg: response.jsonData["Message"],toastLength:Toast.LENGTH_LONG);
        return null;
      }

    }catch(e){
      debugPrint("error to login "+e.toString());
    }

    Fluttertoast.showToast(msg: "خطا در دریافت اطلاعات",gravity: ToastGravity.CENTER);
    return null;
  }

  Future<bool> registerInstagram(String instaCode) async {

    DioConnection request=new DioConnection();

    var userDatabase=await db.getData(tableName: UserDb.dbTableName);

    var user=UserDb.mapFromDb(Map<String,dynamic>.from(userDatabase[0]));

    Map<String,dynamic> mapData={
      "InstagramId":instaCode,
    };

    try{
      ResponseRequest response=await request.makePostRequest(RegisterInstagramUrl,mapData:mapData,bearTokenActive: true,token: user.token );
      if(response.statusCode==200 && response.jsonData["ResultStatus"]["IsSuccessed"]==true ){
        return true;
      }
    }catch(e){
      debugPrint("error to login "+e.toString());
    }

    Fluttertoast.showToast(msg: "خطا در ثبت اطلاعات",gravity: ToastGravity.CENTER);
    return false;

  }


}

enum TypeOfLottery { Active,InActive }