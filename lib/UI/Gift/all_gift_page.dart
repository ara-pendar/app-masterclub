import 'package:cached_network_image/cached_network_image.dart';
import 'package:club_customer/Classes/gift.dart';
import 'package:club_customer/Model/gift_model.dart';
import 'package:flutter/material.dart';

class AllGiftsPage extends StatefulWidget {
  @override
  _AllGiftsPageState createState() => _AllGiftsPageState();
}

class _AllGiftsPageState extends State<AllGiftsPage> {
  bool onLoading = true;
  bool errorFromServer = false;
  List<Gift> gifts = [];

  int count = 0;

  @override
  void initState() {
    super.initState();
    getBaseDataFromSever();
  }

  getBaseDataFromSever() async {
    try {
      var response = await GiftModel().getAllGift(count: count);
      setState(() {
        gifts = response;
        onLoading = false;
        errorFromServer = false;
      });
    } catch (error) {
      setState(() {
        errorFromServer = true;
        onLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "کل جوایز",
          style: TextStyle(fontFamily: "Yekan"),
        ),
        centerTitle: true,
      ),
      body: onLoading
          ? Center(child: CircularProgressIndicator())
          : errorFromServer
              ? Center(
                  child: Text("خطا در دریافت اطلاعات"),
                )
              : gifts.length == 0
                  ? Center(
                      child: Text("جایزه ای تعریف نشده"),
                    )
                  : ListView.builder(
                      itemCount: gifts.length,
                      itemBuilder: (context, index) {
                        return Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Card(
                            child: Column(
                              children: [
                                ListTile(
                                  leading: Image.asset(
                                    "assets/images/gift_icon.png",
                                    width: 30,
                                    height: 30,
                                  ),
                                  title: Text(gifts[index].title!),
                                ),
                                Divider(),
                                Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: Row(
                                    children: [
                                      Expanded(
                                          child: Row(
                                        children: [Text(" امتیاز مورد نیاز " + gifts[index].score.toStringAsFixed(0))],
                                      )),
                                      Expanded(
                                          child: Row(
                                        mainAxisAlignment: MainAxisAlignment.center,
                                        children: [
                                          if (gifts[index].isCash) ...[Text("نوع نقدی")] else ...[Text("نوع غیرنقدی")],
                                        ],
                                      ))
                                    ],
                                  ),
                                )
                              ],
                            ),
                          ),
                        );
                      }),
    );
  }
}
