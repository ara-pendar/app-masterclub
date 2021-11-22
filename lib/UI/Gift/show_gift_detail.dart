import 'package:club_customer/Classes/gift.dart';
import 'package:club_customer/Component/progressbar.dart';
import 'package:club_customer/Database/Classes/user_db.dart';
import 'package:club_customer/Database/LocalDatabase.dart';
import 'package:club_customer/Model/gift_model.dart';
import 'package:club_customer/Model/main_model.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class ShowGiftDetail extends StatefulWidget {
  final Gift gift;
  const ShowGiftDetail({Key? key,required this.gift}) : super(key: key);
  @override
  _ShowGiftDetailState createState() => _ShowGiftDetailState();
}

class _ShowGiftDetailState extends State<ShowGiftDetail> {

  bool readyForView=false;
  var db=LocalDatabase.db;
  late UserDb user;


  @override
  void initState() {
    super.initState();
    getUserData();
  }


  getUserData() async {
    var userCheck=await db.getData(tableName: UserDb.dbTableName);
    user=UserDb.mapFromDb(Map<String,dynamic>.from(userCheck[0]));
    setState(() {
      readyForView=true;
    });
  }

  @override
  Widget build(BuildContext context) {

    if(!readyForView)
      return Container();

    return Scaffold(
      appBar:AppBar(
        iconTheme: IconThemeData(
          /*color: Colors.white,*/ //change your color here
        ),
        title: Text("انتخاب جایزه",style: TextStyle(fontFamily: "Yekan"),),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              child: Card(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child:Row(
                        children: [
                          Icon(Icons.card_giftcard,color: Colors.red,),
                          Text(widget.gift.title!),

                        ],
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Wrap(
                        children: [
                          Text( " توضیحات " + widget.gift.description!=null ? widget.gift.description : "" )
                        ],
                      ),
                    ),
                    Divider(),
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Text(" شهر: " + user.userCityName!),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Text(" آدرس: " + user.userBranchAddress!),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Text(" تلفن: " + user.userMobile!),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Wrap(
                        children: [
                          Text("در صورت مغایرت اطلاعات فوق به قسمت پروفایل  رفته و اطلاعات خود را تصحیح نمایید.")
                        ],
                      ),
                    )
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Row(
                children: [
                  Expanded(child:SizedBox(width: 1,)),
                  Expanded(
                    flex: 2,
                    child: SizedBox(
                      height: 40,
                      child: RaisedButton(onPressed: () async {
                        Progressbar progressbar=new Progressbar(context: context);
                        progressbar.onLoading();
                        var result=await GiftModel().checkGift(widget.gift.id);
                        progressbar.dismiss();
                        if(result!=null){

                          var userBaseInfo =Provider.of<MainModel>(context,listen: false).userBaseInfo!;
                          userBaseInfo.score=userBaseInfo.score! - widget.gift.score.toInt();
                          Provider.of<MainModel>(context,listen: false).updateUserBaseInfo(userBaseInfo);

                          showDialogForResult(result);
                        }
                      },child: Text("انتخاب جایزه",style: TextStyle(color: Colors.white),),
                        color: Colors.red,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10.0),
                        ),),
                    ),
                  ),
                  Expanded(child:SizedBox(width: 1,)),
                ],
              ),
            )
          ],
        ),
      ),
    ) ;
  }

  showDialogForResult(ResultValue resultValue) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        // return object of type Dialog
        return AlertDialog(
          title: new Text("نتیجه ثبت درخواست جایزه"),
          content: new Text(resultValue.message!),
          actions: <Widget>[
            // usually buttons at the bottom of the dialog
            new FlatButton(
              child: new Text("خوب"),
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
