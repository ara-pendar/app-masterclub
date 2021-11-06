import 'package:club_customer/Classes/news.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';

class NewsPage extends StatelessWidget {
  final List<News> _news;

  const NewsPage(this._news, {Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: Text(
            "اخبار",
            style: TextStyle(fontFamily: "Yekan"),
          ),
          centerTitle: true,
        ),
        body: ListView.separated(
            separatorBuilder: (_, __) => Divider(),
            itemCount: _news.length,
            itemBuilder: (_, index) {
              return ListTile(
                trailing: Text(_news[index].dateShamsi!),
                title: Text(_news[index].title!),
                subtitle: Row(
                  children: [Expanded(child: Html(data:_news[index].description!))],
                ),
              );
            }));
  }
}
