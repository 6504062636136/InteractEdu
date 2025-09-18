import 'package:flutter/material.dart';
import 'package:interact/page/check_login.dart';
import 'page/login_page.dart';
import 'page/signup_page.dart';
import 'page/home_page.dart';   // <-- ไฟล์ HomePage ที่ทำไว้

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark(),
      // หน้าแรกของแอป
      //initialRoute: 'login',
      home:check_login(),
      // ประกาศ route ที่จะใช้เรียกด้วย pushNamed / pushReplacementNamed
      routes: {
        'login' : (_) => const LoginPage(),
        'signup': (_) => const SignUpPage(),
        'home'  : (_) => const HomePage(),   // <-- ตรงกับชื่อที่ SignUp เรียก
      },
    );
  }
}
