class AllRate{
  late int id;
  late String title;
  late double fromScore;
  late double toScore;
  late double factor;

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