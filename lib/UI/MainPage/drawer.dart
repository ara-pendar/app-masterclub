import 'package:club_customer/Component/progressbar.dart';
import 'package:club_customer/Model/main_model.dart';
import 'package:club_customer/Model/user_model.dart';
import 'package:club_customer/UI/Encyclopedia/ecncyclopedia_list.dart';
import 'package:club_customer/UI/Gift/gift_landing_page.dart';
import 'package:club_customer/UI/Lottery/lottery_page.dart';
import 'package:club_customer/UI/Message/message_list.dart';
import 'package:club_customer/UI/NewCard/new_card_page.dart';
import 'package:club_customer/UI/News/news_page.dart';
import 'package:club_customer/UI/User/LoginAndRegister/change_password.dart';
import 'package:club_customer/UI/User/LoginAndRegister/edit_profile_page.dart';
import 'package:club_customer/UI/User/LoginAndRegister/login_page.dart';
import 'package:club_customer/UI/UserRating/user_rating_page.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class DrawerWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {

    var user=Provider.of<MainModel>(context).user;
    var userInfo=Provider.of<MainModel>(context).userBaseInfo;
    if(user==null || userInfo==null){
      return Container();
    }

    if(userInfo.rate==null) userInfo.rate="-";
    return SafeArea(
        child: ListView(
          children: [
            GestureDetector(
              onTap: () async {
                Progressbar progressbar=new Progressbar(context: context);
                progressbar.onLoading();
                var result=await UserModel().getAllStatesAndShopType();
                progressbar.dismiss();
                if(result!=null){
                  Navigator.push(context, MaterialPageRoute(builder: (context) => EditProfilePage(stateShopType: result,)));
                  return;
                }
              },
              child: Column(
                children: [
                  Center(
                    child: Container(
                      margin: EdgeInsets.only(top: 8),
                      height: 150,
                      width: 150,
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.all(Radius.circular(100)),
                          image: DecorationImage(
                              image: AssetImage("assets/images/person.jpeg"),
                              fit: BoxFit.cover
                          )
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(top:16),
                    child: Column(
                      children: [
                        Text(user.userFirstName!+ " "+ user.userFamily!,style: TextStyle(fontSize: 18),),
                        SizedBox(height: 10,),
                        Text(" رده کاربری: "+(userInfo.rate??"")),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(top: 16),
              child: GestureDetector(
                onTap: (){
                  Navigator.push(context, MaterialPageRoute(builder: (context)=>NewCardPage()));
                },
                child: ListTile(
                  leading: Icon(Icons.add,color: Color(0xff5F5E5E),),
                  title: Text("ثبت کارت جدید",style: TextStyle(fontSize: 18),),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(top: 16),
              child: GestureDetector(
                onTap: (){
                  Navigator.push(context, MaterialPageRoute(builder: (context)=>GiftLandingPage()));
                },
                child: ListTile(
                  leading: Icon(Icons.star,color: Color(0xff5F5E5E),),
                  title: Text("جوایز کاربری",style: TextStyle(fontSize: 18),),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(top: 16),
              child: GestureDetector(
                onTap: (){
                  Navigator.push(context, MaterialPageRoute(builder: (context)=>LotteryPage()));
                },
                child: ListTile(
                  leading: Icon(Icons.card_giftcard,color: Color(0xff5F5E5E),),
                  title: Text("قرعه کشی",style: TextStyle(fontSize: 18),),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(top: 16),
              child: GestureDetector(
                onTap: () async {
                  Progressbar progressbar=new Progressbar(context: context);
                  progressbar.onLoading();
                  var result=await UserModel().getUserMessage();
                  progressbar.dismiss();
                  if(result!=null){
                    Navigator.push(context, MaterialPageRoute(builder: (context)=>MessageListPage(messages: result,)));
                  }

                },
                child: ListTile(
                  leading: Icon(Icons.message,color: Color(0xff5F5E5E),),
                  title: Text("پیامها",style: TextStyle(fontSize: 18),),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(top: 16),
              child: GestureDetector(
                onTap: () async {
                  Progressbar progressbar=new Progressbar(context: context);
                  progressbar.onLoading();
                  var result=await UserModel().getEncyclopedia();
                  progressbar.dismiss();
                  if(result!=null){
                    Navigator.push(context, MaterialPageRoute(builder: (context)=>EncyclopediaListPage(encyclopedia: result,)));
                  }
                },
                child: ListTile(
                  leading: Icon(Icons.online_prediction,color: Color(0xff5F5E5E),),
                  title: Text("دانش نامه",style: TextStyle(fontSize: 18),),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(top: 16),
              child: GestureDetector(
                onTap: () async {
                  Progressbar progressbar=new Progressbar(context: context);
                  progressbar.onLoading();
                  var result=await UserModel().getNews();
                  progressbar.dismiss();
                  if(result!=null){
                    Navigator.push(context, MaterialPageRoute(builder: (context)=>NewsPage(result)));
                  }
                },
                child: ListTile(
                  leading: Icon(Icons.info,color: Color(0xff5F5E5E),),
                  title: Text("اخبار و اطلاعیه",style: TextStyle(fontSize: 18),),
                ),
              ),
            ),
            Divider(thickness: 1,),
            Padding(
              padding: const EdgeInsets.only(top: 16),
              child: GestureDetector(
                onTap: (){
                  Navigator.push(context, MaterialPageRoute(builder: (context)=>UserRatingPage()));
                },
                child: ListTile(
                  leading: Icon(Icons.group,color: Color(0xff5F5E5E),),
                  title: Text("رده های کاربری",style: TextStyle(fontSize: 18),),
                ),
              ),
            ),
           /* Padding(
              padding: const EdgeInsets.only(top: 16),
              child: ListTile(
                leading: Icon(Icons.send,color: Color(0xff5F5E5E),),
                title: Text("ارتباط با ما",style: TextStyle(fontSize: 18),),
              ),
            ),*/
            Padding(
              padding: const EdgeInsets.only(top: 16),
              child: GestureDetector(
                onTap: (){
                  Navigator.push(context, MaterialPageRoute(builder: (context) => ChangePasswordPage()));
                },
                child: ListTile(
                  leading: Icon(Icons.password,color: Colors.purple,),
                  title: Text("تغییر رمز عبور",style: TextStyle(fontSize: 18),),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(top: 16),
              child: GestureDetector(
                onTap: (){
                  _showAlertForLogout(context);
                },
                child: ListTile(
                  leading: Icon(Icons.exit_to_app,color: Color(0xff5F5E5E),),
                  title: Text("خروج از حساب",style: TextStyle(fontSize: 18),),
                ),
              ),
            ),

          ],
        ));
  }


  _showAlertForLogout(BuildContext context) async  {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        // return object of type Dialog
        return AlertDialog(
          title: Center(child: Text("آیا می خواهید از حساب کاربری خود خارج شوید؟",style: TextStyle(fontSize: 16),)),
          content: Row(
            children: <Widget>[
              Expanded(
                flex: 4,
                child: RaisedButton(
                  color: Color(0xff115273),
                  child: new Text("بله",style: TextStyle(fontSize: 12,color: Colors.white)),
                  onPressed: () async {
                    Navigator.pop(context);
                    Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>LoginPage()));
                    await Provider.of<MainModel>(context,listen: false).logout();
                  },
                ),
              ),
              Expanded(child: SizedBox(width: 1,)),
              Expanded(
                flex: 4,
                child: RaisedButton(
                  color: Color(0xffEE7969),
                  child: new Text("خیر",style: TextStyle(fontSize: 12,color: Colors.white)),
                  onPressed: () async {
                    Navigator.pop(context);
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }

}
