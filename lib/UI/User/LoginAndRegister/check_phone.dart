import 'package:club_customer/Component/progressbar.dart';
import 'package:club_customer/Model/main_model.dart';
import 'package:club_customer/Model/user_model.dart';
import 'package:club_customer/UI/MainLayout/main_layout.dart';
import 'package:club_customer/UI/User/LoginAndRegister/check_code.dart';
import 'package:club_customer/UI/User/LoginAndRegister/register_page.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:provider/provider.dart';


class CheckPhonePage extends StatefulWidget {
  @override
  _CheckPhonePageState createState() => _CheckPhonePageState();
}

class _CheckPhonePageState extends State<CheckPhonePage> {

  GlobalKey<FormState> _keyForm=new GlobalKey();
  late String phone;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Form(
          key:_keyForm ,
          child: Stack(
            children: [
              Container(height: 550,),
              Container(
                height: 330,
                decoration: BoxDecoration(
                    image: DecorationImage(
                        image:AssetImage("assets/images/entrance_banner.png"),
                        fit:BoxFit.cover
                    )
                ),
              ),
              Positioned.fill(
                  top: 200,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16,vertical: 16),
                    child: Container(
                      height: 500,
                      decoration: BoxDecoration(
                          boxShadow: [
                            BoxShadow(
                              color: Colors.grey.withOpacity(0.3),
                              spreadRadius: 1,
                              blurRadius: 1,
                              offset: Offset(0, 1), // changes position of shadow
                            ),
                          ],
                          color: Colors.white.withOpacity(.85),
                          borderRadius: BorderRadius.all(Radius.circular(16))
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Padding(
                              padding: const EdgeInsets.only(top: 32,right: 8,left: 8),
                              child: Theme(
                                data:Theme.of(context).copyWith(accentColor: Colors.white),
                                child: TextFormField(
                                  keyboardType:TextInputType.number,
                                  validator: (value){
                                    if(value==null || value.isEmpty)
                                      return "لطفا شماره همراه خود را وارد نمایید";

                                    if(value.length!=11 && value.substring(0,2)!="09")
                                      return "شماره همراه اشتباه می باشد";

                                    return null;
                                  },
                                  onChanged: (value){
                                    phone=value;
                                  },
                                  decoration: new InputDecoration(
                                      border: new OutlineInputBorder(
                                        borderRadius: const BorderRadius.all(
                                          const Radius.circular(10.0),
                                        ),
                                        borderSide:  BorderSide(color: Colors.white),
                                      ),

                                      filled: true,
                                      labelStyle: new TextStyle(color: Colors.grey),
                                      labelText: "شماره همراه",
                                      fillColor: Colors.transparent),
                                ),
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.only(top: 16,right: 8,left: 8),
                              child:Row(
                                children: [
                                  Expanded(
                                    child: SizedBox(
                                      height: 50,
                                      child: RaisedButton(
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(10),
                                        ),
                                        color: Color(0xFFe8ec7b),
                                        child: Text("ثبت نام",style: TextStyle(fontSize: 18)),
                                        onPressed: () async {
                                          if(_keyForm.currentState!.validate()){
                                            Progressbar progressbar=new Progressbar(context:context );
                                            progressbar.onLoading();
                                            var result=await UserModel().validateMobile(mobile:phone);
                                            progressbar.dismiss();
                                            if(result){
                                              Navigator.push(context, MaterialPageRoute(builder: (context)=>CheckCodePage(mobile: phone,)));
                                            }
                                          }
                                        },
                                      ),
                                    ),
                                  )
                                ],
                              ),
                            ),
                            /*Padding(
                              padding: const EdgeInsets.only(top: 32,right: 8,left: 8),
                              child:Column(
                                children: [
                                  Center(child: Text("رمز خود را فراموش کردم",style: TextStyle(color: Color(0xff4d5bb6)),))
                                ],
                              ),
                            ),*/
                            Padding(
                              padding: const EdgeInsets.only(top: 36,right: 8,left: 8),
                              child:Align(
                                alignment:Alignment.centerLeft,
                                child: SizedBox(
                                  height: 50,
                                  width: 140,
                                  child: RaisedButton(
                                    color: Colors.white.withOpacity(0.9),
                                    onPressed: () async {
                                      /*Progressbar progressbar=new Progressbar(context: context);
                                      progressbar.onLoading();
                                      var result=await UserModel().getAllStatesAndShopType();
                                      progressbar.dismiss();
                                      if(result!=null){
                                        return Navigator.push(
                                            context, MaterialPageRoute(builder: (context) =>CheckPhonePage(stateShopType: result,)));
                                      }*/

                                      Navigator.pop(context);
                                    },
                                    child: Text("ورود"),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(10.0),
                                      side: BorderSide(color: Color(0xfff37021)),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ))
            ],
          ),
        ),
      ),
    );
  }

}
