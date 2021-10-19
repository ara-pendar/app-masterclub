import 'package:club_customer/Classes/encyclopedia.dart';
import 'package:flutter/material.dart';

import 'encyclopedia_page.dart';

class EncyclopediaListPage extends StatelessWidget{

  final List<Encyclopedia> encyclopedia;

  const EncyclopediaListPage({Key? key,required this.encyclopedia}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("دانش نامه ها",style: TextStyle(fontFamily: "Yekan"),),
        centerTitle: true,
      ),
      body: ListView.separated(
        itemCount: encyclopedia.length ,
        itemBuilder: (BuildContext context, int index) {
          return InkWell(
            onTap: (){
              Navigator.push(context, MaterialPageRoute(builder: (context)=>EncyclopediaPage(encyclopedia: encyclopedia[index])));
            },
            child: ListTile(
              title: Text(encyclopedia[index].title),
              subtitle: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Row(
                      children: [
                        Text("دسته بندی: "),
                        Text(encyclopedia[index].encyclopediaGroupTitle),
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Text(encyclopedia[index].dateShamsi),
                  ),
                ],
              ),
              trailing: Icon(Icons.arrow_forward),
            ),
          );

        }, separatorBuilder: (BuildContext context, int index)=>Divider(),

      ),
    );
  }
}
