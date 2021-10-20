class ChargeOperator{
  late int id;
  late String operatorName;


  ChargeOperator();

  ChargeOperator.fromMap(Map<String,dynamic> data){
    id=data["Id"];
    operatorName=data["OperatorName"];
  }

  List<ChargeOperator> getList(List<Map<String, dynamic>> data)=>data.map((e) => ChargeOperator.fromMap(e)).toList();

}