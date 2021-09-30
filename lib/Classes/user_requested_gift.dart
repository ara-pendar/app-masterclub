import 'dart:core';
import 'gift.dart';

class UserRequestedGift{
  num id;
  num userId;
  num giftId;
  DateTime requestDate;
  String requestDateShamsi;
  String requestDateShamsiTime;
  num score;
  num credit;
  bool isSend;
  DateTime sendDate;
  String sendDateShamsi;
  String sendDateShamsiTime;
  String accountNumber;
  String transactionNumber;
  DateTime payOffDate;
  String payOffDateShamsi;
  String price;
  String exportNumber;
  DateTime exportDate;
  String exportDateShamsi;
  Gift gift;

  UserRequestedGift();

  UserRequestedGift.fromMap(Map userRequestedGift){
    this.id=userRequestedGift["Id"];
    this.userId=userRequestedGift["UserId"];
    this.giftId=userRequestedGift["GiftId"];
    this.requestDate=userRequestedGift["RequestDate"]!=null ? DateTime.parse(userRequestedGift["RequestDate"]): null;
    this.requestDateShamsi=userRequestedGift["RequestDateShamsi"]!=null?userRequestedGift["RequestDateShamsi"]:"-";
    this.requestDateShamsiTime=userRequestedGift["RequestDateShamsiTime"];
    this.score=userRequestedGift["Score"];
    this.credit=userRequestedGift["Credit"];
    this.isSend=userRequestedGift["IsSend"];
    this.sendDate=userRequestedGift["SendDate"]!=null ? DateTime.parse(userRequestedGift["SendDate"]): null;
    this.sendDateShamsi=userRequestedGift["SendDateShamsi"];
    this.sendDateShamsiTime=userRequestedGift["SendDateShamsiTime"];
    this.accountNumber=userRequestedGift["AccountNumber"];
    this.transactionNumber=userRequestedGift["TransactionNumber"]!=null?userRequestedGift["TransactionNumber"]:"-";
    this.payOffDate=userRequestedGift["PayOffDate"]!=null ? DateTime.parse(userRequestedGift["PayOffDate"]): null;
    this.payOffDateShamsi=userRequestedGift["PayOffDateShamsi"];
    this.price=userRequestedGift["Price"]!=null ? userRequestedGift["Price"] :"-" ;
    this.exportNumber=userRequestedGift["ExportNumber"]!=null?userRequestedGift["ExportNumber"]:"-";
    this.exportDate=userRequestedGift["ExportDate"]!=null ? DateTime.parse(userRequestedGift["ExportDate"]): null;
    this.exportDateShamsi=userRequestedGift["ExportDateShamsi"]!=null?userRequestedGift["ExportDateShamsi"] :"-";
    this.gift=Gift.fromServer(userRequestedGift["Gift"]);
    this.gift.title??="جایزه خوشامدگویی";

  }

  List<UserRequestedGift> getListFromMap(List data){
    List<UserRequestedGift> allRequestedUser=new List<UserRequestedGift>();
    allRequestedUser=data.map((shop) => UserRequestedGift.fromMap(shop)).toList();
    return allRequestedUser;
  }

}