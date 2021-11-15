import 'dart:convert';
import 'package:club_customer/Classes/encyclopedia.dart';
import 'package:club_customer/Component/image_slider.dart';
import 'package:club_customer/Model/main_model.dart';
import 'package:club_customer/Model/user_model.dart';
import 'package:club_customer/UI/Gift/gift_landing_page.dart';
import 'package:club_customer/UI/HistoryUserScore/history_user_score_page.dart';
import 'package:club_customer/UI/Lottery/lottery_page.dart';
import 'package:club_customer/UI/NewCard/new_card_page.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'drawer.dart';

class MainPage extends StatefulWidget {
  @override
  _MainPageState createState() => _MainPageState();
}

class _MainPageState extends State<MainPage>{

  GlobalKey<ScaffoldState> _scaffoldKey=new GlobalKey<ScaffoldState>();
  List<Encyclopedia> sliders=[];

  @override
  void initState() {
    super.initState();
    getEncyclopediaWithImage();
  }

  getEncyclopediaWithImage() async {
    var result=await UserModel().getEncyclopediaForSlider();
    if(result!=null && result.length>0){
      setState(() {
        sliders=result;
      });
    }

  }

  @override
  setState(fn) {
    if(mounted)
      super.setState(fn);
  }

  @override
  Widget build(BuildContext context) {

    var userBaseInfo=Provider.of<MainModel>(context).userBaseInfo;

    return Scaffold(
      key: _scaffoldKey,
      drawer: Drawer(
          child: DrawerWidget()
      ),
      appBar: AppBar(
        iconTheme: IconThemeData(color: Colors.black),
        elevation: 1,
        backgroundColor: Colors.white,
        title: Row(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            Image.asset("assets/images/icon.png",width: 50,height: 50,),
          ],
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if(sliders.length==0)...[
              Stack(
                children: <Widget>[
                  Container(height: 350,),
                  Container(
                    decoration: BoxDecoration(
                        boxShadow: [
                          BoxShadow(
                            color: Colors.grey.withOpacity(0.3),
                            spreadRadius: 1,
                            blurRadius: 1,
                            offset: Offset(0, 1), // changes position of shadow
                          ),
                        ],
                        borderRadius: BorderRadius.only(
                            bottomLeft: Radius.circular(18),
                            bottomRight: Radius.circular(18)
                        ),
                        image: DecorationImage(
                            image: AssetImage("assets/images/background.png"),
                            fit: BoxFit.fitHeight
                        )
                    ),
                    height: 200,
                  ),
                  Positioned(
                    top: 170,
                    left: 0,
                    right: 0,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Expanded(
                            child: Container(
                              height: 150,
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.all(Radius.circular(15)),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.grey.withOpacity(0.5),
                                    spreadRadius: 1,
                                    blurRadius: 1,
                                    offset: Offset(0, 1), // changes position of shadow
                                  ),
                                ],
                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  InkWell(
                                    onTap: (){
                                      //Navigator.push(context, MaterialPageRoute(builder: (context)=>GiftLandingPage()));
                                    },
                                    child: Stack(
                                      children: [
                                        Container(height: 120,),
                                        Positioned(
                                          top:50 ,
                                          left: 0,
                                          right: 0,
                                          child:Container(
                                            height: 60,
                                            width: 80,
                                            child:Container(
                                              decoration: BoxDecoration(
                                                boxShadow: [
                                                  BoxShadow(
                                                    color: Colors.grey.withOpacity(0.5),
                                                    spreadRadius: 1,
                                                    blurRadius: 1,
                                                    offset: Offset(0, 1), // changes position of shadow
                                                  ),
                                                ],
                                                color: Colors.white,
                                                borderRadius: BorderRadius.only(
                                                  bottomRight: Radius.circular(15),
                                                  bottomLeft: Radius.circular(15),
                                                ),
                                              ),
                                              child: Padding(
                                                padding: const EdgeInsets.only(top:15),
                                                child: Column(
                                                  crossAxisAlignment: CrossAxisAlignment.center,
                                                  children: [
                                                    Row(
                                                      mainAxisAlignment: MainAxisAlignment.center,
                                                      children: [
                                                        Text("امتیاز فعال",style: TextStyle(fontSize: 12),),
                                                      ],
                                                    ),
                                                    Padding(
                                                      padding: const EdgeInsets.only(top:4.0),
                                                      child: Row(
                                                        mainAxisAlignment: MainAxisAlignment.center,
                                                        children: [
                                                          Expanded(child: Text(userBaseInfo?.score.toString()??"",
                                                            style: TextStyle(fontSize: 14,),textAlign: TextAlign.center,)),
                                                        ],
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            ),
                                          ) ,
                                        ),
                                        Container(
                                          height: 60,
                                          width: 90,
                                          child:Container(
                                            decoration: BoxDecoration(
                                              color: Color(0xFFe8ec7b),
                                              borderRadius: BorderRadius.all(Radius.circular(15)),
                                            ),
                                            child: Icon(Icons.pie_chart,),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  SizedBox(width: 15,),
                                  InkWell(
                                    onTap: (){
                                      //Navigator.push(context, MaterialPageRoute(builder: (context)=>GiftLandingPage()));
                                    },
                                    child: Stack(
                                      children: [
                                        Container(height: 120,),
                                        Positioned(
                                          top:50 ,
                                          left: 0,
                                          right: 0,
                                          child:Container(
                                            height: 60,
                                            width: 80,
                                            child:Container(
                                              decoration: BoxDecoration(
                                                boxShadow: [
                                                  BoxShadow(
                                                    color: Colors.grey.withOpacity(0.5),
                                                    spreadRadius: 1,
                                                    blurRadius: 1,
                                                    offset: Offset(0, 1), // changes position of shadow
                                                  ),
                                                ],
                                                color: Colors.white,
                                                borderRadius: BorderRadius.only(
                                                  bottomRight: Radius.circular(15),
                                                  bottomLeft: Radius.circular(15),
                                                ),
                                              ),
                                              child: Padding(
                                                padding: const EdgeInsets.only(top:15),
                                                child: Column(
                                                  crossAxisAlignment: CrossAxisAlignment.center,
                                                  children: [
                                                    Row(
                                                      mainAxisAlignment: MainAxisAlignment.center,
                                                      children: [
                                                        Text("امتیاز کل",style: TextStyle(fontSize: 12),),
                                                      ],
                                                    ),
                                                    Padding(
                                                      padding: const EdgeInsets.only(top:4.0),
                                                      child: Row(
                                                        mainAxisAlignment: MainAxisAlignment.center,
                                                        children: [
                                                          Expanded(child: Text(userBaseInfo?.scoreTotal.toString()??"0",style: TextStyle(fontSize: 14,),textAlign: TextAlign.center,)),
                                                        ],
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            ),
                                          ) ,
                                        ),
                                        Container(
                                          height: 60,
                                          width: 90,
                                          child:Container(
                                            decoration: BoxDecoration(
                                              color: Color(0xFFe8ec7b),
                                              borderRadius: BorderRadius.all(Radius.circular(15)),
                                            ),
                                            child: Icon(Icons.bar_chart,),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  SizedBox(width: 15,),
                                  InkWell(
                                    onTap: (){
                                      //Navigator.push(context, MaterialPageRoute(builder: (context)=>GiftLandingPage()));
                                    },
                                    child: Stack(
                                      children: [
                                        Container(height: 120,),
                                        Positioned(
                                          top:50 ,
                                          left: 0,
                                          right: 0,
                                          child:Container(
                                            height: 60,
                                            width: 80,
                                            child:Container(
                                              decoration: BoxDecoration(
                                                boxShadow: [
                                                  BoxShadow(
                                                    color: Colors.grey.withOpacity(0.5),
                                                    spreadRadius: 1,
                                                    blurRadius: 1,
                                                    offset: Offset(0, 1), // changes position of shadow
                                                  ),
                                                ],
                                                color: Colors.white,
                                                borderRadius: BorderRadius.only(
                                                  bottomRight: Radius.circular(15),
                                                  bottomLeft: Radius.circular(15),
                                                ),
                                              ),
                                              child: Padding(
                                                padding: const EdgeInsets.only(top:15),
                                                child: Column(
                                                  crossAxisAlignment: CrossAxisAlignment.center,
                                                  children: [
                                                    Row(
                                                      mainAxisAlignment: MainAxisAlignment.center,
                                                      children: [
                                                        Text("کارتهای ثبت شده",style: TextStyle(fontSize: 12),),
                                                      ],
                                                    ),
                                                    Padding(
                                                      padding: const EdgeInsets.only(top:4.0),
                                                      child: Row(
                                                        mainAxisAlignment: MainAxisAlignment.center,
                                                        children: [
                                                          Expanded(child: Text(userBaseInfo?.totalRegisteredCard.toString()??"0",style: TextStyle(fontSize: 14,),textAlign: TextAlign.center,)),
                                                        ],
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            ),
                                          ) ,
                                        ),
                                        Container(
                                          height: 60,
                                          width: 90,
                                          child:Container(
                                            decoration: BoxDecoration(
                                              color: Color(0xFFe8ec7b),
                                              borderRadius: BorderRadius.all(Radius.circular(15)),
                                            ),
                                            child: Icon(Icons.credit_card,),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ) ,
                            ),
                          )
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ]else...[
              Container(
                height: 240,
                child:ImageSlider(encyclopedia: sliders,) ,
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Expanded(
                      child: Container(
                        height: 150,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.all(Radius.circular(15)),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.grey.withOpacity(0.5),
                              spreadRadius: 1,
                              blurRadius: 1,
                              offset: Offset(0, 1), // changes position of shadow
                            ),
                          ],
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            InkWell(
                              onTap: (){
                                //Navigator.push(context, MaterialPageRoute(builder: (context)=>GiftLandingPage()));
                              },
                              child: Stack(
                                children: [
                                  Container(height: 120,),
                                  Positioned(
                                    top:50 ,
                                    left: 0,
                                    right: 0,
                                    child:Container(
                                      height: 60,
                                      width: 80,
                                      child:Container(
                                        decoration: BoxDecoration(
                                          boxShadow: [
                                            BoxShadow(
                                              color: Colors.grey.withOpacity(0.5),
                                              spreadRadius: 1,
                                              blurRadius: 1,
                                              offset: Offset(0, 1), // changes position of shadow
                                            ),
                                          ],
                                          color: Colors.white,
                                          borderRadius: BorderRadius.only(
                                            bottomRight: Radius.circular(15),
                                            bottomLeft: Radius.circular(15),
                                          ),
                                        ),
                                        child: Padding(
                                          padding: const EdgeInsets.only(top:15),
                                          child: Column(
                                            crossAxisAlignment: CrossAxisAlignment.center,
                                            children: [
                                              Row(
                                                mainAxisAlignment: MainAxisAlignment.center,
                                                children: [
                                                  Text("امتیاز فعال",style: TextStyle(fontSize: 12),),
                                                ],
                                              ),
                                              Padding(
                                                padding: const EdgeInsets.only(top:4.0),
                                                child: Row(
                                                  mainAxisAlignment: MainAxisAlignment.center,
                                                  children: [
                                                    Expanded(child: Text(userBaseInfo!.score.toString(),
                                                      style: TextStyle(fontSize: 14,),textAlign: TextAlign.center,)),
                                                  ],
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                    ) ,
                                  ),
                                  Container(
                                    height: 60,
                                    width: 90,
                                    child:Container(
                                      decoration: BoxDecoration(
                                        color: Color(0xFFe8ec7b),
                                        borderRadius: BorderRadius.all(Radius.circular(15)),
                                      ),
                                      child: Icon(Icons.pie_chart,),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            SizedBox(width: 15,),
                            InkWell(
                              onTap: (){
                                //Navigator.push(context, MaterialPageRoute(builder: (context)=>GiftLandingPage()));
                              },
                              child: Stack(
                                children: [
                                  Container(height: 120,),
                                  Positioned(
                                    top:50 ,
                                    left: 0,
                                    right: 0,
                                    child:Container(
                                      height: 60,
                                      width: 80,
                                      child:Container(
                                        decoration: BoxDecoration(
                                          boxShadow: [
                                            BoxShadow(
                                              color: Colors.grey.withOpacity(0.5),
                                              spreadRadius: 1,
                                              blurRadius: 1,
                                              offset: Offset(0, 1), // changes position of shadow
                                            ),
                                          ],
                                          color: Colors.white,
                                          borderRadius: BorderRadius.only(
                                            bottomRight: Radius.circular(15),
                                            bottomLeft: Radius.circular(15),
                                          ),
                                        ),
                                        child: Padding(
                                          padding: const EdgeInsets.only(top:15),
                                          child: Column(
                                            crossAxisAlignment: CrossAxisAlignment.center,
                                            children: [
                                              Row(
                                                mainAxisAlignment: MainAxisAlignment.center,
                                                children: [
                                                  Text("امتیاز کل",style: TextStyle(fontSize: 12),),
                                                ],
                                              ),
                                              Padding(
                                                padding: const EdgeInsets.only(top:4.0),
                                                child: Row(
                                                  mainAxisAlignment: MainAxisAlignment.center,
                                                  children: [
                                                    Expanded(child: Text(userBaseInfo.scoreTotal.toString(),style: TextStyle(fontSize: 14,),textAlign: TextAlign.center,)),
                                                  ],
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                    ) ,
                                  ),
                                  Container(
                                    height: 60,
                                    width: 90,
                                    child:Container(
                                      decoration: BoxDecoration(
                                        color: Color(0xFFe8ec7b),
                                        borderRadius: BorderRadius.all(Radius.circular(15)),
                                      ),
                                      child: Icon(Icons.bar_chart,),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            SizedBox(width: 15,),
                            InkWell(
                              onTap: (){
                                //Navigator.push(context, MaterialPageRoute(builder: (context)=>GiftLandingPage()));
                              },
                              child: Stack(
                                children: [
                                  Container(height: 120,),
                                  Positioned(
                                    top:50 ,
                                    left: 0,
                                    right: 0,
                                    child:Container(
                                      height: 60,
                                      width: 80,
                                      child:Container(
                                        decoration: BoxDecoration(
                                          boxShadow: [
                                            BoxShadow(
                                              color: Colors.grey.withOpacity(0.5),
                                              spreadRadius: 1,
                                              blurRadius: 1,
                                              offset: Offset(0, 1), // changes position of shadow
                                            ),
                                          ],
                                          color: Colors.white,
                                          borderRadius: BorderRadius.only(
                                            bottomRight: Radius.circular(15),
                                            bottomLeft: Radius.circular(15),
                                          ),
                                        ),
                                        child: Padding(
                                          padding: const EdgeInsets.only(top:15),
                                          child: Column(
                                            crossAxisAlignment: CrossAxisAlignment.center,
                                            children: [
                                              Row(
                                                mainAxisAlignment: MainAxisAlignment.center,
                                                children: [
                                                  Text("کارتهای ثبت شده",style: TextStyle(fontSize: 12),),
                                                ],
                                              ),
                                              Padding(
                                                padding: const EdgeInsets.only(top:4.0),
                                                child: Row(
                                                  mainAxisAlignment: MainAxisAlignment.center,
                                                  children: [
                                                    Expanded(child: Text(userBaseInfo.totalRegisteredCard.toString(),style: TextStyle(fontSize: 14,),textAlign: TextAlign.center,)),
                                                  ],
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                    ) ,
                                  ),
                                  Container(
                                    height: 60,
                                    width: 90,
                                    child:Container(
                                      decoration: BoxDecoration(
                                        color: Color(0xFFe8ec7b),
                                        borderRadius: BorderRadius.all(Radius.circular(15)),
                                      ),
                                      child: Icon(Icons.credit_card,),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ) ,
                      ),
                    )
                  ],
                ),
              )
            ],

            Padding(
              padding: const EdgeInsets.symmetric(vertical: 16,horizontal: 8),
              child: Row(
                children: [
                  Expanded(
                      child:InkWell(
                        onTap: (){
                          Navigator.push(context, MaterialPageRoute(builder: (context)=>GiftLandingPage()));
                        },
                        child: Container(
                          height: 100,
                          decoration: BoxDecoration(
                            color: Color(0xFFe8ec7b),
                            borderRadius: BorderRadius.all(Radius.circular(15)),
                          ),
                          child:Container(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(Icons.star,size: 28,),
                                Text("جوایز",style: TextStyle(fontSize: 16,fontWeight: FontWeight.bold,),)
                              ],
                            ),
                          ),
                        ),
                      )),
                  SizedBox(width: 10,),
                  Expanded(
                      child:GestureDetector(
                        onTap: (){
                          Navigator.push(context, MaterialPageRoute(builder: (context)=>LotteryPage()));
                        },
                        child: Container(
                          height: 100,
                          decoration: BoxDecoration(
                            color: Color(0xff5F5E5E),
                            borderRadius: BorderRadius.all(Radius.circular(15)),
                          ),
                          child:Container(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(Icons.card_giftcard,color: Colors.white,size: 28,),
                                Text("قرعه کشی",style: TextStyle(fontSize: 16,fontWeight: FontWeight.bold,color: Colors.white),)
                              ],
                            ),
                          ),
                        ),
                      ))
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Row(
                children: [
                  Expanded(
                      child:GestureDetector(
                        onTap: (){
                          Navigator.push(context, MaterialPageRoute(builder: (context)=>HistoryUserScorePage()));
                        },
                        child: Container(
                          height: 100,
                          decoration: BoxDecoration(
                            color: Color(0xff5F5E5E),
                            borderRadius: BorderRadius.all(Radius.circular(15)),
                          ),
                          child:Container(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(Icons.bar_chart,color: Colors.white,size: 28,),
                                Text("سوابق امتیازات",style: TextStyle(fontSize: 16,fontWeight: FontWeight.bold,color: Colors.white),)
                              ],
                            ),
                          ),
                        ),
                      )),
                  SizedBox(width: 10,),
                  Expanded(
                      child:InkWell(
                        onTap: (){
                          Navigator.push(context, MaterialPageRoute(builder: (context)=>NewCardPage()));
                        },
                        child: Container(
                          height: 100,
                          decoration: BoxDecoration(
                            color: Color(0xFFe8ec7b),
                            borderRadius: BorderRadius.all(Radius.circular(15)),
                          ),
                          child:Container(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(Icons.add,size: 28,),
                                Text("ثبت کارت جدید",style: TextStyle(fontSize: 16,fontWeight: FontWeight.bold),)
                              ],
                            ),
                          ),
                        ),
                      ))
                ],
              ),
            )
          ],
        ),
      ),
    );

  }

}


