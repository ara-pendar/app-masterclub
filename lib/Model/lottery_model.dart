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


}

enum TypeOfLottery { Active,InActive }