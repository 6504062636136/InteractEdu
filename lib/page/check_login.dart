import 'package:flutter/material.dart';
import 'user.dart';

class check_login extends StatefulWidget {
  const check_login({super.key});

  @override
  State<check_login> createState() => _check_loginState();
}

class _check_loginState extends State<check_login> {
  Future<void> checkLogin() async {
    bool? signin = await User.getsignin();   // ✅ เก็บค่าจริงจาก SharedPreferences

    if (!mounted) return; // ป้องกัน error ถ้า widget ถูก dispose ไปแล้ว

    if (signin == true) {
      // ถ้าเคย sign in แล้ว → ไปหน้า home
      Navigator.pushReplacementNamed(context, 'home');
    } else {
      // ถ้ายังไม่เคย sign in → ไปหน้า login
      Navigator.pushReplacementNamed(context, 'login');
    }
  }

  @override
  void initState() {
    super.initState();
    checkLogin();   // ✅ เรียกฟังก์ชันเช็คตอนเริ่มต้น
  }

  @override
  Widget build(BuildContext context) {
    // Splash screen ชั่วคราวระหว่างรอโหลด
    return const Scaffold(
      body: Center(child: CircularProgressIndicator()),
    );
  }
}
