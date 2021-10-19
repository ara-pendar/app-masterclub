import 'package:club_customer/Classes/user_message.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';


class MessagePage extends StatelessWidget {

  final Message message;

  const MessagePage({Key? key,required this.message}) : super(key: key);

  @override
  Widget build(BuildContext context) {


    Widget description=Html(data: message.description);

    return Scaffold(
      appBar: AppBar(
        title: Text("پیام",style: TextStyle(fontFamily: "Yekan"),),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: ListView(
          children: [
            Text(message.title!,style: TextStyle(fontSize: 22)),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text(message.dateShamsiRelativeTime!,style: TextStyle(fontSize: 16,color: Colors.grey.shade400),),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Row(
                children: [
                  Expanded(child: description
                  )
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
