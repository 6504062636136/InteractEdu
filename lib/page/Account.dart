import 'package:flutter/material.dart';

/// แอปหลัก + กำหนด routes ของแต่ละหน้า
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Account UI Demo',
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFF7F8FC),
        textTheme: const TextTheme(
          titleLarge: TextStyle(fontWeight: FontWeight.w700),
          bodyMedium: TextStyle(fontSize: 16),
        ),
      ),
      // กำหนดเส้นทาง (routes)
      routes: {
        '/': (_) => const RootWithBottomNav(),
        '/edit-account': (_) => const EditAccountPage(),
        '/credits': (_) => const CreditsPage(),
        '/transactions': (_) => const TransactionHistoryPage(),
        '/picture-book': (_) => const PictureBookRecordingPage(),
        '/favorite-teachers': (_) => const FavoriteTeachersPage(),
        '/settings': (_) => const SettingsPrivacyPage(),
        '/help': (_) => const HelpPage(),
        '/bookings': (_) => const BookingsPage(),
        '/search': (_) => const SearchPage(),
        '/classes': (_) => const ClassSchedulePage(),
      },
    );
  }
}

/// โครงหลักที่มี BottomNavigationBar 5 แท็บ (Home, Bookings, Search, Class, Account)
class RootWithBottomNav extends StatefulWidget {
  const RootWithBottomNav({super.key});

  @override
  State<RootWithBottomNav> createState() => _RootWithBottomNavState();
}

class _RootWithBottomNavState extends State<RootWithBottomNav> {
  int currentIndex = 4; // เริ่มที่ Account

  final pages = const [
    HomePage(),
    BookingsPage(),
    SearchPage(),
    ClassSchedulePage(),
    AccountPage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: pages[currentIndex],
      bottomNavigationBar: NavigationBar(
        selectedIndex: currentIndex,
        onDestinationSelected: (i) {
          setState(() => currentIndex = i);
          // ถ้าอยากแยกเป็นหน้าจริง ๆ ผ่าน Navigator ก็ได้
        },
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home_outlined), label: 'Home'),
          NavigationDestination(icon: Icon(Icons.access_time), label: 'Bookings'),
          NavigationDestination(icon: Icon(Icons.search), label: 'Search'),
          NavigationDestination(icon: Icon(Icons.event_note_outlined), label: 'Class Schedule'),
          NavigationDestination(icon: Icon(Icons.person_outline), label: 'Account'),
        ],
      ),
    );
  }
}

/// ----------------------------
/// Account Page (ตามภาพตัวอย่าง)
/// ----------------------------
class AccountPage extends StatelessWidget {
  const AccountPage({super.key});

