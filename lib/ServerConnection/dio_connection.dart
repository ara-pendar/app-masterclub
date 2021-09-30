import 'package:club_customer/Database/Classes/user_db.dart';
import 'package:club_customer/Database/LocalDatabase.dart';
import 'package:club_customer/Model/main_model.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'api_address.dart';

class DioConnection{
  String baseUrl = baseApiServerAddress;
  int countForAuth=0;

  Future<ResponseRequest> makeGetRequest(String url,{Map<String, dynamic> mapData
    ,bool bearTokenActive=false,String token}) async {

    Map<String, String> headers = {
      'Content-Type': 'application/json',
      'Accept': 'application/json',
    };

    if(bearTokenActive && token !=null)
      headers.addAll({
        'Authorization': 'Bearer $token',
      });

    BaseOptions options = new BaseOptions(
        baseUrl: baseUrl,
        headers: headers,
        validateStatus: (status) {
          return status < 500;
        }
      /* connectTimeout: 10000,
      receiveTimeout: 5000,
      headers: headers,*/
    );

    Dio dio = new Dio(options);

    Response<dynamic> response= await dio.get(url, queryParameters: mapData);

    int statusCode = response.statusCode;
    Headers receiveHeader = response.headers;
    Map body = response.data;

    if(statusCode==401 && countForAuth<2){
      countForAuth++;
      var result=MainModel().getUserBaseDataFromServer();
      if(result!=null){
        var db=LocalDatabase.db;
        var userDatabase=await db.getData(tableName: UserDb.dbTableName);
        var user=UserDb.mapFromDb(userDatabase[0]);
        var newRequest=await makeGetRequest(url,mapData: mapData,bearTokenActive:bearTokenActive,token: user.token);
        if(newRequest.statusCode==200){
          statusCode=newRequest.statusCode;
          receiveHeader = newRequest.receiveHeader;
          body=newRequest.jsonData;
        }
      }

    }
    return new ResponseRequest(statusCode: statusCode,
        jsonData:body,receiveHeader:receiveHeader);


  }

  Future<ResponseRequest> makePostRequest(String url,{Map<String, dynamic> mapData
    ,bool bearTokenActive=false,String token}) async {

    Map<String, String> headers = {
      'Content-Type': 'application/json',
      'Accept': 'application/json',
    };

    if(bearTokenActive && token !=null)
      headers.addAll({
        'Authorization': 'Bearer $token',
      });

    BaseOptions options = new BaseOptions(
        baseUrl: baseUrl,
        headers: headers,
        validateStatus: (status) {
          return status < 500;
        }
      /* connectTimeout: 10000,
      receiveTimeout: 5000,
      headers: headers,*/
    );

    Dio dio = new Dio(options);
    Response<dynamic> response= await dio.post(baseUrl+url, data: mapData);
    int statusCode = response.statusCode;
    Headers receiveHeader = response.headers;
    Map body;
    if(response.data!=null && response.data.isNotEmpty)
      body = response.data;

    if(response.statusCode==401 && countForAuth<2){
      countForAuth++;
      var result=MainModel().getUserBaseDataFromServer();
      if(result!=null){
        var db=LocalDatabase.db;
        var userDatabase=await db.getData(tableName: UserDb.dbTableName);
        var user=UserDb.mapFromDb(userDatabase[0]);
        var newRequest=await makePostRequest(url,mapData: mapData,bearTokenActive:bearTokenActive,token: user.token);
        if(newRequest.statusCode==200){
          statusCode=newRequest.statusCode;
          receiveHeader = newRequest.receiveHeader;
          body=newRequest.jsonData;
        }
      }

    }

    return new ResponseRequest(statusCode: statusCode,
        jsonData:body,receiveHeader:receiveHeader);

  }

}

class ResponseRequest {

  final int statusCode;
  final Headers receiveHeader;
  final Map jsonData;

  ResponseRequest({@required this.receiveHeader, @required this.statusCode,this.jsonData});
  returnResponse()=> this;

}
