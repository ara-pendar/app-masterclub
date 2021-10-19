class Message {

  Message();

  String? title;
  String? description;
  DateTime? date;
  String? dateShamsiDate;
  String? dateShamsiTime;
  String? dateShamsiRelativeTime;

  Message.fromMap(Map<String,dynamic> data){
    var parseList=data["Message"];
    title=parseList["Title"];
    description=parseList["Description"];
    date= DateTime.tryParse(parseList["Date"]);
    dateShamsiDate=parseList["DateShamsiDate"];
    dateShamsiTime=parseList["DateShamsiTime"];
    dateShamsiRelativeTime=parseList["DateShamsiRelativeTime"];
  }

  List<Message> getList(List<Map<String,dynamic>> data)=>data.map((e) => Message.fromMap(e) ).toList();

}
