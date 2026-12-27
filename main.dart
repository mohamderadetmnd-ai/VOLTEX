import 'package:flutter/material.dart';

void main() => runApp(const VoltexApp());

const navy = Color(0xFF080E1C);
const panel = Color(0xFF12243B);
const blue = Color(0xFF238BFF);

class VoltexApp extends StatefulWidget {
  const VoltexApp({super.key});
  @override
  State<VoltexApp> createState() => _VoltexAppState();
}

class _VoltexAppState extends State<VoltexApp> {
  bool english = false;
  int tab = 0;
  bool demoConnected = false;
  String server = 'آلمان 🇩🇪';

  String t(String fa, String en) => english ? en : fa;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'VOLTEX',
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: navy,
        colorScheme: ColorScheme.fromSeed(seedColor: blue, brightness: Brightness.dark),
        useMaterial3: true,
      ),
      home: Directionality(
        textDirection: english ? TextDirection.ltr : TextDirection.rtl,
        child: Scaffold(
          appBar: AppBar(
            backgroundColor: navy,
            title: const Text('ϟ VOLTEX', style: TextStyle(color: Color(0xFF55B5FF), fontWeight: FontWeight.w900, letterSpacing: 1.5)),
            actions: [
              TextButton(
                onPressed: () => setState(() => english = !english),
                child: Text(english ? 'فارسی' : 'English'),
              ),
            ],
          ),
          body: SafeArea(child: _page()),
          bottomNavigationBar: NavigationBar(
            backgroundColor: const Color(0xFF102039),
            selectedIndex: tab,
            onDestinationSelected: (v) => setState(() => tab = v),
            destinations: [
              NavigationDestination(icon: const Icon(Icons.home_outlined), label: t('خانه', 'Home')),
              NavigationDestination(icon: const Icon(Icons.credit_card), label: t('اشتراک', 'Plans')),
              NavigationDestination(icon: const Icon(Icons.person_outline), label: t('حساب', 'Account')),
            ],
          ),
        ),
      ),
    );
  }

  Widget _page() {
    if (tab == 1) return _plans();
    if (tab == 2) return _account();
    return _home();
  }

  Widget _home() => ListView(
    padding: const EdgeInsets.all(20),
    children: [
      Text(t('اتصال امن و ساده', 'A simple connection experience'),
        textAlign: TextAlign.center, style: const TextStyle(color: Colors.white70)),
      const SizedBox(height: 28),
      Center(
        child: InkWell(
          borderRadius: BorderRadius.circular(100),
          onTap: () => setState(() => demoConnected = !demoConnected),
          child: Container(
            width: 150, height: 150,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: panel,
              border: Border.all(color: demoConnected ? Colors.greenAccent : blue, width: 3),
              boxShadow: [BoxShadow(color: blue.withOpacity(.18), blurRadius: 28)],
            ),
            child: Icon(Icons.power_settings_new, size: 66,
              color: demoConnected ? Colors.greenAccent : const Color(0xFF55B5FF)),
          ),
        ),
      ),
      const SizedBox(height: 18),
      Text(demoConnected ? t('حالت نمایشی روشن است', 'Demo mode is on') : t('قطع اتصال', 'Disconnected'),
        textAlign: TextAlign.center,
        style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold,
          color: demoConnected ? Colors.greenAccent : Colors.white)),
      const SizedBox(height: 8),
      Text(t('برای تغییر وضعیت نمایشی، دکمه را لمس کن', 'Tap the button to toggle the demo state'),
        textAlign: TextAlign.center, style: const TextStyle(color: Colors.white54)),
      const SizedBox(height: 30),
      _panel(
        Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(t('کشور سرور (نمایشی)', 'Server location (demo)'), style: const TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 10),
          DropdownButtonFormField<String>(
            value: server,
            dropdownColor: panel,
            decoration: const InputDecoration(border: OutlineInputBorder()),
            items: ['آلمان 🇩🇪', 'هلند 🇳🇱', 'فرانسه 🇫🇷', 'آمریکا 🇺🇸']
              .map((s) => DropdownMenuItem(value: s, child: Text(english ? {
                'آلمان 🇩🇪':'Germany 🇩🇪','هلند 🇳🇱':'Netherlands 🇳🇱',
                'فرانسه 🇫🇷':'France 🇫🇷','آمریکا 🇺🇸':'United States 🇺🇸'
              }[s]! : s))).toList(),
            onChanged: (v) => setState(() => server = v ?? server),
          ),
        ]),
      ),
      const SizedBox(height: 14),
      _panel(Row(children: [
        const Icon(Icons.info_outline, color: blue),
        const SizedBox(width: 10),
        Expanded(child: Text(t(
          'این نسخه فقط نمونه رابط کاربری است؛ هنوز به سرور VPN وصل نمی‌شود.',
          'This is a UI prototype only; it does not connect to a VPN server yet.'
        ), style: const TextStyle(color: Colors.white70))),
      ])),
    ],
  );

  Widget _plans() => ListView(padding: const EdgeInsets.all(20), children: [
    Text(t('پلن‌های اشتراک', 'Subscription plans'), style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
    const SizedBox(height: 16),
    for (final p in [t('یک ماهه', '1 month'), t('سه ماهه', '3 months'), t('شش ماهه', '6 months')])
      Padding(padding: const EdgeInsets.only(bottom: 12), child: _panel(ListTile(
        leading: const Icon(Icons.bolt, color: blue),
        title: Text(p),
        subtitle: Text(t('قیمت و پرداخت هنوز تنظیم نشده', 'Pricing and payments are not configured')),
        trailing: const Icon(Icons.lock_outline),
      ))),
    Text(t('خرید در این نسخه غیرفعال است.', 'Purchases are disabled in this prototype.'),
      style: const TextStyle(color: Colors.white54)),
  ]);

  Widget _account() => ListView(padding: const EdgeInsets.all(20), children: [
    const CircleAvatar(radius: 38, backgroundColor: panel, child: Icon(Icons.person, size: 42, color: blue)),
    const SizedBox(height: 18),
    Text(t('کاربر مهمان', 'Guest user'), textAlign: TextAlign.center,
      style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
    const SizedBox(height: 8),
    Text(t('ورود و ثبت‌نام در نسخه بعدی اضافه می‌شود.', 'Sign-in and registration will be added in a later version.'),
      textAlign: TextAlign.center, style: const TextStyle(color: Colors.white60)),
  ]);

  Widget _panel(Widget child) => Container(
    padding: const EdgeInsets.all(16),
    decoration: BoxDecoration(color: panel, borderRadius: BorderRadius.circular(18),
      border: Border.all(color: const Color(0xFF263B59))),
    child: child,
  );
}
