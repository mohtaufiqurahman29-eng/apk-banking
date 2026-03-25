import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: const Color(0xFF0F172A), // Deep Navy
        primaryColor: const Color(0xFF38BDF8), // Sky Blue
      ),
      home: const ModernBankingPage(),
    );
  }
}

class ModernBankingPage extends StatefulWidget {
  const ModernBankingPage({super.key});

  @override
  State<ModernBankingPage> createState() => _ModernBankingPageState();
}

class _ModernBankingPageState extends State<ModernBankingPage> {
  bool _isBalanceVisible = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // 1. APPBAR (Minimalist Design)
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: const Padding(
          padding: EdgeInsets.only(left: 15),
          child: CircleAvatar(
            backgroundImage: NetworkImage('https://via.placeholder.com/150'),
          ),
        ),
        title: const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Good Morning,",
              style: TextStyle(fontSize: 12, color: Colors.grey),
            ),
            Text(
              "taufiqurrahman",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
          ],
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.notifications_active_outlined),
          ),
          const SizedBox(width: 10),
        ],
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 25),

            // 2. MODERN CARD (Glassmorphism Concept)
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(25),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF38BDF8), Color(0xFF818CF8)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(30),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFF38BDF8).withOpacity(0.3),
                    blurRadius: 20,
                    offset: const Offset(0, 10),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        "Active Balance",
                        style: TextStyle(color: Colors.white70),
                      ),
                      IconButton(
                        onPressed: () => setState(
                          () => _isBalanceVisible = !_isBalanceVisible,
                        ),
                        icon: Icon(
                          _isBalanceVisible
                              ? Icons.visibility_off_outlined
                              : Icons.visibility_outlined,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                  Text(
                    _isBalanceVisible ? "Rp 42.850.000" : "••••••••",
                    style: const TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 30),
                  const Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "**** **** 9012",
                        style: TextStyle(color: Colors.white, letterSpacing: 2),
                      ),
                      Text("09/28", style: TextStyle(color: Colors.white)),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 30),

            // 3. ACTION BUTTONS (Floating Style)
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _buildQuickAction(Icons.send_to_mobile_rounded, "Send"),
                _buildQuickAction(Icons.file_download_outlined, "Receive"),
                _buildQuickAction(Icons.qr_code_scanner_rounded, "Scan"),
                _buildQuickAction(Icons.more_horiz_rounded, "More"),
              ],
            ),

            const SizedBox(height: 35),

            // 4. RECENT TRANSACTIONS (List Widget)
            const Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Recent Activity",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                Text("See All", style: TextStyle(color: Color(0xFF38BDF8))),
              ],
            ),
            const SizedBox(height: 15),
            _buildTransactionItem(
              "Netflix Premium",
              "24 Mar 2026",
              "- Rp 186.000",
              Icons.movie_outlined,
              Colors.redAccent,
            ),
            _buildTransactionItem(
              "Salary In",
              "23 Mar 2026",
              "+ Rp 8.500.000",
              Icons.work_outline,
              Colors.greenAccent,
            ),
            _buildTransactionItem(
              "Starbucks Coffee",
              "22 Mar 2026",
              "- Rp 55.000",
              Icons.coffee_outlined,
              Colors.brown,
            ),
          ],
        ),
      ),

      // 5. FLOATING BOTTOM NAV
      bottomNavigationBar: Container(
        margin: const EdgeInsets.all(20),
        height: 70,
        decoration: BoxDecoration(
          color: const Color(0xFF1E293B),
          borderRadius: BorderRadius.circular(25),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            IconButton(
              onPressed: () {},
              icon: const Icon(Icons.home_filled, color: Color(0xFF38BDF8)),
            ),
            IconButton(
              onPressed: () {},
              icon: const Icon(Icons.analytics_outlined, color: Colors.grey),
            ),
            IconButton(
              onPressed: () {},
              icon: const Icon(Icons.wallet_outlined, color: Colors.grey),
            ),
            IconButton(
              onPressed: () {},
              icon: const Icon(Icons.settings_outlined, color: Colors.grey),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildQuickAction(IconData icon, String label) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(15),
          decoration: BoxDecoration(
            color: const Color(0xFF1E293B),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: Colors.white10),
          ),
          child: Icon(icon, color: Colors.white),
        ),
        const SizedBox(height: 8),
        Text(label, style: const TextStyle(fontSize: 12, color: Colors.grey)),
      ],
    );
  }

  Widget _buildTransactionItem(
    String title,
    String date,
    String amount,
    IconData icon,
    Color color,
  ) {
    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: const Color(0xFF1E293B),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          CircleAvatar(
            backgroundColor: color.withOpacity(0.2),
            child: Icon(icon, color: color, size: 20),
          ),
          const SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                Text(
                  date,
                  style: const TextStyle(fontSize: 12, color: Colors.grey),
                ),
              ],
            ),
          ),
          Text(
            amount,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: amount.startsWith('+') ? Colors.greenAccent : Colors.white,
            ),
          ),
        ],
      ),
    );
  }
}
