import 'package:club_customer/Classes/all_rate.dart';
import 'package:club_customer/Model/user_model.dart';
import 'package:flutter/material.dart';

class UserRatingPage extends StatefulWidget {
  @override
  _UserRatingPageState createState() => _UserRatingPageState();
}

class _UserRatingPageState extends State<UserRatingPage> {
  bool onLoading = true;
  bool errorFromServer = false;
  List<AllRate> response = [];

  int count = 0;

  @override
  void initState() {
    super.initState();
    getBaseDataFromSever();
  }

  getBaseDataFromSever() async {
    try {
      var result = await UserModel().getAllRating();
      response = result ?? [];
      setState(() {
        onLoading = false;
        errorFromServer = false;
      });
    } catch (error) {
      setState(() {
        errorFromServer = true;
        onLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        iconTheme: IconThemeData(
            //color: Colors.white, //change your color here
            ),
        title: Text(
          "رده های کاربری",
          style: TextStyle(fontFamily: "Yekan"),
        ),
        centerTitle: true,
      ),
      body: onLoading
          ? Center(child: CircularProgressIndicator())
          : errorFromServer
              ? Center(
                  child: Text("خطا در دریافت اطلاعات"),
                )
              : response.length == 0
                  ? Center(
                      child: Text("رده ای وجود ندارد"),
                    )
                  : ListView.builder(
                      itemCount: response.length,
                      itemBuilder: (context, index) {
                        return Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 8),
                          child: Card(
                            child: Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Column(
                                children: [
                                  Padding(
                                    padding: const EdgeInsets.all(8.0),
                                    child: Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text(" رده کاربری "),
                                        Text(response[index].title),
                                      ],
                                    ),
                                  ),
                                  Divider(
                                    thickness: 1,
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.all(8.0),
                                    child: Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      children: [
                                        Row(
                                          children: [
                                            Text(" از امتیاز "),
                                            Text(response[index].fromScore.toString()),
                                          ],
                                        ),
                                        Row(
                                          children: [
                                            Text(" تا امتیاز "),
                                            Text(response[index].toScore.toString()),
                                          ],
                                        ),
                                      ],
                                    ),
                                  )
                                ],
                              ),
                            ),
                          ),
                        );
                      }),
    );
  }
}
