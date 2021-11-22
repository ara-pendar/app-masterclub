import 'dart:core';
import 'gift.dart';

class UserRequestedGift{
  late int id;
  late int userId;
  int? giftId;
  DateTime? requestDate;
  late String requestDateShamsi;
  late String requestDateShamsiTime;
  late double score;
  late double credit;
  late bool isSend;
  DateTime? sendDate;
  late String sendDateShamsi;
  late String sendDateShamsiTime;
  String? accountNumber;
  late String transactionNumber;
  DateTime? payOffDate;
  String? payOffDateShamsi;
  late String price;
  late String exportNumber;
  DateTime? exportDate;
  late String exportDateShamsi;
  Gift? gift;

  UserRequestedGift();

  UserRequestedGift.fromMap(Map userRequestedGift){
    this.id=userRequestedGift["Id"];
    this.userId=userRequestedGift["UserId"];
    this.giftId=userRequestedGift["GiftId"];
    this.requestDate=userRequestedGift["RequestDate"]!=null ? DateTime.parse(userRequestedGift["RequestDate"]): null;
    this.requestDateShamsi=userRequestedGift["RequestDateShamsi"]!=null?userRequestedGift["RequestDateShamsi"]:"-";
    this.requestDateShamsiTime=userRequestedGift["RequestDateShamsiTime"];
    this.score=double.parse(userRequestedGift["Score"].toString());
    this.credit=double.parse(userRequestedGift["Credit"].toString());
    this.isSend=userRequestedGift["IsSend"];
    this.sendDate=userRequestedGift["SendDate"]!=null ? DateTime.parse(userRequestedGift["SendDate"]): null;
    this.sendDateShamsi=userRequestedGift["SendDateShamsi"];
    this.sendDateShamsiTime=userRequestedGift["SendDateShamsiTime"];
    this.accountNumber=userRequestedGift["AccountNumber"];
    this.transactionNumber=userRequestedGift["TransactionNumber"]!=null?userRequestedGift["TransactionNumber"]:"-";
    this.payOffDate=userRequestedGift["PayOffDate"]!=null ? DateTime.parse(userRequestedGift["PayOffDate"]): null;
    this.payOffDateShamsi=userRequestedGift["PayOffDateShamsi"];
    this.price=userRequestedGift["Price"]!=null ? userRequestedGift["Price"].toString() :"-" ;
    this.exportNumber=userRequestedGift["ExportNumber"]!=null?userRequestedGift["ExportNumber"]:"-";
    this.exportDate=userRequestedGift["ExportDate"]!=null ? DateTime.parse(userRequestedGift["ExportDate"]): null;
    this.exportDateShamsi=userRequestedGift["ExportDateShamsi"]!=null?userRequestedGift["ExportDateShamsi"] :"-";
    this.gift=userRequestedGift["Gift"]!=null ? Gift.fromServer(userRequestedGift["Gift"]) : null;
    this.gift?.title??="جایزه خوشامدگویی";

  }

  List<UserRequestedGift> getListFromMap(List data){
    List<UserRequestedGift> allRequestedUser=[];
    allRequestedUser=data.map((shop) => UserRequestedGift.fromMap(shop)).toList();
    return allRequestedUser;
  }

}