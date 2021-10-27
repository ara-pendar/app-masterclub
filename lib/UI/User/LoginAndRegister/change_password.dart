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


class ChangePasswordPage extends StatefulWidget {
  @override
  _ChangePasswordPageState createState() => _ChangePasswordPageState();
}

class _ChangePasswordPageState extends State<ChangePasswordPage> {

  GlobalKey<FormState> _keyForm=new GlobalKey();
  late String oldPassword;
  late String newPassword;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Form(
          key:_keyForm ,
          child: Stack(
            children: [
              Container(height: 600,),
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
                                  obscureText: true,
                                  validator: (value){
                                    if(value==null || value.isEmpty)
                                      return "لطفا رمز عبور را وارد نمایید";

                                    return null;
                                  },
                                  onChanged: (value){
                                    oldPassword=value;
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
                                      labelText: "رمز عبور قبلی",
                                      fillColor: Colors.transparent),
                                ),
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.only(top: 32,right: 8,left: 8),
                              child: Theme(
                                data:Theme.of(context).copyWith(accentColor: Colors.white),
                                child: TextFormField(
                                 obscureText: true,
                                  validator: (value){
                                    if(value==null || value.isEmpty)
                                      return "لطفا رمز عبور جدید خود را وارد نمایید";

                                    return null;
                                  },
                                  onChanged: (value){
                                    newPassword=value;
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
                                      labelText: "رمز عبور جدید",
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
                                        child: Text("بازیابی رمز عبور",style: TextStyle(fontSize: 18)),
                                        onPressed: () async {
                                          if(_keyForm.currentState!.validate()){
                                            Progressbar progressbar=new Progressbar(context:context );
                                            progressbar.onLoading();
                                            var result=await UserModel().changePassword(oldPassword:oldPassword,newPassword: newPassword);
                                            progressbar.dismiss();

                                            if(result){
                                              Navigator.pop(context);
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
                              padding: const EdgeInsets.only(top: 36,right: 8,left: 8),
                              child:Align(
                                alignment:Alignment.centerLeft,
                                child: SizedBox(
                                  height: 50,
                                  width: 140,
                                  child: RaisedButton(
                                    color: Colors.white.withOpacity(0.9),
                                    onPressed: () async {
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
