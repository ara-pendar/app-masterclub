import 'package:club_customer/Database/Classes/user_db.dart';
import 'package:club_customer/Database/LocalDatabase.dart';
import 'package:club_customer/Model/main_model.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'api_address.dart';

class DioConnection {
  String baseUrl = baseApiServerAddress;

  int countForAuth = 0;

  Future<ResponseRequest> makeGetRequest(String url, {Map<String, dynamic>? mapData, bool bearTokenActive = false, String? token}) async {
    Map<String, String> headers = {
      'Content-Type': 'application/json',
      'Accept': 'application/json',
    };

    if (bearTokenActive && token != null)
      headers.addAll({
        'Authorization': 'Bearer $token',
      });

    BaseOptions options = new BaseOptions(
        baseUrl: baseUrl,
        connectTimeout: 10000,
        receiveTimeout: 10000,
        headers: headers,
        validateStatus: (int? status) {
          if (status != null) {
            return status < 500;
          }
          return true;
        });

    Dio dio = new Dio(options);

    Response<dynamic> response = await dio.get(url, queryParameters: mapData);

    int? statusCode = response.statusCode;
    Headers receiveHeader = response.headers;
    Map body = response.data != "" ? response.data : {};
    ResponseRequest request = new ResponseRequest(statusCode: statusCode, jsonData: body, receiveHeader: receiveHeader);

    if (statusCode == 401 && countForAuth < 2) {
      String? token = await getToken();

      if (token != null) {
        request = await makeGetRequest(url, mapData: mapData, bearTokenActive: bearTokenActive, token: token);
      }
    }

    return request;
  }

  Future<ResponseRequest> makePostRequest(String url, {Map<String, dynamic>? mapData, bool bearTokenActive = false, String? token}) async {
    Map<String, String> headers = {
      'Content-Type': 'application/json',
      'Accept': 'application/json',
    };

    if (bearTokenActive && token != null)
      headers.addAll({
        'Authorization': 'Bearer $token',
      });

    BaseOptions options = new BaseOptions(
        baseUrl: baseUrl,
        connectTimeout: 10000,
        receiveTimeout: 10000,
        headers: headers,
        validateStatus: (int? status) {
          if (status != null) {
            return status < 500;
          }
          return true;
        });

    Dio dio = new Dio(options);

    Response<dynamic> response = await dio.post(url, data: mapData);

    int? statusCode = response.statusCode;
    Headers receiveHeader = response.headers;
    Map body = response.data != "" ? response.data : {};
    ResponseRequest request = new ResponseRequest(statusCode: statusCode, jsonData: body, receiveHeader: receiveHeader);

    if (statusCode == 401 && countForAuth < 2) {
      String? token = await getToken();
      if (token != null) {
        request = await makePostRequest(url, mapData: mapData, bearTokenActive: bearTokenActive, token: token);
      }
    }

    return request;
  }

  Future<String?> getToken() async {
    String? token;

    var db = LocalDatabase.db;
    var userData = await db.getData(tableName: UserDb.dbTableName);
    var user = new UserDb.mapFromDb(Map<String, dynamic>.from(userData[0]));

    Map<String, dynamic> loginMap = {"username": user.username, "password": user.password};

    String urlAddress = baseUrl + loginAddress;

    Map<String, dynamic> headers = {
      'Content-Type': 'application/json',
      'Accept': 'application/json',
    };

    BaseOptions options = new BaseOptions(
      baseUrl: baseUrl,
      connectTimeout: 5000,
      receiveTimeout: 2000,
      headers: headers,
    );

    Dio dio = new Dio(options);

    try {
      Response<dynamic> response = await dio.post(urlAddress, data: loginMap);

      if (response.statusCode == 200) {
        token = response.data["Token"];
        var insertData = {"userToken": token};

        await db.updateData(UserDb.dbTableName, insertData, whereCondition: "userId=${user.userId}");
      }
    } catch (e) {
      debugPrint("error to connect to server " + e.toString());
    }

    return token;
  }
}

class ResponseRequest {
  int? statusCode;
  final Headers receiveHeader;
  final Map jsonData;

  ResponseRequest({required this.receiveHeader, @required this.statusCode, required this.jsonData});

  returnResponse() => this;
}
