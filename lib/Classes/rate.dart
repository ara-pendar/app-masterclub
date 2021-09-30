class Rate{
  num id;
  String title;
  num fromScore;
  num toScore;
  num factor;


  Rate({this.id, this.title, this.fromScore, this.toScore, this.factor});

  Rate fromMap(Map rate)=>Rate(id: rate["Id"],title: rate["Title"],fromScore: rate["ToScore"],factor: rate["Factor"]);

}