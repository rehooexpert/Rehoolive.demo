import 'package:flutter/material.dart';

void main() => runApp(const RehooLiveApp());

const navy = Color(0xFF071426);
const panel = Color(0xFF10243D);
const blue = Color(0xFF258BFF);

class RehooLiveApp extends StatelessWidget {
  const RehooLiveApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'REHOO LIVE',
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: navy,
        colorScheme: ColorScheme.fromSeed(seedColor: blue, brightness: Brightness.dark),
        useMaterial3: true,
        appBarTheme: const AppBarTheme(backgroundColor: navy, foregroundColor: Colors.white),
      ),
      home: const LoginScreen(),
    );
  }
}

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});
  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final phone = TextEditingController();
  @override
  void dispose() { phone.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) => Scaffold(
    body: SafeArea(child: Padding(
      padding: const EdgeInsets.all(24),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        const Spacer(),
        const Center(child: Icon(Icons.wifi_tethering, color: blue, size: 76)),
        const Center(child: Text('REHOO LIVE', style: TextStyle(fontSize: 30, fontWeight: FontWeight.w900, letterSpacing: 2))),
        const SizedBox(height: 8),
        const Center(child: Text('Go live. Connect. Shine.', style: TextStyle(color: Colors.white60))),
        const SizedBox(height: 42),
        const Text('Continue with phone', style: TextStyle(fontSize: 21, fontWeight: FontWeight.bold)),
        const SizedBox(height: 12),
        TextField(controller: phone, keyboardType: TextInputType.phone,
          decoration: const InputDecoration(prefixText: '+92  ', hintText: '3XX XXXXXXX', labelText: 'Mobile number', border: OutlineInputBorder())),
        const SizedBox(height: 14),
        SizedBox(width: double.infinity, child: FilledButton(
          onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('OTP service will be connected in the backend phase.'))),
          child: const Padding(padding: EdgeInsets.all(14), child: Text('Continue')))),
        const SizedBox(height: 12),
        const Center(child: Text('Email sign-in will also be available.', style: TextStyle(color: Colors.white54))),
        const Spacer(),
        const Center(child: Text('By continuing, you agree to our Terms and Privacy Policy.', textAlign: TextAlign.center, style: TextStyle(fontSize: 11, color: Colors.white38))),
      ]),
    )),
  );
}

class MainShell extends StatefulWidget {
  const MainShell({super.key});
  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int index = 0;
  final pages = const [HomePage(), LivePage(), WalletPage(), ProfilePage()];
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('REHOO LIVE', style: TextStyle(fontWeight: FontWeight.w900, letterSpacing: 1.4)),
      actions: [IconButton(onPressed: () {}, icon: const Icon(Icons.notifications_none))]),
    body: pages[index],
    bottomNavigationBar: NavigationBar(
      selectedIndex: index,
      onDestinationSelected: (v) => setState(() => index = v),
      destinations: const [
        NavigationDestination(icon: Icon(Icons.home_outlined), label: 'Home'),
        NavigationDestination(icon: Icon(Icons.wifi_tethering), label: 'Live'),
        NavigationDestination(icon: Icon(Icons.account_balance_wallet_outlined), label: 'Wallet'),
        NavigationDestination(icon: Icon(Icons.person_outline), label: 'Profile'),
      ],
    ),
  );
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});
  @override
  Widget build(BuildContext context) => ListView(padding: const EdgeInsets.all(16), children: [
    Container(padding: const EdgeInsets.all(20), decoration: BoxDecoration(
      gradient: const LinearGradient(colors: [Color(0xFF123B70), Color(0xFF071426)]),
      borderRadius: BorderRadius.circular(20), border: Border.all(color: blue.withOpacity(.45))),
      child: const Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text('WELCOME TO REHOO LIVE', style: TextStyle(color: Colors.white70, fontSize: 12, letterSpacing: 1)),
        SizedBox(height: 8), Text('Discover your next\nfavourite live host.', style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold)),
        SizedBox(height: 12), Text('A new place to connect and shine.', style: TextStyle(color: Colors.white70)),
      ])),
    const SizedBox(height: 24),
    const Text('Live categories', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
    const SizedBox(height: 12),
    Wrap(spacing: 8, runSpacing: 8, children: ['For You', 'PK', 'Music', 'Gaming', 'Chat', 'Talent'].map((e) =>
      Chip(label: Text(e), backgroundColor: panel, side: BorderSide(color: blue.withOpacity(.25)))).toList()),
    const SizedBox(height: 24),
    const Text('Live now', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
    const SizedBox(height: 12),
    const HostTile(name: 'REHOO Creator', subtitle: 'Welcome to the first room', viewers: '1.2K'),
    const HostTile(name: 'Music Lounge', subtitle: 'Live music and requests', viewers: '856'),
    const HostTile(name: 'Gaming Arena', subtitle: 'Squad live session', viewers: '432'),
    const SizedBox(height: 12),
    const Text('Preview content only — real hosts will appear after backend integration.',
      style: TextStyle(color: Colors.white54, fontSize: 12)),
  ]);
}

