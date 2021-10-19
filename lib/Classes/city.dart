class  City{

  late int id;
  late String title;
  late int stateId;

  City();

  City.fromServer(Map<String,dynamic> state){
    this.id=state["Id"];
    this.title=state["Title"];
    this.stateId=state["StateId"];
  }

  List<City> getAllShopType(List city){
    List<City> allCities=[];
    allCities=city.map((shop) => City.fromServer(shop)).toList();
    return allCities;
  }

}