import 'dart:async';
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:interact/page/user.dart';
import 'user.dart';

//const String kBaseUrl = 'http://192.168.56.1/flutter_login/register.php';
const String kBaseUrl = 'http://192.168.1.39/flutter_login/login.php'; 
class SignUpPage extends StatefulWidget {
  const SignUpPage({Key? key}) : super(key: key);
  @override
  State<SignUpPage> createState() => _SignUpPageState();
}

class _SignUpPageState extends State<SignUpPage> {
  final _formKey = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _email = TextEditingController();
  final _password = TextEditingController();
  final _confirm = TextEditingController();

  bool _obscure = true;
  bool _agree = false;
  bool _loading = false;

  Future<void> _signup() async {
    if (!_formKey.currentState!.validate()) return;
    if (!_agree) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('กรุณายอมรับเงื่อนไขการใช้งาน')),
      );
      return;
    }

    setState(() => _loading = true);
    final url = Uri.parse('$kBaseUrl/register.php');

    try {
      final resp = await http
          .post(
            url,
            headers: {'Content-Type': 'application/x-www-form-urlencoded'},
            body: {
              'name': _name.text.trim(),
              'email': _email.text.trim(),
              'password': _password.text,
            },
          )
          .timeout(const Duration(seconds: 15));

      if (!mounted) return;

      if (resp.statusCode != 200) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('สมัครไม่สำเร็จ (HTTP ${resp.statusCode})')),
        );
        return;
      }

      final data = json.decode(resp.body);
      if (data is Map && data['status'] == 'ok') {
        await User.setsignin(true);

        Navigator.pushReplacementNamed(context, 'home');
      } else {
        final msg = (data is Map ? (data['message'] ?? 'สมัครไม่สำเร็จ') : 'สมัครไม่สำเร็จ');
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg.toString())));
      }
    } on TimeoutException {
      if (!mounted) return;
      ScaffoldMessenger.of(context)
          .showSnackBar(const SnackBar(content: Text('หมดเวลาเชื่อมต่อ (timeout)')));
    } on FormatException {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('รูปแบบข้อมูลตอบกลับไม่ถูกต้อง (ไม่ใช่ JSON)')));
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text('เกิดข้อผิดพลาด: $e')));
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  void dispose() {
    _name.dispose();
    _email.dispose();
    _password.dispose();
    _confirm.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              width: double.infinity,
              height: size.height * 0.25,
              color: const Color(0xFF2B2D42),
              alignment: Alignment.bottomLeft,
              padding: const EdgeInsets.only(left: 24.0, bottom: 24.0),
              child: const Text('Sign Up',
                  style: TextStyle(color: Colors.white, fontSize: 32.0, fontWeight: FontWeight.bold)),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
              child: Form(
                key: _formKey,
                child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                  const SizedBox(height: 16.0),
                  const Text('Full Name', style: TextStyle(fontSize: 14.0, color: Colors.grey)),
                  const SizedBox(height: 8.0),
                  TextFormField(
                    controller: _name,
                    decoration: _decoration('Your Name'),
                    validator: (v) => (v == null || v.trim().isEmpty) ? 'Please enter your name' : null,
                  ),
                  const SizedBox(height: 16.0),
                  const Text('Your Email', style: TextStyle(fontSize: 14.0, color: Colors.grey)),
                  const SizedBox(height: 8.0),
                  TextFormField(
                    controller: _email,
                    keyboardType: TextInputType.emailAddress,
                    decoration: _decoration('example@mail.com'),
                    validator: (value) {
                      if (value == null || value.isEmpty) return 'Please enter email';
                      if (!RegExp(r'^[^@]+@[^@]+\.[^@]+').hasMatch(value)) return 'Invalid email';
                      return null;
                    },
                  ),
                  const SizedBox(height: 16.0),
                  const Text('Password', style: TextStyle(fontSize: 14.0, color: Colors.grey)),
                  const SizedBox(height: 8.0),
                  TextFormField(
                    controller: _password,
                    obscureText: _obscure,
                    decoration: _decoration('********').copyWith(
                      suffixIcon: IconButton(
                        icon: Icon(_obscure ? Icons.visibility_off : Icons.visibility, color: Colors.grey),
                        onPressed: () => setState(() => _obscure = !_obscure),
                      ),
                    ),
                    validator: (v) => (v == null || v.length < 6) ? 'Password too short' : null,
                  ),
                  const SizedBox(height: 16.0),
                  const Text('Confirm Password', style: TextStyle(fontSize: 14.0, color: Colors.grey)),
                  const SizedBox(height: 8.0),
                  TextFormField(
                    controller: _confirm,
                    obscureText: _obscure,
                    decoration: _decoration('********').copyWith(
                      suffixIcon: IconButton(
                        icon: Icon(_obscure ? Icons.visibility_off : Icons.visibility, color: Colors.grey),
                        onPressed: () => setState(() => _obscure = !_obscure),
                      ),
                    ),
                    validator: (v) => (v != _password.text) ? 'Passwords do not match' : null,
                  ),
                  const SizedBox(height: 16.0),
                  Row(children: [
                    Checkbox(value: _agree, onChanged: (v) => setState(() => _agree = v ?? false)),
                    const Expanded(
                      child: Text('I agree to Terms of Service and Privacy Policy', style: TextStyle(fontSize: 12)),
                    ),
                  ]),
                  const SizedBox(height: 16.0),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: _agree ? const Color(0xFF3F51B5) : Colors.grey,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.0)),
                      padding: const EdgeInsets.symmetric(vertical: 14.0),
                    ),
                    onPressed: _agree && !_loading ? _signup : null,
                    child: _loading
                        ? const SizedBox(
                            height: 20, width: 20, child: CircularProgressIndicator(strokeWidth: 2))
                        : const Text('Sign Up', style: TextStyle(fontSize: 18, color: Colors.white)),
                  ),
                  const SizedBox(height: 12.0),
                  Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                    const Text('Already have account? '),
                    GestureDetector(
                      onTap: () => Navigator.pop(context),
                      child: const Text('Log In',
                          style: TextStyle(color: Color(0xFF3F51B5), fontWeight: FontWeight.bold)),
                    ),
                  ]),
                ]),
              ),
            ),
          ],
        ),
      ),
    );
  }

  InputDecoration _decoration(String hint) {
    return InputDecoration(
      hintText: hint,
      hintStyle: TextStyle(color: Colors.grey.shade400),
      filled: true,
      fillColor: Colors.grey.shade100,
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(8.0), borderSide: BorderSide.none),
    );
  }
}