class HostTile extends StatelessWidget {
  final String name, subtitle, viewers;
  const HostTile({super.key, required this.name, required this.subtitle, required this.viewers});
  @override
  Widget build(BuildContext context) => Card(color: panel, child: ListTile(
    leading: const CircleAvatar(backgroundColor: Color(0xFF174A80), child: Icon(Icons.person, color: Colors.white)),
    title: Text(name, style: const TextStyle(fontWeight: FontWeight.bold)),
    subtitle: Text(subtitle),
    trailing: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
      const Icon(Icons.remove_red_eye_outlined, color: Colors.white70, size: 17),
      Text(viewers, style: const TextStyle(fontSize: 11)),
    ]),
  ));
}

class LivePage extends StatelessWidget {
  const LivePage({super.key});
  @override
  Widget build(BuildContext context) => Center(child: Padding(
    padding: const EdgeInsets.all(28), child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
      const Icon(Icons.wifi_tethering, size: 72, color: blue),
      const SizedBox(height: 16), const Text('Live rooms', style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold)),
      const SizedBox(height: 8), const Text('Live video, multi-guest rooms and PK battles will be enabled when the streaming service and backend are connected.', textAlign: TextAlign.center, style: TextStyle(color: Colors.white60)),
      const SizedBox(height: 20), FilledButton(onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Live streaming is not connected in this starter build.'))), child: const Text('Start a live (coming soon)')),
    ]),
  ));
}

class WalletPage extends StatelessWidget {
  const WalletPage({super.key});
  @override
  Widget build(BuildContext context) => ListView(padding: const EdgeInsets.all(20), children: [
    Container(padding: const EdgeInsets.all(22), decoration: BoxDecoration(color: panel, borderRadius: BorderRadius.circular(18)),
      child: const Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text('COIN BALANCE', style: TextStyle(color: Colors.white60, letterSpacing: 1)),
        SizedBox(height: 8), Text('0 ◈', style: TextStyle(fontSize: 34, fontWeight: FontWeight.bold, color: blue)),
        Text('Demo wallet — no real money is stored.', style: TextStyle(color: Colors.white54, fontSize: 12)),
      ])),
    const SizedBox(height: 22), const Text('Recharge packages', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
    const SizedBox(height: 10),
    for (final p in const [('1,000 Coins', 'PKR 500'), ('32,000 Coins', 'PKR 1,000'), ('64,000 Coins', 'PKR 2,000'), ('100,000 Coins', 'PKR 3,000'), ('1,000,000 Coins', 'PKR 30,000')])
      Card(color: panel, child: ListTile(title: Text(p.$1), trailing: Text(p.$2, style: const TextStyle(color: blue, fontWeight: FontWeight.bold)))),
    const Text('Prices are the owner-provided draft. Payments are not active until provider approval and secure server integration.', style: TextStyle(color: Colors.white54, fontSize: 12)),
  ]);
}

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});
  @override
  Widget build(BuildContext context) => Center(child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
    const CircleAvatar(radius: 42, backgroundColor: panel, child: Icon(Icons.person, size: 48, color: blue)),
    const SizedBox(height: 14), const Text('Your REHOO LIVE profile', style: TextStyle(fontSize: 21, fontWeight: FontWeight.bold)),
    const SizedBox(height: 8), const Text('Followers • Following • VIP • Frames', style: TextStyle(color: Colors.white60)),
    const SizedBox(height: 18), const Text('Profile data will be saved after account and database setup.', style: TextStyle(color: Colors.white54), textAlign: TextAlign.center),
  ]));
}
