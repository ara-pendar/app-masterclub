class Winner{
  String? name;
  String? family;

  Winner();

  Winner.fromMap(Map person){
    this.name=person["Name"];
    this.family=person["Family"];
  }

  List<Winner> getListWinner(List list)=>list.map((e) => Winner.fromMap(e)).toList();

}