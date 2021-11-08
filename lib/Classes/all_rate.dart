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
    this.fromScore=double.parse(data["FromScore"].toString());
    this.toScore=double.parse(data["ToScore"].toString());
    this.factor=double.parse(data["Factor"].toString());
  }

  List<AllRate> getAllRate(List list)=>list.map((e) => AllRate.fromMap(e)).toList();

}