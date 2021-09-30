import 'package:club_customer/Classes/rate.dart';

class Gift{
  num id;
  String title;
  num rateId;
  String description;
  num score;
  Rate rate;
  num credit;
  bool isCash;
  bool isActive;
  String iconUrl;

  Gift();

  Gift.fromServer(Map<String,dynamic> state){
    this.id=state["Id"];
    this.title=state["Title"];
    this.rateId=state["RateId"];
    this.description=state["Description"];
    this.score=state["Score"];
    this.credit=state["Credit"];
    this.isCash=state["IsCash"];
    this.isActive=state["IsActive"];
    this.iconUrl=state["IconUrl"];

    if(state["Rate"]!=null){
      this.rate=Rate().fromMap(state["Rate"]);
    }

  }

  List<Gift> getAllGifts(List gift){
    List<Gift> allGifts=new List<Gift>();
    allGifts=gift.map((shop) => Gift.fromServer(shop)).toList();
    return allGifts;
  }

}