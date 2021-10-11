class StateShopBankType{

  final List<States> states;
  final List<ShopType> shopType;
  final List<BankType> bankType;

  StateShopBankType({this.bankType,this.states, this.shopType});

}

class States{
  num id;
  String title;

  States();

  States.fromServer(Map<String,dynamic> state){
    this.id=state["Id"];
    this.title=state["Title"];
  }

  List<States> getAllStates(List state){
    List<States> allStates=new List<States>();
    allStates=state.map((state) => States.fromServer(state)).toList();
    return allStates;
  }

}

class ShopType{
  bool disabled;
  var group;
  bool selected;
  String text;
  num value;

  ShopType();

  ShopType.fromServer(Map<String,dynamic> state){
    this.disabled=state["Disabled"];
    this.group=state["Group"];
    this.selected=state["Selected"];
    this.text=state["Text"];
    this.value=int.parse(state["Value"]);
  }

  int id;
  String title;

  ShopType.fromServer2(Map<String,dynamic> state){
    this.id=state["Id"];
    this.title=state["Title"];
  }

  List<ShopType> getAllShopType(List shopType){
    List<ShopType> allShopType=new List<ShopType>();
    allShopType=shopType.map((shop) => ShopType.fromServer2(shop)).toList();
    return allShopType;
  }
}

class BankType{

  int id;
  String title;

  BankType();

  BankType.fromServer(Map<String,dynamic> state){
    this.id=state["Id"];
    this.title=state["Title"];
  }

  List<BankType> getList(List data)=>data.map((e) => BankType.fromServer(e)).toList();
}