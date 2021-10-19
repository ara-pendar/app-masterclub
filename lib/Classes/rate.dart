class Rate{
  int? id;
  String? title;
  double? fromScore;
  double? toScore;
  double? factor;


  Rate({this.id, this.title, this.fromScore, this.toScore, this.factor});

  Rate fromMap(Map rate)=>Rate(id: rate["Id"],title: rate["Title"],fromScore: rate["ToScore"],factor: rate["Factor"]);

}