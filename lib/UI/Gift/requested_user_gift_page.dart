import 'package:cached_network_image/cached_network_image.dart';
import 'package:club_customer/Classes/gift.dart';
import 'package:club_customer/Classes/user_requested_gift.dart';
import 'package:club_customer/Model/gift_model.dart';
import 'package:club_customer/UI/Gift/show_gift_detail.dart';
import 'package:flutter/material.dart';


class RequestedUserGiftPage extends StatefulWidget {
  @override
  _RequestedUserGiftPageState createState() => _RequestedUserGiftPageState();
}

class _RequestedUserGiftPageState extends State<RequestedUserGiftPage> {


  bool onLoading=true;
  bool errorFromServer=false;
  List<UserRequestedGift> gifts;

  num count=0;

  @override
  void initState() {
    super.initState();
    getBaseDataFromSever();
  }


  getBaseDataFromSever() async {
    try{
      var response=await GiftModel().getUserGift(count: count);
      setState(() {
        gifts=response;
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
      appBar:AppBar(
        iconTheme: IconThemeData(
          color: Colors.white, //change your color here
        ),
        title: Text("جوایز درخواستی",style: TextStyle(fontFamily: "Yekan",color: Colors.white),),
        centerTitle: true,
      ),
      body:
      onLoading ? Center(child: CircularProgressIndicator()) : errorFromServer ? Center(child: Text("خطا در دریافت اطلاعات"),) : gifts.length==0 ?  Center(child: Text("جایزه ای تعریف نشده"),):
      ListView.builder(
          itemCount: gifts.length,
          itemBuilder:(context,index){
            return Padding(
              padding: const EdgeInsets.all(8.0),
              child: Card(
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Row(
                          children: [
                            Icon(Icons.card_giftcard,color: Colors.red,),
                            SizedBox(width: 20,),
                            Expanded(child: Text(gifts[index].gift.title,style: TextStyle(fontSize: 18),)),
                          ],
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Visibility(
                          visible: gifts[index].gift.isCash ,
                          child: Row(
                            children: [
                              Expanded(child: Text("مبلغ")),
                              Expanded(child: Text(gifts[index].price)),
                            ],
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Row(
                          children: [
                            Expanded(child: Text("شماره تراکنش")),
                            Expanded(child: gifts[index].isSend ? Text("ارسال شده"): Text("در حال بررسی")),
                          ],
                        ),
                      ),
                      if(gifts[index].gift.isCash)...[
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Row(
                            children: [
                              Expanded(child: Text("شماره تراکنش")),
                              Expanded(child: Text(gifts[index].transactionNumber)),
                            ],
                          ),
                        ),
                        Divider(),
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Row(
                            children: [
                              Expanded(child: Text("تاریخ واریز")),
                              Expanded(child: Text(gifts[index].payOffDateShamsi)),
                            ],
                          ),
                        ),
                      ]else...[
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Row(
                            children: [
                              Expanded(child: Text("شماره مرسوله")),
                              Expanded(child: Text(gifts[index].exportNumber)),
                            ],
                          ),
                        ),
                        Divider(),
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Row(
                            children: [
                              Expanded(child: Text("تاریخ ارسال")),
                              Expanded(child: Text(gifts[index].exportDateShamsi)),
                            ],
                          ),
                        ),
                      ],
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Row(
                          children: [
                            Expanded(child: Text("تاریخ درخواست")),
                            Expanded(child: Text(gifts[index].requestDateShamsi)),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          }),
    );
  }
}