  @override
  Widget build(BuildContext context) {
    final cardPadding = const EdgeInsets.symmetric(horizontal: 16, vertical: 12);
    return Scaffold(
      appBar: AppBar(
        title: const Text('Account'),
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.white,
        elevation: 0,
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
        children: [
          const SizedBox(height: 8),
          Center(
            child: Stack(
              alignment: Alignment.bottomRight,
              children: [
                // Avatar
                const CircleAvatar(
                  radius: 44,
                  backgroundColor: Color(0xFFECEBFF),
                  child: CircleAvatar(
                    radius: 40,
                    backgroundColor: Colors.white,
                    child: Icon(Icons.person, size: 48, color: Colors.indigo),
                  ),
                ),
                // ปุ่มกล้องเล็ก (เหมือน Badge)
                Container(
                  decoration: BoxDecoration(
                    color: Colors.indigo,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: Colors.white, width: 2),
                  ),
                  padding: const EdgeInsets.all(4),
                  child: const Icon(Icons.camera_alt_rounded, size: 16, color: Colors.white),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),

          // หมวดเมนู
          _SectionCard(
            padding: cardPadding,
            children: [
              _MenuRow(
                title: 'Edit Account',
                trailing: const Icon(Icons.visibility_off_outlined, size: 20), // ตามภาพมีรูปตาปิด
                onTap: () {
                  // TODO: เมื่อมี back-end ให้โหลดข้อมูลผู้ใช้มาก่อนแล้วค่อยไปหน้าแก้ไข
                  // เช่น await userProvider.fetchProfile();
                  Navigator.pushNamed(context, '/edit-account');
                },
              ),
              _DividerThin(),
              _MenuRow(
                title: 'Credits',
                trailing: const Icon(Icons.chevron_right),
                onTap: () {
                  // TODO: ดึงยอดเครดิตจาก API ก่อนแสดงผล
                  // เช่น await walletService.getCredits();
                  Navigator.pushNamed(context, '/credits');
                },
              ),
              _DividerThin(),
              _MenuRow(
                title: 'Transaction History',
                trailing: const Icon(Icons.chevron_right),
                onTap: () {
                  // TODO: เรียก API ประวัติธุรกรรม (มี paging)
                  Navigator.pushNamed(context, '/transactions');
                },
              ),
              _DividerThin(),
              _MenuRow(
                title: 'My Picture book recording',
                trailing: const Icon(Icons.chevron_right),
                onTap: () {
                  // TODO: โหลดรายการไฟล์เสียง/รูปภาพของผู้ใช้จาก back-end / storage
                  Navigator.pushNamed(context, '/picture-book');
                },
              ),
              _DividerThin(),
              _MenuRow(
                title: 'Favorite Teachers',
                trailing: const Icon(Icons.chevron_right),
                onTap: () {
                  // TODO: ดึงรายการครูที่กด Favorite (อาจแคชไว้ในแอป)
                  Navigator.pushNamed(context, '/favorite-teachers');
                },
              ),
              _DividerThin(),
              _MenuRow(
                title: 'Settings and Privacy',
                trailing: const Icon(Icons.visibility_off_outlined, size: 20),
                onTap: () {
                  // TODO: โหลดค่าการตั้งค่าส่วนตัว/ความเป็นส่วนตัวจาก API
                  Navigator.pushNamed(context, '/settings');
                },
              ),
              _DividerThin(),
              _MenuRow(
                title: 'Help',
                trailing: const Icon(Icons.visibility_off_outlined, size: 20),
                onTap: () {
                  // TODO: อาจเปิดศูนย์ช่วยเหลือ/FAQ จากเว็บ หรือดึงบทความช่วยเหลือ
                  Navigator.pushNamed(context, '/help');
                },
              ),
            ],
          ),
        ],
      ),
    );
  }
}

/// การ์ดกลุ่มเมนู
class _SectionCard extends StatelessWidget {
  final List<Widget> children;
  final EdgeInsets padding;
  const _SectionCard({required this.children, required this.padding});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 0,
      margin: const EdgeInsets.only(top: 8),
      color: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(padding: padding, child: Column(children: children)),
    );
  }
}

/// แถวเมนู 1 บรรทัด
class _MenuRow extends StatelessWidget {
  final String title;
  final Widget? trailing;
  final VoidCallback? onTap;

  const _MenuRow({required this.title, this.trailing, this.onTap, super.key});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(12),
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 14),
        child: Row(
          children: [
            Expanded(
              child: Text(title, style: Theme.of(context).textTheme.bodyMedium),
            ),
            if (trailing != null) trailing!,
          ],
        ),
      ),
    );
  }
}

class _DividerThin extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return const Divider(height: 1, thickness: 0.6);
  }
}

/// ----------------------------
/// หน้าอื่น ๆ (ตัวอย่างโครง + จุดเชื่อม Back-end)
/// ----------------------------
class EditAccountPage extends StatelessWidget {
  const EditAccountPage({super.key});

  @override
  Widget build(BuildContext context) {
    // TODO: ดึงข้อมูลโปรไฟล์ก่อนแสดงฟอร์ม (ชื่อ, อีเมล, รูป, ฯลฯ)
    // เมื่อกด Save -> เรียก API update แล้ว pop กลับ
    return _ScaffoldSimple(
      title: 'Edit Account',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: const [
          Text('แบบฟอร์มแก้ไขโปรไฟล์ (TODO: bind กับ back-end)'),
          SizedBox(height: 8),
        ],
      ),
    );
  }
}

class CreditsPage extends StatelessWidget {
  const CreditsPage({super.key});

