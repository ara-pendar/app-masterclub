class  City{

  num id;
  String title;
  num stateId;

  City();

  City.fromServer(Map<String,dynamic> state){
    this.id=state["Id"];
    this.title=state["Title"];
    this.stateId=state["StateId"];
  }

  List<City> getAllShopType(List city){
    List<City> allCities=new List<City>();
    allCities=city.map((shop) => City.fromServer(shop)).toList();
    return allCities;
  }

}