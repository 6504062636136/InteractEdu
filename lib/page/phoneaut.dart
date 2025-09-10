import 'package:flutter/material.dart';

/// หน้าใส่เบอร์โทร (PhoneInputPage)
class PhoneInputPage extends StatefulWidget {
  const PhoneInputPage({Key? key}) : super(key: key);

  @override
  _PhoneInputPageState createState() => _PhoneInputPageState();
}

class _PhoneInputPageState extends State<PhoneInputPage> {
  String _phone = '';

  void _onKeyTap(String key) {
    setState(() {
      if (key == 'back') {
        if (_phone.isNotEmpty) _phone = _phone.substring(0, _phone.length - 1);
      } else {
        _phone += key;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      body: SafeArea(
        child: Column(
          children: [
            // Header with image and title
            Container(
              width: double.infinity,
              height: size.height * 0.25,
              color: const Color(0xFFEEEEEE),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // TODO: replace with your asset or network image
                  Icon(Icons.smartphone, size: 80, color: Colors.blueAccent),
                  const SizedBox(height: 16),
                  const Text(
                    'Continue with Phone',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ),
            // Input card
            Container(
              width: double.infinity,
              margin: const EdgeInsets.symmetric(horizontal: 16),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black12,
                    blurRadius: 8,
                    offset: Offset(0, 4),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const Text(
                    'Enter Your Phone Number',
                    style: TextStyle(fontSize: 14, color: Colors.grey),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
                        decoration: BoxDecoration(
                          border: Border.all(color: Colors.grey.shade300),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          '+66 ${_phone}',
                          style: const TextStyle(fontSize: 18, color: Colors.black),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.blueAccent,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                            padding: const EdgeInsets.symmetric(vertical: 16),
                          ),
                          onPressed: _phone.isNotEmpty
                              ? () {
                                  // TODO: Navigate to verification page
                                }
                              : null,
                          child: const Text(
                            'Continue',
                            style: TextStyle(fontSize: 16, color: Colors.white),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            // Number pad
            Expanded(
              child: Column(
                children: [
                  for (var row in [ ['1','2','3'], ['4','5','6'], ['7','8','9'], ['','0','back'] ])
                    Expanded(
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: row.map((key) {
                          return Expanded(
                            child: InkWell(
                              onTap: key.isEmpty ? null : () => _onKeyTap(key),
                              child: Center(
                                child: key == 'back'
                                  ? const Icon(Icons.backspace_outlined, size: 28)
                                  : Text(key, style: const TextStyle(fontSize: 24, color: Colors.black)),
                              ),
                            ),
                          );
                        }).toList(),
                      ),
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
