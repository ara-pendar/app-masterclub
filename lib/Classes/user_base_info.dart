class UserBaseInfo {
  num score;
  num scoreTotal;
  String rate;
  num totalRegisteredCard;


  UserBaseInfo.fromMap(Map data){
    this.score=data["Score"];
    this.scoreTotal=data["ScoreTotal"];
    this.rate=data["Rate"];
    this.totalRegisteredCard=data["TotalRegisteredCard"];
  }

}