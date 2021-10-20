class ChargePrice{
  late int id;
  late String priceAmount;


  ChargePrice();

  ChargePrice.fromMap(Map<String,dynamic> data){
    id=data["Id"];
    priceAmount=data["PriceAmount"];
  }

  List<ChargePrice> getList(List<Map<String, dynamic>> data)=>data.map((e) => ChargePrice.fromMap(e)).toList();

}