import 'package:flutter/material.dart';
import 'user.dart';

class check_login extends StatefulWidget {
  const check_login({super.key});

  @override
  State<check_login> createState() => _MyWidgetState();
}

class _MyWidgetState extends State<check_login> {
  Future check_login() async{
    bool? sigin; await User.getsignin();
    if(sigin==false){
      Navigator.pushNamed(context, 'login');
    }else{
      Navigator.pushNamed(context, 'home');
    }
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold();
  }
}