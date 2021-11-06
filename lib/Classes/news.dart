class News {
  int? id;
  String? title;
  String? description;
  bool? isShow;
  DateTime? date;
  String? dateShamsi;

  News();

  News.fromMap(Map<String,dynamic> data){
    id=data["Id"];
    title=data["Title"];
    description=data["Description"];
    date= DateTime.tryParse(data["Date"]);
    dateShamsi=data["DateShamsi"];
  }

  List<News> getList(List<Map<String,dynamic>> list)=>list.map((e) => News.fromMap(e)).toList();


}