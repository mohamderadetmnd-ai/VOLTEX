
import 'package:flutter/material.dart';

void main() {
  runApp(const VoltexApp());
}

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
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  bool connected = false;
  String server = 'Germany 🇩🇪';

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: navy,
        appBar: AppBar(
          backgroundColor: navy,
          title: const Text(
            'VOLTEX',
            style: TextStyle(
              color: blue,
              fontSize: 25,
              fontWeight: FontWeight.bold,
            ),
          ),
          centerTitle: true,
        ),
        body: Padding(
          padding: const EdgeInsets.all(22),
          child: Column(
            children: [
              const SizedBox(height: 35),
              const Text(
                'اتصال امن و سریع',
                style: TextStyle(fontSize: 23),
              ),
              const SizedBox(height: 12),
              Text(
                connected ? 'وضعیت: متصل' : 'وضعیت: قطع',
                style: TextStyle(
                  color: connected ? Colors.greenAccent : Colors.white70,
                  fontSize: 17,
                ),
              ),
              const SizedBox(height: 45),
              GestureDetector(
                onTap: () {
                  setState(() {
                    connected = !connected;
                  });
                },
                child: Container(
                  width: 190,
                  height: 190,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: panel,
                    border: Border.all(
                      color: blue,
                      width: 5,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: blue.withAlpha(70),
                        blurRadius: 30,
                        spreadRadius: 5,
                      ),
                    ],
                  ),
                  child: Icon(
                    connected ? Icons.power_settings_new : Icons.vpn_lock,
                    size: 75,
                    color: blue,
                  ),
                ),
              ),
              const SizedBox(height: 20),
              Text(
                connected ? 'قطع اتصال' : 'اتصال',
                style: const TextStyle(
                  color: blue,
                  fontSize: 21,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 45),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                decoration: BoxDecoration(
                  color: panel,
                  borderRadius: BorderRadius.circular(15),
                ),
                child: DropdownButton<String>(
                  value: server,
                  isExpanded: true,
                  dropdownColor: panel,
                  underline: const SizedBox(),
                  items: [
                    'Germany 🇩🇪',
                    'France 🇫🇷',
                    'Turkey 🇹🇷',
                    'United States 🇺🇸',
                  ].map((item) {
                    return DropdownMenuItem(
                      value: item,
                      child: Text(item),
                    );
                  }).toList(),
                  onChanged: connected
                      ? null
                      : (value) {
                          if (value != null) {
                            setState(() {
                              server = value;
                            });
                          }
                        },
                ),
              ),
              const Spacer(),
              const Text(
                'VOLTEX  •  VERSION 2.0',
                style: TextStyle(color: Colors.white38),
              ),
              const SizedBox(height: 15),
            ],
          ),
        ),
      ),
    );
  }
}
