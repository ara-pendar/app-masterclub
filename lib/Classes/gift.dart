import 'package:club_customer/Classes/rate.dart';

class Gift{
  late int id;
  String? title;
  late int rateId;
  late String description;
  late double score;
  late Rate rate;
  late double credit;
  late bool isCash;
  late bool isActive;
  String? iconUrl;

  Gift();

  Gift.fromServer(Map<String,dynamic> state){
    this.id=state["Id"];
    this.title=state["Title"];
    this.rateId=state["RateId"];
    this.description=state["Description"];
    this.score=double.parse(state["Score"].toString());
    this.credit=double.parse(state["Credit"].toString());
    this.isCash=state["IsCash"];
    this.isActive=state["IsActive"];
    this.iconUrl=state["IconUrl"];

    if(state["Rate"]!=null){
      this.rate=Rate().fromMap(state["Rate"]);
    }

  }

  List<Gift> getAllGifts(List gift){
    List<Gift> allGifts=[];
    allGifts=gift.map((shop) => Gift.fromServer(shop)).toList();
    return allGifts;
  }

}