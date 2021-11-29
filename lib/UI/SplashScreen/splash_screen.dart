import 'package:club_customer/Model/main_model.dart';
import 'package:club_customer/StaticValue/base_data_for_app.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class SplashScreenPage extends StatefulWidget {
  @override
  _SplashScreenPageState createState() => _SplashScreenPageState();
}

class _SplashScreenPageState extends State<SplashScreenPage> {
  final _scaffoldKey = GlobalKey<ScaffoldState>();
  bool showProgress = true;

  @override
  void initState() {
    super.initState();
    startSplashScreen();
  }

  startSplashScreen() async {
    await Future.delayed(Duration(seconds: 1), () {
      Provider.of<MainModel>(context, listen: false).startApp(scaffoldKey: _scaffoldKey, context: context);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<MainModel>(
      builder: (_, parent, child) {
        bool showCircularProgressbar = !parent.errorToLoad;
        return Scaffold(
          key: _scaffoldKey,
          body: SafeArea(
            child: LayoutBuilder(
              builder: (BuildContext context, BoxConstraints constraints) {
                return Container(
                    color: Colors.white,
                    child: SingleChildScrollView(
                      child: ConstrainedBox(
                        constraints: BoxConstraints(minHeight: constraints.maxHeight),
                        child: IntrinsicHeight(
                          child: Padding(
                            padding: const EdgeInsets.only(top: 50),
                            child: Column(
                              children: <Widget>[
                                Expanded(
                                  flex: 1,
                                  child: Column(
                                    children: [
                                      Container(
                                        width: 200,
                                        height: 150,
                                        decoration: BoxDecoration(
                                            image: DecorationImage(
                                          image: AssetImage("assets/images/icon.png"),
                                        )),
                                      ),
                                      Text(
                                        "ورژن: " + currentDatabaseVersion,
                                        style: TextStyle(fontSize: 18),
                                      )
                                      /*                   Center(
                                      child: Text("باشگاه مشتریان بیمه کارآفرین",style: TextStyle(fontWeight: FontWeight.bold,fontSize: 18),),
                                    )*/
                                    ],
                                  ),
                                ),
                                Expanded(
                                  flex: 1,
                                  child: Container(),
                                ),
                                if (showCircularProgressbar) ...[
                                  Expanded(
                                    flex: 1,
                                    child: Column(
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      children: <Widget>[showProgress ? CircularProgressIndicator() : Container()],
                                    ),
                                  )
                                ],
                              ],
                            ),
                          ),
                        ),
                      ),
                    ));
              },
            ),
          ),
        );
      },
    );
  }
}
