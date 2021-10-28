import 'package:club_customer/Classes/user_message.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import 'message_page.dart';

class MessageListPage extends StatefulWidget {
  final List<Message> messages;
  const MessageListPage({Key? key,required this.messages}) : super(key: key);

  @override
  _MessageListPageState createState() => _MessageListPageState();
}

class _MessageListPageState extends State<MessageListPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("لیست پیامها",style: TextStyle(fontFamily: "Yekan"),),
        centerTitle: true,
      ),
      body: widget.messages.length==0 ? Center(child: Text("پیام جدیدی وجود ندارد"),) : ListView.separated(
        itemCount: widget.messages.length ,
        itemBuilder: (BuildContext context, int index) {
          return InkWell(
            onTap: (){
              Navigator.push(context, MaterialPageRoute(builder: (context)=>MessagePage(message: widget.messages[index])));
            },
            child: ListTile(
              title: Text(widget.messages[index].title!),
              subtitle: Text(widget.messages[index].dateShamsiRelativeTime!),
              trailing: Icon(Icons.arrow_forward),
            ),
          );

        }, separatorBuilder: (BuildContext context, int index)=>Divider(),

      ),
    );
  }
}
