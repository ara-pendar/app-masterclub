import 'package:club_customer/Classes/lottery.dart';
import 'package:club_customer/Classes/result_status.dart';
import 'package:club_customer/Classes/winner.dart';
import 'package:club_customer/Component/progressbar.dart';
import 'package:club_customer/Model/lottery_model.dart';
import 'package:club_customer/Model/main_model.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class LotteryDetail extends StatefulWidget {

  final Lottery lottery;
  final TypeOfLottery typeOfLottery;

  const LotteryDetail({Key? key,required this.lottery,required this.typeOfLottery}) : super(key: key);

  @override
  _LotteryDetailState createState() => _LotteryDetailState();

}

class _LotteryDetailState extends State<LotteryDetail> {


  bool onLoading=true;
  bool errorFromServer=false;
  late Lottery lottery;
  late TypeOfLottery typeOfLottery;
  List<Winner> winners=[];
  GlobalKey<FormState> _keyForm=new GlobalKey<FormState>();
  //List<Gift> gifts;

  int count=0;

  @override
  void initState() {
    super.initState();
    lottery=widget.lottery;
    typeOfLottery=widget.typeOfLottery;
    getBaseDataFromSever();

  }

  getBaseDataFromSever() async {
    try{
      winners=await LotteryModel().getWinner(lottery.id);
      setState(() {
        //gifts=response;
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
          /*color: Colors.white, *///change your color here
        ),
        title: Text("جزییات قرعه کشی",style: TextStyle(fontFamily: "Yekan"),),
        centerTitle: true,
      ),
      body:onLoading ? Center(child: CircularProgressIndicator()) : errorFromServer ? Center(child: Text("خطا در دریافت اطلاعات"),)  : SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Card(
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Row(
                      children: [
                        Expanded(child: Text(lottery.title,style: TextStyle(fontWeight: FontWeight.bold),)),
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    child: Row(
                      children: [
                        Expanded(child: Text(lottery.appDescription))
                      ],
                    ),
                  ),
                  if(typeOfLottery==TypeOfLottery.Active)...[
                    Padding(
                      padding: const EdgeInsets.only(top: 32,right: 8,left: 8,bottom: 8),
                      child:Row(
                        children: [
                          Expanded(
                            child: SizedBox(
                              height: 50,
                              child: RaisedButton(
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                color: Color(0xff000066),
                                child: Text("شرکت در قرعه کشی",style: TextStyle(fontSize: 18,color: Colors.white)),
                                onPressed: () async {
                                  showDialogForResult(lottery);
                                },
                              ),
                            ),
                          )
                        ],
                      ),
                    ),
                  ]else...[
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Text("برندگان"),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: ListView.builder(
                          shrinkWrap: true,
                          itemCount: winners.length,
                          itemBuilder: (context,index){
                            return Text(winners[index].name! + " " + winners[index].family!);
                          }),
                    )
                  ]
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  showDialogForResult(Lottery lottery) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        // return object of type Dialog
        return AlertDialog(
          content: new Text("آیا از کسر " + lottery.score.toString() +" امتیاز برای قرعه کشی موافقید "),
          actions: <Widget>[
            // usually buttons at the bottom of the dialog
            new FlatButton(
              child: new Text("نه بابا"),
              onPressed: () {
                Navigator.of(context).pop();
              },
            ),
            new FlatButton(
              child: new Text("بله موافقم"),
              onPressed: () {
                goToLottery(lottery);
                Navigator.of(context).pop();
              },
            ),
          ],
        );
      },
    );
  }

  goToLottery(Lottery lottery) async {
    Progressbar progressbar=new Progressbar(context: context);
    progressbar.onLoading();
    var result=await LotteryModel().participate(lottery.id);
    progressbar.dismiss();

    if(result!=null){
      if(result.isSucceed!){
        var userBaseInfo=Provider.of<MainModel>(context,listen: false).userBaseInfo;
        var score=userBaseInfo!.score!;
        userBaseInfo.score=score-lottery.score.toInt();
        Provider.of<MainModel>(context,listen: false).updateUserBaseInfo(userBaseInfo);
      }
      showDialogForParticipateResult(result);
    }

  }

  showDialogForParticipateResult(ResultStatus resultStatus) {
    showDialog(
      context: context,
      builder: (BuildContext contextDialog) {
        return AlertDialog(
          content: new Text(resultStatus.message!),
          actions: <Widget>[
            new FlatButton(
              child: new Text("متوجه شدم"),
              onPressed: () {
                Navigator.of(context).pop();
              },
            ),
          ],
        );
      },
    );
  }

}
