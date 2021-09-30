class AllRate{
  num id;
  String title;
  num fromScore;
  num toScore;
  num factor;

  AllRate();

  AllRate.fromMap(Map data){
    this.id=data["Id"];
    this.title=data["Title"];
    this.fromScore=data["FromScore"];
    this.toScore=data["ToScore"];
    this.factor=data["Factor"];
  }

  List<AllRate> getAllRate(List list)=>list.map((e) => AllRate.fromMap(e)).toList();

}