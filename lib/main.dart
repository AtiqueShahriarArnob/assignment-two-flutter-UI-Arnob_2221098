import 'package:flutter/material.dart';

void main() {
  runApp(AssignmentTwoApp());
}

class AssignmentTwoApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Assignment 2 - Flutter UI',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primaryColor: Color(0xFF6C5CE7),
        scaffoldBackgroundColor: Color(0xFFF6F6FB),
        fontFamily: 'Sans',
      ),
      home: MainShell(),
    );
  }
}

class MainShell extends StatefulWidget {
  @override
  _MainShellState createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  final PageController _pageController = PageController();
  int _selectedIndex = 0;

  void _onNavTap(int idx) {
    setState(() => _selectedIndex = idx);
    _pageController.animateToPage(idx,
        duration: Duration(milliseconds: 300), curve: Curves.easeInOut);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: PageView(
          controller: _pageController,
          physics: NeverScrollableScrollPhysics(),
          children: [
            HomePage(),
            MonthlyReportPage(),
            ProfilePage(),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: _onNavTap,
        selectedItemColor: Color(0xFF6C5CE7),
        unselectedItemColor: Colors.black54,
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home_outlined), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.bar_chart_outlined), label: 'Report'),
          BottomNavigationBarItem(icon: Icon(Icons.person_outline), label: 'Profile'),
        ],
      ),
    );
  }
}

//////////////////////////////////////////////////////
//                 HOME PAGE (UNCHANGED)
//////////////////////////////////////////////////////

class HomePage extends StatelessWidget {
  final List<Map<String, Object>> transactions = const [
    {"title": "Netflix Subscription", "subtitle": "Entertainment · Today", "amount": "-\$15.99", "icon": Icons.movie},
    {"title": "Coffee Shop", "subtitle": "Food & Drink · Today", "amount": "-\$5.50", "icon": Icons.coffee},
    {"title": "Salary Deposit", "subtitle": "Income · Yesterday", "amount": "+\$3500.00", "icon": Icons.attach_money},
    {"title": "Grocery Store", "subtitle": "Shopping · Yesterday", "amount": "-\$45.80", "icon": Icons.local_grocery_store},
    {"title": "Amazon Purchase", "subtitle": "Shopping · 2 days ago", "amount": "-\$120.45", "icon": Icons.shopping_cart},
  ];

  @override
  Widget build(BuildContext context) {
    final lightGreen = Colors.green.shade100;

    return SingleChildScrollView(
      padding: EdgeInsets.symmetric(horizontal: 16, vertical: 18),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        header(),
        SizedBox(height: 20),

        Container(
          width: double.infinity,
          padding: EdgeInsets.all(18),
          decoration: BoxDecoration(
            color: lightGreen,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 6, offset: Offset(0,4))],
          ),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text('Total Balance', style: TextStyle(color: Colors.black54, fontSize: 14)),
            SizedBox(height: 8),
            Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
              Text('\$9,250.75', style: TextStyle(color: Colors.black, fontSize: 28, fontWeight: FontWeight.w700)),
              Icon(Icons.account_balance_wallet_outlined, color: Colors.black54, size: 30),
            ]),
            SizedBox(height: 10),
            Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
              Text('Savings: \$6,000', style: TextStyle(color: Colors.black54)),
              Text('Last 30 days: +\$400', style: TextStyle(color: Colors.black54)),
            ])
          ]),
        ),

        SizedBox(height: 20),

        Row(children: [
          Expanded(child: ActionCard(icon: Icons.coffee_outlined, label: 'Coffee')),
          SizedBox(width: 10),
          Expanded(child: ActionCard(icon: Icons.movie_outlined, label: 'Netflix')),
          SizedBox(width: 10),
          Expanded(child: ActionCard(icon: Icons.shopping_cart_outlined, label: 'Shopping')),
        ]),

        SizedBox(height: 22),
        Text('Recent Transactions', style: TextStyle(fontWeight: FontWeight.w600, fontSize: 16)),
        SizedBox(height: 8),

        Container(
          decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12)),
          child: Column(
            children: transactions.map((tx) {
              final title = tx['title'] as String;
              final subtitle = tx['subtitle'] as String;
              final amount = tx['amount'] as String;
              final icon = tx['icon'] as IconData;

              return ListTile(
                leading: CircleAvatar(
                  radius: 20,
                  backgroundColor: Colors.grey.shade100,
                  child: Icon(icon, color: Colors.grey.shade700),
                ),
                title: Text(title, style: TextStyle(fontWeight: FontWeight.w600, fontSize: 14)),
                subtitle: Text(subtitle, style: TextStyle(fontSize: 12)),
                trailing: Text(amount, style: TextStyle(
                    color: amount.startsWith('+') ? Colors.green : Colors.red,
                    fontWeight: FontWeight.bold)),
              );
            }).toList(),
          ),
        ),
        SizedBox(height: 80)
      ]),
    );
  }

  Widget header() {
    return Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
      Row(children: [
        CircleAvatar(radius: 20, backgroundImage: AssetImage('assets/images/99935.jpg')),
        SizedBox(width: 10),
        Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text('Welcome back,', style: TextStyle(fontSize: 12, color: Colors.black54)),
          SizedBox(height: 4),
          Text('Md. Atique Shahriar Arnob', style: TextStyle(fontWeight: FontWeight.bold)),
        ])
      ]),
      IconButton(icon: Icon(Icons.notifications_none), onPressed: () {})
    ]);
  }
}

