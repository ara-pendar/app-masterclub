import 'package:club_customer/UI/Gift/requested_user_gift_page.dart';
import 'package:club_customer/UI/Gift/select_gift.dart';
import 'package:flutter/material.dart';

import 'all_gift_page.dart';

class GiftLandingPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
       appBar:AppBar(
         iconTheme: IconThemeData(
           color: Colors.white, //change your color here
         ),
         title: Text("جوایز",style: TextStyle(fontFamily: "Yekan",color: Colors.white),),
         centerTitle: true,
       ),
       body: Column(
         children: [
           Padding(
             padding: const EdgeInsets.symmetric(horizontal: 8,vertical: 2),
             child: GestureDetector(
               onTap: (){
                 Navigator.push(context, MaterialPageRoute(builder: (context)=>SelectGiftPage()));
               },
               child: Container(
                 height: 100,
                 child: Card(
                   child: Center(
                     child: ListTile(
                       leading: Icon(Icons.check_circle),
                       title: Text("انتخاب جایزه"),
                       trailing: Icon(Icons.arrow_forward_ios),
                     ),
                   ),
                 ),
               ),
             ),
           ),
           Padding(
             padding: const EdgeInsets.symmetric(horizontal: 8,vertical: 2),
             child: GestureDetector(
               onTap: (){
                 Navigator.push(context, MaterialPageRoute(builder: (context)=>AllGiftsPage()));
               },
               child: Container(
                 height: 100,
                 child: Card(
                   child: Center(
                     child: ListTile(
                       leading: Icon(Icons.card_giftcard),
                       title: Text("کل جوایز"),
                       trailing: Icon(Icons.arrow_forward_ios),
                     ),
                   ),
                 ),
               ),
             ),
           ),
           Padding(
             padding: const EdgeInsets.symmetric(horizontal: 8,vertical: 2),
             child: GestureDetector(
               onTap: (){
                 Navigator.push(context, MaterialPageRoute(builder: (context)=>RequestedUserGiftPage()));
               },
               child: Container(
                 height: 100,
                 child: Card(
                   child: Center(
                     child: ListTile(
                       leading: Icon(Icons.inbox),
                       title: Text("جوایز درخواستی"),
                       trailing: Icon(Icons.arrow_forward_ios),
                     ),
                   ),
                 ),
               ),
             ),
           ),
         ],
       ),
    );
  }
}
