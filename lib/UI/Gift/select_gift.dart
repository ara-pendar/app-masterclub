import 'package:cached_network_image/cached_network_image.dart';
import 'package:club_customer/Classes/gift.dart';
import 'package:club_customer/Model/gift_model.dart';
import 'package:club_customer/UI/Gift/show_gift_detail.dart';
import 'package:flutter/material.dart';

class SelectGiftPage extends StatefulWidget {
  @override
  _SelectGiftPageState createState() => _SelectGiftPageState();
}

class _SelectGiftPageState extends State<SelectGiftPage> {

  bool onLoading=true;
  bool errorFromServer=false;
  List<Gift> gifts;

  num count=0;

  @override
  void initState() {
    super.initState();
    getBaseDataFromSever();
  }


  getBaseDataFromSever() async {
    try{
      var response=await GiftModel().getPossibleGift(count: count);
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
        title: Text("انتخاب جایزه",style: TextStyle(fontFamily: "Yekan",color: Colors.white),),
        centerTitle: true,
      ),
      body:
      onLoading ? Center(child: CircularProgressIndicator()) : errorFromServer ? Center(child: Text("خطا در دریافت اطلاعات"),) : gifts.length==0 ?  Center(child: Text("جایزه ای تعریف نشده"),):
      ListView.builder(
          itemCount: gifts.length,
          itemBuilder:(context,index){
            return Padding(
              padding: const EdgeInsets.all(8.0),
              child: GestureDetector(
                onTap: (){
                    Navigator.push(context, MaterialPageRoute(builder: (context)=>ShowGiftDetail(gift: gifts[index],)));
                },
                child: Card(
                  child: ListTile(
                    leading: CachedNetworkImage(
                      imageUrl:gifts[index].iconUrl,
                      placeholder: (context, url) => CircularProgressIndicator(),
                      errorWidget:(context, url, error) => Image.asset("assets/images/gift_icon.png"),
                    ),
                    title: Text(gifts[index].title),
                    subtitle:Text(" امتیاز "+gifts[index].score.toString()),
                  ),
                ),
              ),
            );
          }),
    );
  }
}
