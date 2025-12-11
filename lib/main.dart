import 'package:flutter/material.dart';

void main() {
  runApp(const TadreebiApp());
}

class TadreebiApp extends StatelessWidget {
  const TadreebiApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Tadreebi',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF6A74FF),
          brightness: Brightness.light,
        ),
        scaffoldBackgroundColor: const Color(0xFFF3F4F6),
        cardTheme: const CardThemeData(
          elevation: 3,
          margin: EdgeInsets.all(8),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.all(Radius.circular(16)),
          ),
        ),
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const LoginScreen(),
        '/student': (context) => const StudentDashboard(),
        '/company': (context) => const CompanyDashboard(),
        '/admin': (context) => const AdminDashboard(),
      },
    );
  }
}

///////////////////////////////////////////////////////////////////////////////
/// LOGIN SCREEN
///////////////////////////////////////////////////////////////////////////////

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme;

    return Scaffold(
      body: Center(
        child: SizedBox(
          width: 380,
          child: Card(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.school, color: color.primary),
                      const SizedBox(width: 8),
                      Text(
                        "Tadreebi",
                        style: TextStyle(
                          color: color.primary,
                          fontWeight: FontWeight.bold,
                          fontSize: 22,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    "Smart Internship Platform",
                    style: TextStyle(fontSize: 14, color: Colors.grey),
                  ),
                  const SizedBox(height: 24),
                  ElevatedButton(
                    onPressed: () => Navigator.pushNamed(context, '/student'),
                    style: ElevatedButton.styleFrom(
                      minimumSize: const Size(double.infinity, 44),
                    ),
                    child: const Text("Login as Student"),
                  ),
                  const SizedBox(height: 12),
                  ElevatedButton(
                    onPressed: () => Navigator.pushNamed(context, '/company'),
                    style: ElevatedButton.styleFrom(
                      minimumSize: const Size(double.infinity, 44),
                    ),
                    child: const Text("Login as Company"),
                  ),
                  const SizedBox(height: 12),
                  ElevatedButton(
                    onPressed: () => Navigator.pushNamed(context, '/admin'),
                    style: ElevatedButton.styleFrom(
                      minimumSize: const Size(double.infinity, 44),
                    ),
                    child: const Text("Login as University Admin"),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

///////////////////////////////////////////////////////////////////////////////
/// STUDENT DASHBOARD
///////////////////////////////////////////////////////////////////////////////

class StudentDashboard extends StatelessWidget {
  const StudentDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Student Dashboard")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: const [
                Expanded(
                  child: StatCard(title: "Applications", value: "4"),
                ),
                SizedBox(width: 12),
                Expanded(
                  child: StatCard(title: "Accepted", value: "1"),
                ),
              ],
            ),
            const SizedBox(height: 24),
            const Text(
              "Recommended Internships",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            const InternshipCard(
              title: "Cybersecurity Intern",
              company: "National Cyber Center",
              tags: ["On-site", "Jeddah"],
            ),
            const InternshipCard(
              title: "Backend Developer Intern",
              company: "Tech Innovations",
              tags: ["Remote", "Node.js"],
            ),
            const InternshipCard(
              title: "Data Analyst Intern",
              company: "Saudi Data Center",
              tags: ["Hybrid", "Python"],
            ),
            const InternshipCard(
              title: "AI Research Intern",
              company: "DeepMind Arabia",
              tags: ["Remote", "Machine Learning"],
            ),
            const SizedBox(height: 24),
            const Text(
              "My Applications",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            const ApplicationTile(
              title: "SOC Analyst Intern",
              company: "STC",
              status: "Pending",
              color: Colors.orange,
            ),
            const ApplicationTile(
              title: "Web Developer Intern",
              company: "StartUp Hub",
              status: "Accepted",
              color: Colors.green,
            ),
          ],
        ),
      ),
    );
  }
}

///////////////////////////////////////////////////////////////////////////////
/// COMPANY DASHBOARD
///////////////////////////////////////////////////////////////////////////////

class CompanyDashboard extends StatelessWidget {
  const CompanyDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Company Dashboard")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: const [
            Row(
              children: [
                Expanded(
                  child: StatCard(title: "Active Posts", value: "3"),
                ),
                SizedBox(width: 12),
                Expanded(
                  child: StatCard(title: "Applicants", value: "56"),
                ),
              ],
            ),
            SizedBox(height: 24),
            Text(
              "Posted Internships",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 12),
            ApplicationTile(
              title: "Backend Intern",
              company: "20 Applicants",
              status: "",
              color: Colors.blueGrey,
            ),
            ApplicationTile(
              title: "UI/UX Intern",
              company: "12 Applicants",
              status: "",
              color: Colors.blueGrey,
            ),
            ApplicationTile(
              title: "Data Intern",
              company: "24 Applicants",
              status: "",
              color: Colors.blueGrey,
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        child: const Icon(Icons.add),
      ),
    );
  }
}

///////////////////////////////////////////////////////////////////////////////
/// ADMIN DASHBOARD
///////////////////////////////////////////////////////////////////////////////

class AdminDashboard extends StatelessWidget {
  const AdminDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("University Admin Dashboard")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: const [
            Row(
              children: [
                Expanded(
                  child: StatCard(title: "Students", value: "156"),
                ),
                SizedBox(width: 12),
                Expanded(
                  child: StatCard(title: "Companies", value: "42"),
                ),
              ],
            ),
            SizedBox(height: 24),
            Text(
              "Student Progress",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 12),
            StudentStatusTile(name: "Abdullah Alhadidi", status: "Ongoing"),
            StudentStatusTile(name: "Baraa Abdulfattah", status: "Completed"),
            StudentStatusTile(name: "Abdullah Al Mahmoudi", status: "Ongoing"),
            StudentStatusTile(name: "Hassan Alsharif", status: "Not Started"),
            StudentStatusTile(name: "Mazen Al-Mutairi", status: "Ongoing"),
          ],
        ),
      ),
    );
  }
}

///////////////////////////////////////////////////////////////////////////////
/// REUSABLE COMPONENTS
///////////////////////////////////////////////////////////////////////////////

class StatCard extends StatelessWidget {
  final String title;
  final String value;

  const StatCard({super.key, required this.title, required this.value});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Text(
              title,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(value, style: const TextStyle(fontSize: 22)),
          ],
        ),
      ),
    );
  }
}

class InternshipCard extends StatelessWidget {
  final String title, company;
  final List<String> tags;

  const InternshipCard({
    super.key,
    required this.title,
    required this.company,
    required this.tags,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            Text(company, style: const TextStyle(color: Colors.grey)),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              children: tags.map((t) => Chip(label: Text(t))).toList(),
            ),
          ],
        ),
      ),
    );
  }
}

class ApplicationTile extends StatelessWidget {
  final String title, company, status;
  final Color color;

  const ApplicationTile({
    super.key,
    required this.title,
    required this.company,
    required this.status,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        title: Text(title),
        subtitle: Text(company),
        trailing: status.isEmpty
            ? null
            : Text(status, style: TextStyle(color: color)),
      ),
    );
  }
}

class StudentStatusTile extends StatelessWidget {
  final String name, status;

  const StudentStatusTile({
    super.key,
    required this.name,
    required this.status,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        title: Text(name),
        trailing: Text(
          status,
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}
