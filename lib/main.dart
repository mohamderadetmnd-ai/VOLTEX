
import 'dart:async';
import 'package:flutter/material.dart';

void main() => runApp(const VoltexApp());

const navy = Color(0xFF080E1C);
const panel = Color(0xFF12243B);
const blue = Color(0xFF238BFF);

class VoltexApp extends StatelessWidget {
  const VoltexApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'VOLTEX',
      theme: ThemeData.dark(),
      home: const VoltexHome(),
    );
  }
}

class VoltexHome extends StatefulWidget {
  const VoltexHome({super.key});

  @override
  State<VoltexHome> createState() => _VoltexHomeState();
}

class _VoltexHomeState extends State<VoltexHome> {
  String server = 'آلمان 🇩🇪';
  String userName = '';
  bool connected = false;
  bool premium = false;
  int remaining = 90 * 60;
  Timer? timer;

  void showMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  void openAccount() {
    final controller = TextEditingController(text: userName);

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => Scaffold(
          backgroundColor: navy,
          appBar: AppBar(
            backgroundColor: navy,
            title: const Text('حساب کاربری'),
            centerTitle: true,
          ),
          body: Padding(
            padding: const EdgeInsets.all(22),
            child: ListView(
              children: [
                const SizedBox(height: 25),
                const CircleAvatar(
                  radius: 48,
                  backgroundColor: panel,
                  child: Icon(Icons.person, color: blue, size: 55),
                ),
                const SizedBox(height: 20),
                const Center(
                  child: Text(
                    'پروفایل VOLTEX',
                    style: TextStyle(
                      fontSize: 23,
                      fontWeight: FontWeight.bold,
                      color: blue,
                    ),
                  ),
                ),
                const SizedBox(height: 30),
                const Text('نام نمایشی شما'),
                const SizedBox(height: 10),
                TextField(
                  controller: controller,
                  decoration: InputDecoration(
                    hintText: 'نام خود را وارد کنید',
                    filled: true,
                    fillColor: panel,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                Container(
                  padding: const EdgeInsets.all(18),
                  decoration: BoxDecoration(
                    color: panel,
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('نوع حساب'),
                      const SizedBox(height: 8),
                      Text(
                        premium ? 'PREMIUM' : 'رایگان',
                        style: const TextStyle(
                          color: blue,
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
                ElevatedButton(
                  onPressed: () {
                    final name = controller.text.trim();
                    if (name.isEmpty) return;

                    setState(() => userName = name);
                    Navigator.pop(context);
                    showMessage('نام کاربری ذخیره شد.');
                  },
                  child: const Text('ذخیره اطلاعات'),
                ),
                const SizedBox(height: 12),
                OutlinedButton.icon(
                  onPressed: () {
                    setState(() => userName = '');
                    Navigator.pop(context);
                    showMessage('از حساب نمایشی خارج شدید.');
                  },
                  icon: const Icon(Icons.logout),
                  label: const Text('خروج از حساب'),
                ),
                const SizedBox(height: 20),
                const Center(
                  child: Text(
                    'این پروفایل فعلاً روی همین دستگاه است.',
                    style: TextStyle(color: Colors.white54),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void toggleConnection() {
    if (connected) {
      timer?.cancel();
      setState(() => connected = false);
      return;
    }

    if (remaining <= 0 && !premium) {
      showMessage('زمان رایگان تمام شده است.');
      return;
    }

    setState(() => connected = true);

    timer = Timer.periodic(const Duration(seconds: 1), (t) {
      if (!mounted) return;

      if (!premium && remaining > 0) {
        setState(() => remaining--);
      }

      if (!premium && remaining <= 0) {
        t.cancel();
        setState(() => connected = false);
        showMessage('زمان رایگان به پایان رسید.');
      }
    });
  }

  String get timeText {
    final minutes = (remaining ~/ 60).toString().padLeft(2, '0');
    final seconds = (remaining % 60).toString().padLeft(2, '0');
    return '$minutes:$seconds';
  }

  @override
  void dispose() {
    timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: navy,
        appBar: AppBar(
          backgroundColor: navy,
          centerTitle: true,
          title: const Text(
            'VOLTEX',
            style: TextStyle(
              color: blue,
              fontSize: 27,
              fontWeight: FontWeight.bold,
            ),
          ),
          actions: [
            IconButton(
              icon: const Icon(Icons.person_outline, color: blue),
              onPressed: openAccount,
            ),
          ],
        ),
        body: SafeArea(
          child: ListView(
            padding: const EdgeInsets.all(20),
            children: [
              const SizedBox(height: 15),
              const Text(
                'به VOLTEX خوش آمدید',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              if (userName.isNotEmpty)
                Center(
                  child: Text(
                    'سلام $userName',
                    style: const TextStyle(color: blue, fontSize: 18),
                  ),
                ),
              const SizedBox(height: 10),
              Text(
                connected ? 'وضعیت: متصل آزمایشی' : 'وضعیت: قطع',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 17,
                  color: connected ? Colors.greenAccent : Colors.white70,
                ),
              ),
              const SizedBox(height: 30),
              Center(
                child: GestureDetector(
                  onTap: toggleConnection,
                  child: Container(
                    width: 170,
                    height: 170,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: panel,
                      border: Border.all(color: blue, width: 5),
                      boxShadow: [
                        BoxShadow(
                          color: blue.withAlpha(65),
                          blurRadius: 25,
                          spreadRadius: 5,
                        ),
                      ],
                    ),
                    child: Icon(
                      connected ? Icons.power_settings_new : Icons.vpn_lock,
                      color: blue,
                      size: 75,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 15),
              Text(
                connected ? 'قطع اتصال آزمایشی' : 'شروع اتصال آزمایشی',
                textAlign: TextAlign.center,
                style: const TextStyle(color: blue, fontSize: 18),
              ),
              const SizedBox(height: 25),
              Container(
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: panel,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Column(
                  children: [
                    const Text('زمان رایگان باقی‌مانده'),
                    const SizedBox(height: 8),
                    Text(
                      premium ? 'نامحدود' : timeText,
                      style: const TextStyle(
                        color: blue,
                        fontSize: 32,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 25),
              const Text(
                'انتخاب کشور',
                style: TextStyle(fontSize: 19, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),
              ...[
                'آلمان 🇩🇪',
                'هلند 🇳🇱',
                'آمریکا 🇺🇸',
              ].map((country) {
                final selected = server == country;
                return Card(
                  color: panel,
                  child: ListTile(
                    title: Text(country),
                    subtitle: const Text('سرور در انتظار راه‌اندازی'),
                    trailing: Icon(
                      selected ? Icons.check_circle : Icons.circle_outlined,
                      color: blue,
                    ),
                    onTap: connected
                        ? null
                        : () => setState(() => server = country),
                  ),
                );
              }),
              const SizedBox(height: 20),
              Container(
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: panel,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Column(
                  children: [
                    const Icon(
                      Icons.workspace_premium,
                      color: Colors.amber,
                      size: 38,
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'VOLTEX PREMIUM',
                      style: TextStyle(fontSize: 20, color: blue),
                    ),
                    const SizedBox(height: 8),
                    const Text('سرورهای بیشتر و امکانات پیشرفته'),
                    const SizedBox(height: 12),
                    ElevatedButton(
                      onPressed: () =>
                          showMessage('اشتراک هنوز فعال نشده است.'),
                      child: const Text('مشاهده اشتراک‌ها'),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 25),
              const Center(
                child: Text(
                  'VOLTEX • VERSION 3.1',
                  style: TextStyle(color: Colors.white38),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
