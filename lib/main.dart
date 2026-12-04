import 'package:flutter/material.dart';

void main() {
  runApp(const AccountantApp());
}

class AccountantApp extends StatelessWidget {
  const AccountantApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'المحاسب المحترف',
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF101827),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF16C79A),
          brightness: Brightness.dark,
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
  int selectedIndex = 0;

  final List<String> titles = [
    'الرئيسية',
    'العملاء',
    'التقارير',
    'الإعدادات',
  ];

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: const Color(0xFF172438),
          title: const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'المحاسب المحترف',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 19,
                ),
              ),
              Text(
                'PRO ACCOUNTANT',
                style: TextStyle(fontSize: 10),
              ),
            ],
          ),
          actions: [
            IconButton(
              onPressed: () {},
              icon: const Icon(Icons.notifications_none),
            ),
            const CircleAvatar(
              radius: 17,
              backgroundColor: Color(0xFF16C79A),
              child: Icon(Icons.person, color: Colors.white),
            ),
            const SizedBox(width: 12),
          ],
        ),

        body: selectedIndex == 0
            ? dashboard()
            : Center(
                child: Text(
                  titles[selectedIndex],
                  style: const TextStyle(fontSize: 25),
                ),
              ),

        bottomNavigationBar: NavigationBar(
          backgroundColor: const Color(0xFF172438),
          selectedIndex: selectedIndex,
          onDestinationSelected: (index) {
            setState(() {
              selectedIndex = index;
            });
          },
          destinations: const [
            NavigationDestination(
              icon: Icon(Icons.home_outlined),
              label: 'الرئيسية',
            ),
            NavigationDestination(
              icon: Icon(Icons.people_outline),
              label: 'العملاء',
            ),
            NavigationDestination(
              icon: Icon(Icons.bar_chart),
              label: 'التقارير',
            ),
            NavigationDestination(
              icon: Icon(Icons.settings_outlined),
              label: 'الإعدادات',
            ),
          ],
        ),
      ),
    );
  }

  Widget dashboard() {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const Text(
          'مرحباً بك 👋',
          style: TextStyle(
            fontSize: 23,
            fontWeight: FontWeight.bold,
          ),
        ),

        const SizedBox(height: 6),

        const Text(
          'إليك ملخص حساباتك اليوم',
          style: TextStyle(color: Colors.white60),
        ),

        const SizedBox(height: 20),

        Container(
          padding: const EdgeInsets.all(22),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [
                Color(0xFF087F70),
                Color(0xFF16C79A),
              ],
            ),
            borderRadius: BorderRadius.circular(20),
          ),
          child: const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'إجمالي الرصيد',
                style: TextStyle(fontSize: 16),
              ),
              SizedBox(height: 12),
              Text(
                '0.00',
                style: TextStyle(
                  fontSize: 34,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 8),
              Text('العملة: ريال يمني'),
            ],
          ),
        ),

        const SizedBox(height: 22),

        const Text(
          'ملخص الحسابات',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),

        const SizedBox(height: 14),

        GridView.count(
          crossAxisCount: 2,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          mainAxisSpacing: 12,
          crossAxisSpacing: 12,
          childAspectRatio: 1.35,
          children: const [
            StatCard(
              title: 'المبيعات',
              amount: '0.00',
              icon: Icons.trending_up,
              color: Color(0xFF16C79A),
            ),
            StatCard(
              title: 'المشتريات',
              amount: '0.00',
              icon: Icons.shopping_bag_outlined,
              color: Color(0xFF4791FF),
            ),
            StatCard(
              title: 'الديون',
              amount: '0.00',
              icon: Icons.account_balance_wallet,
              color: Color(0xFFFFA726),
            ),
            StatCard(
              title: 'المصروفات',
              amount: '0.00',
              icon: Icons.money_off,
              color: Color(0xFFEF5350),
            ),
          ],
        ),

        const SizedBox(height: 25),

        const Text(
          'العمليات السريعة',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),

        const SizedBox(height: 15),

        Wrap(
          spacing: 10,
          runSpacing: 12,
          children: const [
            ActionButton(
              title: 'إضافة عميل',
              icon: Icons.person_add,
            ),
            ActionButton(
              title: 'إضافة مبيعات',
              icon: Icons.add_shopping_cart,
            ),
            ActionButton(
              title: 'تسجيل مصروف',
              icon: Icons.money_off,
            ),
            ActionButton(
              title: 'سند قبض',
              icon: Icons.receipt_long,
            ),
          ],
        ),

        const SizedBox(height: 25),

        Container(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            color: const Color(0xFF172438),
            borderRadius: BorderRadius.circular(16),
          ),
          child: const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'آخر العمليات',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 20),
              Center(
                child: Text(
                  'لا توجد عمليات حتى الآن',
                  style: TextStyle(color: Colors.white54),
                ),
              ),
              SizedBox(height: 12),
            ],
          ),
        ),
      ],
    );
  }
}

class StatCard extends StatelessWidget {
  final String title;
  final String amount;
  final IconData icon;
  final Color color;

  const StatCard({
    super.key,
    required this.title,
    required this.amount,
    required this.icon,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFF172438),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Icon(icon, color: color, size: 27),
          Text(title, style: const TextStyle(fontSize: 14)),
          Text(
            amount,
            style: const TextStyle(
              fontSize: 19,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}

class ActionButton extends StatelessWidget {
  final String title;
  final IconData icon;

  const ActionButton({
    super.key,
    required this.title,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 15,
        vertical: 13,
      ),
      decoration: BoxDecoration(
        color: const Color(0xFF172438),
        borderRadius: BorderRadius.circular(13),
        border: Border.all(color: Colors.white10),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: const Color(0xFF16C79A)),
          const SizedBox(width: 8),
          Text(title),
        ],
      ),
    );
  }
}