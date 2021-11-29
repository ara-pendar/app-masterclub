import 'package:club_customer/Classes/history_user_score.dart';
import 'package:club_customer/Model/user_model.dart';
import 'package:flutter/material.dart';

class HistoryUserScorePage extends StatefulWidget {
  @override
  _HistoryUserScorePageState createState() => _HistoryUserScorePageState();
}

class _HistoryUserScorePageState extends State<HistoryUserScorePage> {


  bool onLoading=true;
  bool errorFromServer=false;
  List<HistoryUserScore> historyUserScores=[];
  int count=0;

  @override
  void initState() {
    super.initState();
    getBaseDataFromSever();
  }

  getBaseDataFromSever() async {
    try{
      var result=await UserModel().getUserScore(code: count);
      historyUserScores=result??[];
      setState(() {
        onLoading=false;
        errorFromServer=false;
      });
    }catch(error){
      setState(() {
        errorFromServer=true;
        onLoading=false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        iconTheme: IconThemeData(
          /*color: Colors.white,*/ //change your color here
        ),
        title: Text("سوابق امتیازات",style: TextStyle(fontFamily: "Yekan"),),
        centerTitle: true,
      ),
      body:onLoading ? Center(child: CircularProgressIndicator()) : errorFromServer ? Center(child: Text("خطا در دریافت اطلاعات"),)
          :  historyUserScores.length==0 ?  Center(child: Text("جایزه ای تعریف نشده"),):
      Padding(
        padding: const EdgeInsets.all(8.0),
        child: ListView.builder(
            shrinkWrap: true,
            itemCount: historyUserScores.length,
            itemBuilder: (context,index){
              return Card(
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                          Text(historyUserScores[index].title,style: TextStyle(fontWeight: FontWeight.bold),),
                          Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text("تاریخ "+historyUserScores[index].dateShamsi),
                                if(historyUserScores[index].scoreLogType==0 || historyUserScores[index].scoreLogType==4)...[
                                    Row(
                                      children: [
                                        Text("امتیاز"),
                                        SizedBox(width: 5,),
                                        CircleAvatar(
                                          backgroundColor: Colors.green,
                                          child: Text(historyUserScores[index].score.toString(),style: TextStyle(color: Colors.white)),
                                        ),
                                      ],
                                    )
                                ]else...[
                                  Row(
                                    children: [
                                      Text("امتیاز"),
                                      SizedBox(width: 5,),
                                      CircleAvatar(
                                        backgroundColor: Colors.red,
                                        child: Text(historyUserScores[index].score.toString()+"-",style: TextStyle(color: Colors.white),),
                                      ),
                                    ],
                                  )
                                ]
                              ],
                            ),
                          )
                    ],
                  ),
                ),
              );
            }
        ),
      )
    );
  }
}