class ActionCard extends StatelessWidget {
  final IconData icon;
  final String label;
  const ActionCard({required this.icon, required this.label});
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 14),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12)),
      child: Column(mainAxisSize: MainAxisSize.min, children: [
        CircleAvatar(radius: 20, backgroundColor: Colors.grey.shade100, child: Icon(icon, color: Colors.black54)),
        SizedBox(height: 8),
        Text(label, style: TextStyle(fontSize: 13)),
      ]),
    );
  }
}

//////////////////////////////////////////////////////
//           NEW MONTHLY REPORT PAGE (PAGE 2)
//////////////////////////////////////////////////////

class MonthlyReportPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final purple = Color(0xFF6C5CE7);

    return SingleChildScrollView(
      padding: EdgeInsets.all(16),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(children: [
              CircleAvatar(radius: 20, backgroundImage: AssetImage('assets/images/99935.jpg')),
              SizedBox(width: 10),
              Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text('Welcome back,', style: TextStyle(fontSize: 12, color: Colors.black54)),
                SizedBox(height: 4),
                Text('STUDENT NAME', style: TextStyle(fontWeight: FontWeight.bold)),
              ]),
            ]),
            IconButton(icon: Icon(Icons.notifications_none), onPressed: () {})
          ],
        ),

        SizedBox(height: 20),

        Container(
          padding: EdgeInsets.all(18),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text('Monthly Spending Report', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700)),
            SizedBox(height: 14),
            Text('Total Expenses (Last 30 days)', style: TextStyle(fontSize: 12, color: Colors.black54)),
            SizedBox(height: 6),
            Row(
              children: [
                Text(
                  "-\$1270.00",
                  style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold, color: Colors.red),
                ),
                SizedBox(width: 10),
                Container(
                  padding: EdgeInsets.symmetric(vertical: 4, horizontal: 8),
                  decoration: BoxDecoration(color: Colors.red.shade50, borderRadius: BorderRadius.circular(6)),
                  child: Text("↑ 12% from last month", style: TextStyle(color: Colors.red, fontSize: 12)),
                ),
              ],
            ),
          ]),
        ),

        SizedBox(height: 26),
        Text("Spending Breakdown", style: TextStyle(fontWeight: FontWeight.w700, fontSize: 16)),
        SizedBox(height: 14),

        breakdownRow("Food & Drink", 450, 0.35, Colors.red),
        breakdownRow("Shopping", 320, 0.25, Colors.blue),
        breakdownRow("Housing", 280, 0.22, Colors.amber),
        breakdownRow("Transport", 150, 0.12, Colors.green),
        breakdownRow("Other", 70, 0.06, Colors.purple),

        SizedBox(height: 80)
      ]),
    );
  }

  Widget breakdownRow(String label, double amount, double percent, Color color) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(label, style: TextStyle(fontSize: 13)),
            Text("\$${amount.toStringAsFixed(2)} (${(percent * 100).toStringAsFixed(0)}%)",
                style: TextStyle(fontSize: 12, color: Colors.black54)),
          ],
        ),
        SizedBox(height: 6),
        ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: LinearProgressIndicator(
            value: percent,
            minHeight: 10,
            color: color,
            backgroundColor: color.withOpacity(0.2),
          ),
        )
      ]),
    );
  }
}

//////////////////////////////////////////////////////
//                UPDATED PROFILE PAGE
//////////////////////////////////////////////////////

class ProfilePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: EdgeInsets.symmetric(horizontal: 16, vertical: 18),
      child: Column(crossAxisAlignment: CrossAxisAlignment.center, children: [
        
        Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
          Row(children: [
            CircleAvatar(radius: 20, backgroundImage: AssetImage('assets/images/99935.jpg')),
            SizedBox(width: 10),
            Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text('Welcome back,', style: TextStyle(fontSize: 12, color: Colors.black54)),
              SizedBox(height: 4),
              Text('Md. Atique Shahriar Arnob', style: TextStyle(fontWeight: FontWeight.bold)),
            ]),
          ]),
          IconButton(icon: Icon(Icons.notifications_none), onPressed: () {})
        ]),

        SizedBox(height: 12),
        Text('User Profile', style: TextStyle(fontWeight: FontWeight.w700, fontSize: 18)),
        SizedBox(height: 12),
        CircleAvatar(radius: 36, backgroundImage: AssetImage('assets/images/99935.jpg')),
        SizedBox(height: 12),

        InfoCard(label: 'Name', value: 'Md. Atique Shahriar Arnob'),
        SizedBox(height: 10),
        InfoCard(label: 'Student ID', value: '2221098'),
        SizedBox(height: 10),
        InfoCard(label: 'Email', value: '2221098@iub.edu.bd'),
        SizedBox(height: 10),

        Container(
          width: double.infinity,
          padding: EdgeInsets.all(14),
          decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12)),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text('Bio / Story', style: TextStyle(fontWeight: FontWeight.w600)),
            SizedBox(height: 8),
            Text(
              "Hi, I'm Md. Atique Shahriar Arnob, a final year student at IUB.\n"
              "I'm passionate about mobile app development and especially enjoy working with Flutter. "
              "I love learning new technologies, solving problems, and building modern UI designs.\n\n"
              "Outside academics, I enjoy watching movies, coding side projects, and exploring new ideas "
              "that can help me grow both personally and professionally.",
              style: TextStyle(color: Colors.black54, fontSize: 13),
            ),
          ]),
        ),

        SizedBox(height: 140),
      ]),
    );
  }
}

class InfoCard extends StatelessWidget {
  final String label;
  final String value;
  const InfoCard({required this.label, required this.value});
  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(vertical: 14, horizontal: 12),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12)),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(label, style: TextStyle(fontSize: 12, color: Colors.black54)),
        SizedBox(height: 6),
        Text(value, style: TextStyle(fontWeight: FontWeight.w700)),
      ]),
    );
  }
}
