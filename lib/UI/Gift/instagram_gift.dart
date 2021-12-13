import 'package:club_customer/Component/progressbar.dart';
import 'package:club_customer/Model/lottery_model.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:url_launcher/url_launcher.dart';

class InstagramGift extends StatefulWidget {
  const InstagramGift({Key? key}) : super(key: key);

  @override
  _InstagramGiftState createState() => _InstagramGiftState();
}

class _InstagramGiftState extends State<InstagramGift> {
  var textEditController = TextEditingController();
  GlobalKey<FormState> _keyForm = new GlobalKey();
  String? instaCode;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        iconTheme: IconThemeData(
          /*color: Colors.white,*/ //change your color here
        ),
        title: Text(
          "ثبت اکانت اینستاگرام",
          style: TextStyle(fontFamily: "Yekan"),
        ),
        centerTitle: true,
      ),
      body: Form(
        key: _keyForm,
        child: Column(
          children: [
            Padding(padding: const EdgeInsets.all(8.0),
              child: Row(
                children: [
                  Expanded(child: Text("با فالو کردن این اکانت اینستاگرام امتیاز برای خود دریافت کنید")),
                ],
              ),
            ),
            Padding(padding: const EdgeInsets.all(8.0),
              child: ElevatedButton(onPressed: () async {
                var url = 'https://www.instagram.com/master__part/';
                if (await canLaunch(url)) {
                  await launch(url);
                } else {
                  Fluttertoast.showToast(msg: "خطا در باز کردن مرورگر");
                }
              },
              child:Text("رفتن به اینستاگرام"),),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: TextFormField(
                controller: textEditController,
                validator: (value){
                  if(value==null || value.isEmpty){
                    return "ایدی را وارد نمایید";
                  }
                  return null;
                },
                onChanged: (value){
                  print(value);
                  instaCode=value;
                },
                decoration: new InputDecoration(
                    border: new OutlineInputBorder(
                      borderRadius: const BorderRadius.all(
                        const Radius.circular(10.0),
                      ),
                      borderSide:  BorderSide(color: Colors.white),
                    ),
                    filled: true,
                    labelText: "ایدی اینستاگرام" ,
                    labelStyle: new TextStyle(color: Colors.grey),
                    fillColor: Colors.transparent),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(top: 16, right: 8, left: 8),
              child: Row(
                children: [
                  Expanded(
                    child: SizedBox(
                      height: 50,
                      child: RaisedButton(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                        color: Color(0xFFe8ec7b),
                        child: Text("ثبت اکانت ایسنتاگرام", style: TextStyle(fontSize: 18)),
                        onPressed: () async {
                          if (_keyForm.currentState!.validate()) {
                            Progressbar progressbar = new Progressbar(context: context);
                            progressbar.onLoading();
                            var result = await LotteryModel().registerInstagram(instaCode!);
                            progressbar.dismiss();
                            if (result ==true) {
                                Fluttertoast.showToast(msg: "امتیاز شما بعد از بررسی اکانت تعلق خواهد گرفت");
                            }
                          }
                        },
                      ),
                    ),
                  )
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
