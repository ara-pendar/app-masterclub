import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'Component/firebase_config.dart';
import 'MainStateManagment/main_state_management.dart';
import 'Model/main_model.dart';
import 'UI/SplashScreen/splash_screen.dart';
import 'package:flutter_localizations/flutter_localizations.dart';


void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await FirebaseConfig().setBaseConfig();
  runApp(MyApp());
}

class MyApp extends StatelessWidget {

  @override
  Widget build(BuildContext context) {
    final globalKeyForBottomNavigate = new GlobalKey();
    var mainState=new MainStateManagement(globalKeyForBottomNavigate,context);

    return MultiProvider(
      providers: [
        ChangeNotifierProvider<MainStateManagement>(create: (_) => mainState),
        ChangeNotifierProvider<MainModel>(create: (_) => MainModel()),
      ],
      child: MaterialApp(
          localizationsDelegates: [
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
        ],
        supportedLocales: [
          Locale("fa", "IR"),
        ],
        debugShowCheckedModeBanner: false,
        title: 'Club',
        theme: ThemeData(
            primarySwatch: Colors.blue,
            primaryColor: Color(0xFFF9A23F),
            textTheme: Theme.of(context).textTheme.apply(
                fontFamily: 'Yekan'
            )
        ),
        home:SplashScreenPage(),
      ) ,

    );

  }
}
