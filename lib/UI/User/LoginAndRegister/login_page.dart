import 'package:club_customer/Component/progressbar.dart';
import 'package:club_customer/Model/main_model.dart';
import 'package:club_customer/Model/user_model.dart';
import 'package:club_customer/UI/MainLayout/main_layout.dart';
import 'package:club_customer/UI/User/LoginAndRegister/check_phone.dart';
import 'package:club_customer/UI/User/LoginAndRegister/forget_password.dart';
import 'package:club_customer/UI/User/LoginAndRegister/register_page.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:provider/provider.dart';
import 'package:persian/persian.dart';

class LoginPage extends StatefulWidget {
  @override
  _LoginPageState createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {

  GlobalKey<FormState> _keyForm=new GlobalKey();
  String? username, password;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Form(
          key:_keyForm ,
          child: Stack(
            children: [
              Container(height: 750,),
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
                              padding: const EdgeInsets.symmetric(horizontal: 16,vertical: 16),
                              child: Text("خوش آمدید",style: TextStyle(fontWeight: FontWeight.bold,fontSize: 18),),
                            ),
                            Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Text("برای ورود به حساب کاربری خود لطفا وارد شوید",style: TextStyle(),),
                            ),
                            Padding(
                              padding: const EdgeInsets.only(top: 32,right: 8,left: 8),
                              child: Theme(
                                data:Theme.of(context).copyWith(accentColor: Colors.white),
                                child: TextFormField(
                                  validator: (value){
                                    if(value==null || value.isEmpty)
                                      return "لطفا نام کاربری را وارد نمایید";

                                    return null;
                                  },
                                  onChanged: (value){
                                    username=value;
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
                                      labelText: "نام کاربری",
                                      fillColor: Colors.transparent),
                                ),
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.only(top: 16,right: 8,left: 8),
                              child: Theme(
                                data:Theme.of(context).copyWith(accentColor: Colors.white),
                                child: TextFormField(
                                  validator: (value){
                                    if(value==null || value.isEmpty)
                                      return "لطفا رمز کاربری را وارد نمایید";

                                    return null;
                                  },
                                  onChanged: (value){
                                    password=value;
                                  },
                                  obscureText: true,
                                  decoration: new InputDecoration(
                                      border: new OutlineInputBorder(
                                        borderRadius: const BorderRadius.all(
                                          const Radius.circular(10.0),
                                        ),
                                        borderSide:  BorderSide(color: Colors.white),
                                      ),
                                      filled: true,
                                      labelText: "رمز عبور" ,
                                      labelStyle: new TextStyle(color: Colors.grey),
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
                                        child: Text("ورود",style: TextStyle(fontSize: 18)),
                                        onPressed: () async {
                                          if(_keyForm.currentState!.validate()){

                                            Progressbar progressbar=new Progressbar(context:context );
                                            progressbar.onLoading();
                                            var result=await UserModel()
                                                .login(username: username!.withEnglishNumbers(),password: password!.withEnglishNumbers());
                                            progressbar.dismiss();
                                            if(result!=null){
                                              Fluttertoast.showToast(msg: "ورود با موفقیت!",gravity: ToastGravity.CENTER);
                                              await Provider.of<MainModel>(context,listen: false).setUserData();
                                              Provider.of<MainModel>(context,listen: false).updateUserBaseInfo(result);
                                              Navigator.pushReplacement(
                                                  context, MaterialPageRoute(builder: (context) => MainLayout()));
                                              return;
                                            }
                                          }
                                        },
                                      ),
                                    ),
                                  )
                                ],
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.only(top: 32,right: 8,left: 8),
                              child:Column(
                                children: [
                                  Center(child: GestureDetector(
                                      onTap: (){
                                        Navigator.push(context, MaterialPageRoute(builder: (context)=>ForgetPasswordPage()));
                                      },
                                      child: Text("رمز خود را فراموش کردم",style: TextStyle(color: Color(0xff4d5bb6)),)))
                                ],
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.only(top: 36,right: 8,left: 8),
                              child:Align(
                                alignment:Alignment.centerLeft,
                                child: SizedBox(
                                  height: 50,
                                  width: 140,
                                  child: RaisedButton(
                                    color: Colors.white.withOpacity(0.9),
                                    onPressed: () {
                                     Navigator.push(context, MaterialPageRoute(builder: (context)=>CheckPhonePage()));
                                    },
                                    child: Text("ثبت نام"),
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
