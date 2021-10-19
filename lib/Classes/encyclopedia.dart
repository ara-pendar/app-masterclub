import 'package:club_customer/ServerConnection/api_address.dart';

class Encyclopedia{
  late int id;
  late String title;
  late String encyclopediaGroupTitle;
  String? imageName;
  late String description;
  DateTime? date;
  late String dateShamsi;

  Encyclopedia();

  Encyclopedia.fromMap(Map<String,dynamic> data){
    id=data["Id"];
    title=data["Title"];
    encyclopediaGroupTitle=data["EncyclopediaGroup"]["Title"];
    imageName= data["ImageName"]!=null ? baseImageAddress+data["ImageName"] : null;
    description=data["Description"];
    date= DateTime.tryParse(data["Date"]);
    dateShamsi=data["DateShamsi"];
  }

  List<Encyclopedia> getList(List<Map<String,dynamic>> list)=>list.map((e) => Encyclopedia.fromMap(e)).toList();

}