  @override
  Widget build(BuildContext context) {
    // TODO: เรียก API เอายอดคงเหลือ + ประวัติการใช้เครดิต
    return _ScaffoldSimple(
      title: 'Credits',
      child: const Text('ยอดเครดิตของคุณ: (TODO จาก API)'),
    );
  }
}

class TransactionHistoryPage extends StatelessWidget {
  const TransactionHistoryPage({super.key});

  @override
  Widget build(BuildContext context) {
    // TODO: ดึง transaction list + เพิ่ม pagination/filters
    return _ScaffoldSimple(
      title: 'Transaction History',
      child: const Text('รายการธุรกรรม (TODO: fetch จาก back-end)'),
    );
  }
}

class PictureBookRecordingPage extends StatelessWidget {
  const PictureBookRecordingPage({super.key});

  @override
  Widget build(BuildContext context) {
    // TODO: ดึงรายการไฟล์บันทึกเสียง/รูปภาพของผู้ใช้ (อาจเก็บที่ S3/Firebase Storage)
    return _ScaffoldSimple(
      title: 'My Picture book recording',
      child: const Text('ไฟล์บันทึกของฉัน (TODO: แสดงรายการ + เล่นเสียง/ดูรูป)'),
    );
  }
}

class FavoriteTeachersPage extends StatelessWidget {
  const FavoriteTeachersPage({super.key});

  @override
  Widget build(BuildContext context) {
    // TODO: ดึง list ครูที่ favorite + กดเข้าโปรไฟล์ครู/จองคลาส
    return _ScaffoldSimple(
      title: 'Favorite Teachers',
      child: const Text('รายชื่อครูที่คุณถูกใจ (TODO: fetch + unfavorite ได้)'),
    );
  }
}

class SettingsPrivacyPage extends StatelessWidget {
  const SettingsPrivacyPage({super.key});

  @override
  Widget build(BuildContext context) {
    // TODO: โหลดและบันทึกค่าการตั้งค่า/ความเป็นส่วนตัว (สวิตช์ toggle ต่าง ๆ)
    return _ScaffoldSimple(
      title: 'Settings & Privacy',
      child: const Text('ตั้งค่าและความเป็นส่วนตัว (TODO: bind กับ back-end)'),
    );
  }
}

class HelpPage extends StatelessWidget {
  const HelpPage({super.key});

  @override
  Widget build(BuildContext context) {
    // TODO: เปิดลิงก์ศูนย์ช่วยเหลือ/FAQ/ติดต่อเรา หรือแสดงบทความจาก API
    return _ScaffoldSimple(
      title: 'Help',
      child: const Text('ศูนย์ช่วยเหลือ (FAQ/ติดต่อเรา) (TODO)'),
    );
  }
}

/// ----------------------------
/// Tabs อื่นใน Bottom Nav (ตัวอย่างหน้าเปล่า)
/// ----------------------------
class HomePage extends StatelessWidget {
  const HomePage({super.key});
  @override
  Widget build(BuildContext context) => const _ScaffoldSimple(
    title: 'Home',
    child: Text('Home content'),
  );
}

class BookingsPage extends StatelessWidget {
  const BookingsPage({super.key});
  @override
  Widget build(BuildContext context) => const _ScaffoldSimple(
    title: 'Bookings',
    child: Text('รายการจองของฉัน'),
  );
}

class SearchPage extends StatelessWidget {
  const SearchPage({super.key});
  @override
  Widget build(BuildContext context) => const _ScaffoldSimple(
    title: 'Search',
    child: Text('หน้าค้นหา'),
  );
}

class ClassSchedulePage extends StatelessWidget {
  const ClassSchedulePage({super.key});
  @override
  Widget build(BuildContext context) => const _ScaffoldSimple(
    title: 'Class Schedule',
    child: Text('ตารางเรียน'),
  );
}

/// ----------------------------
/// วิจเจ็ตช่วยทำหน้าเรียบ ๆ
/// ----------------------------
class _ScaffoldSimple extends StatelessWidget {
  final String title;
  final Widget child;
  const _ScaffoldSimple({required this.title, required this.child});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(title),
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.white,
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: child,
      ),
    );
  }
}
