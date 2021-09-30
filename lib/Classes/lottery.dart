class Lottery{
  num id;
  String title;
  num score;
  num credit;
  String description;
  String appDescription;
  num maxWinner;
  String fromDateShamsi;
  String toDateShamsi;


  Lottery();

  Lottery.fromMap(Map data){
    this.id=data["Id"];
    this.title=data["Title"];
    this.score=data["Score"];
    this.credit=data["Credit"];
    this.description=data["Description"];
    this.appDescription=data["AppDescription"];
    this.maxWinner=data["MaxWinner"];
    this.fromDateShamsi=data["FromDateShamsi"];
    this.toDateShamsi=data["ToDateShamsi"];

  }

  List<Lottery> getListOfMapLottery(List list)=>list.map((e) => Lottery.fromMap(e)).toList();

}