import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:club_customer/Classes/encyclopedia.dart';


class EncyclopediaPage extends StatelessWidget {

  final Encyclopedia encyclopedia;

  const EncyclopediaPage({Key? key,required this.encyclopedia}) : super(key: key);

  @override
  Widget build(BuildContext context) {


    Widget description=Html(data: encyclopedia.description);

    return Scaffold(
      appBar: AppBar(
        title: Text("دانش نامه",style: TextStyle(fontFamily: "Yekan"),),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: ListView(
          children: [
            Text(encyclopedia.title,style: TextStyle(fontSize: 22)),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text(encyclopedia.dateShamsi,style: TextStyle(fontSize: 16,color: Colors.grey.shade400),),
            ),

            if(encyclopedia.imageName!=null)...[
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    height: 200,
                    width: 200,
                    decoration: BoxDecoration(
                      image: DecorationImage(
                        image: NetworkImage(encyclopedia.imageName!),
                        fit: BoxFit.cover
                      )
                    ),
                  )
                ],
              )
            ],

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
