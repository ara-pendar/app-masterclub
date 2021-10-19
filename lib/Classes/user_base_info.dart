class UserBaseInfo {
  int? score;
  int? scoreTotal;
  String? rate;
  int? totalRegisteredCard;


  UserBaseInfo.fromMap(Map data){
    this.score=data["Score"];
    this.scoreTotal=data["ScoreTotal"];
    this.rate=data["Rate"];
    this.totalRegisteredCard=data["TotalRegisteredCard"];
  }

}