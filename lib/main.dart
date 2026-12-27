
import 'package:flutter/material.dart';

void main() {
  runApp(const RxVpnApp());
}

class RxVpnApp extends StatelessWidget {
  const RxVpnApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Rx_VpN',
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: const Color(0xFF080D18),
        colorScheme: const ColorScheme.dark(
          primary: Color(0xFF168BFF),
        ),
      ),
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
  final linkController = TextEditingController();
  String status = 'آماده اتصال';

  @override
  void dispose() {
    linkController.dispose();
    super.dispose();
  }

  void addLink() {
    final link = linkController.text.trim();

    if (link.isEmpty) {
      setState(() => status = 'لطفاً ساب‌لینک را وارد کنید');
      return;
    }

    setState(() => status = 'ساب‌لینک دریافت شد؛ پردازش هنوز فعال نیست');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Rx_VpN ⚡',
          style: TextStyle(
            color: Color(0xFF168BFF),
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.transparent,
      ),
      body: Padding(
        padding: const EdgeInsets.all(22),
        child: Column(
          children: [
            const SizedBox(height: 35),
            const Icon(
              Icons.shield_rounded,
              size: 100,
              color: Color(0xFF168BFF),
            ),
            const SizedBox(height: 15),
            const Text(
              'Rx_VpN',
              style: TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.bold,
              ),
            ),
            const Text(
              'Secure Connection',
              style: TextStyle(color: Colors.white54),
            ),
            const SizedBox(height: 40),
            TextField(
              controller: linkController,
              decoration: InputDecoration(
                hintText: 'ساب‌لینک خود را وارد کنید',
                prefixIcon: const Icon(Icons.link),
                filled: true,
                fillColor: const Color(0xFF151E30),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
            const SizedBox(height: 15),
            SizedBox(
              width: double.infinity,
              height: 52,
              child: ElevatedButton(
                onPressed: addLink,
                child: const Text('افزودن ساب‌لینک'),
              ),
            ),
            const Spacer(),
            const Icon(
              Icons.power_settings_new,
              size: 65,
              color: Color(0xFF168BFF),
            ),
            const SizedBox(height: 12),
            Text(
              status,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }
}

