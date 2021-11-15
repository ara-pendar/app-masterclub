import 'package:club_customer/Classes/result_status.dart';
import 'package:club_customer/Component/progressbar.dart';
import 'package:club_customer/Model/user_model.dart';
import 'package:club_customer/UI/NewCard/qr_code_page.dart';
import 'package:flutter/material.dart';
import 'package:persian/persian.dart';

class NewCardPage extends StatefulWidget {
  @override
  _NewCardPageState createState() => _NewCardPageState();
}

class _NewCardPageState extends State<NewCardPage> {

  ShopStatus shopStatus=ShopStatus.FromAgent;
  GlobalKey<FormState> _keyForm=new GlobalKey<FormState>();
  late String nameSeller;
  late String code;

  var textEditController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:AppBar(
        iconTheme: IconThemeData(
         // color: Colors.white, //change your color here
        ),
        title: Text("ثبت کارت جدید",style: TextStyle(fontFamily: "Yekan"),),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Form(
          key: _keyForm,
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Row(
                  children: [
                    Text("نوع خرید",style: TextStyle(fontSize: 18,fontWeight: FontWeight.bold),),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Row(
                  children: [
                    Expanded(
                      child: Row(
                        children: [
                          Radio(
                            value: ShopStatus.FromAgent,
                            groupValue: shopStatus,
                            onChanged: (ShopStatus? value) {
                              setState(() {
                                shopStatus = value??ShopStatus.FromAgent;
                              });
                            },
                          ),
                          Text("مستقیم از نماینده"),
                        ],
                      ),
                    ),
                    Expanded(
                      child: Row(
                        children: [
                          Radio(
                            value: ShopStatus.Indirect,
                            groupValue: shopStatus,
                            onChanged: (ShopStatus? value) {
                              setState(() {
                                shopStatus = value??ShopStatus.FromAgent;
                              });
                            },
                          ),
                          Text("غیرمستقیم"),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: TextFormField(
                  validator: (value){
                    if( value==null || value.isEmpty){
                      if(shopStatus==ShopStatus.FromAgent){
                        return "نام نماینده را وارد نمایید";
                      }else{
                        return "نام فروشنده را وارد نمایید";
                      }
                    }

                    return null;
                  },
                  onChanged: (value){
                    nameSeller=value;
                  },
                  decoration: new InputDecoration(
                      border: new OutlineInputBorder(
                        borderRadius: const BorderRadius.all(
                          const Radius.circular(10.0),
                        ),
                        borderSide:  BorderSide(color: Colors.white),
                      ),
                      filled: true,
                      labelText: shopStatus==ShopStatus.FromAgent ? "نام نماینده" : "نام فروشنده" ,
                      labelStyle: new TextStyle(color: Colors.grey),
                      fillColor: Colors.transparent),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: TextFormField(
                  controller: textEditController,
                  validator: (value){
                    if(value==null || value.isEmpty){
                      return "شماره کارت را وارد نمایید";
                    }

                    return null;
                  },
                  onChanged: (value){
                    print(value);
                    code=value;
                  },
                  decoration: new InputDecoration(
                      border: new OutlineInputBorder(
                        borderRadius: const BorderRadius.all(
                          const Radius.circular(10.0),
                        ),
                        borderSide:  BorderSide(color: Colors.white),
                      ),
                      filled: true,
                      labelText: "شماره کارت" ,
                      labelStyle: new TextStyle(color: Colors.grey),
                      fillColor: Colors.transparent),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: InkWell(
                  onTap: () async {
                    var result=await Navigator.push(context, MaterialPageRoute(builder: (context)=>QrCodePage()));
                    if(result!=null){
                      code=result;
                      textEditController.text=result;
                    }
                  },
                  child:ListTile(
                    leading:Icon(Icons.qr_code),
                    title:  Row(
                      children: [
                        Text("اسکن ",style: TextStyle(fontSize: 18),),
                        Text("QR",style: TextStyle(fontSize: 18),),
                      ],
                    ),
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
                          child: Text("ثبت کارت جدید",style: TextStyle(fontSize: 18)),
                          onPressed: () async {
                            if(_keyForm.currentState!.validate()){
                               Progressbar progressbar=new Progressbar(context:context );
                              progressbar.onLoading();
                              var result=await UserModel().addNewCard(context: context,sellerName: nameSeller,
                                  code: code.withEnglishNumbers(),
                                  hasBuyDirectly: shopStatus==ShopStatus.FromAgent ? true : false);
                              progressbar.dismiss();
                              if(result!=null){
                                showAlertForResult(result);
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
      ),
    );
  }

  showAlertForResult(ResultStatus resultStatus) async {
    textEditController.text="";
    return showDialog(
        context: context,
        builder: (context) {
          return AlertDialog(
            title: Center(child: Text('نتیجه ثبت کارت', style: TextStyle(
                fontSize: 16
            ),),),
            content: Text(resultStatus.message!),
            actions: [
              GestureDetector(
                onTap: (){
                  Navigator.pop(context);
                },
                child: Text("متوجه شدم"),
              )
            ],
          );
        });
  }

}

enum ShopStatus { FromAgent, Indirect}
