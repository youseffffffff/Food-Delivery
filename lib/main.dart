import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'Pages/Home_Page.dart';

void main() {

  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    final Size size = MediaQuery.of(context).size;
    

    return MaterialApp(
      theme: ThemeData(
        dividerTheme: DividerThemeData(
          color: Colors.black,
          thickness: 1,
          endIndent: size.width * 0.05,
          indent: size.width * 0.05,
        ),

        colorScheme: ColorScheme(
          brightness: Brightness.dark,
          primary: Colors.deepOrange,
          onPrimary: Colors.deepOrange,
          secondary: Colors.deepOrange,
          onSecondary: Colors.deepOrange,
          error: Colors.deepOrange,
          onError: Colors.deepOrange,
          surface: Colors.deepOrange,
          onSurface: Colors.deepOrange,
        ),

        textTheme: TextTheme(
          displayLarge: TextStyle(
            fontFamily: 'OpenSens',

            fontSize: 25,
            fontWeight: FontWeight.w900,
            color: Colors.deepOrange,
          ),

          displayMedium: TextStyle(
            fontFamily: 'OpenSens',

            fontSize: 20,
            fontWeight: FontWeight.w800,
            color: Colors.deepOrange,
          ),

          displaySmall: TextStyle(
            fontFamily: 'OpenSens',

            fontSize: 15,
            fontWeight: FontWeight.w700,
            color: Colors.deepOrange,
          ),
        ),
      ),

      home: HomePage(),
    );
  }
}
