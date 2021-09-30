class HistoryUserScore{
  String title;
  String date;
  String dateShamsi;
  num score;
  num scoreLogType;

  HistoryUserScore();

  HistoryUserScore.fromMap(Map data){
    this.title=data["Title"];
    this.date=data["Date"];
    this.dateShamsi=data["DateShamsi"];
    this.score=data["Score"];
    this.scoreLogType=data["ScoreLogType"];
  }

  List<HistoryUserScore> getListHistory(List list)=>list.map((e) => HistoryUserScore.fromMap(e)).toList();

}