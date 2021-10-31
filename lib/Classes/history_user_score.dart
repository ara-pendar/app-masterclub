class HistoryUserScore{
  late String title;
  late String date;
  late String dateShamsi;
  late double score;
  late int scoreLogType;

  HistoryUserScore();

  HistoryUserScore.fromMap(Map data){
    this.title=data ["Title"];
    this.date=data["Date"];
    this.dateShamsi=data["DateShamsi"];
    this.score=double.parse(data["Score"].toString());
    this.scoreLogType=data["ScoreLogType"];
  }

  List<HistoryUserScore> getListHistory(List list)=>list.map((e) => HistoryUserScore.fromMap(e)).toList();

}