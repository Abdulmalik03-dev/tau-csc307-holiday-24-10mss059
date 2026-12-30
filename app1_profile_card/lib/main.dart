
import 'package:flutter/material.dart';

void main() {
  runApp(const StudentApp());
}

class StudentApp extends StatefulWidget {
  const StudentApp({super.key});

  @override
  State<StudentApp> createState() => _StudentAppState();
}

class _StudentAppState extends State<StudentApp> {
  bool isDark = false;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData.light(),
      darkTheme: ThemeData.dark(),
      themeMode: isDark ? ThemeMode.dark : ThemeMode.light,
      home: Scaffold(
        appBar: AppBar (
          title: const Text('STUDENT DIGITAL ID'),
          centerTitle: true,
          backgroundColor: Colors.indigo,
          foregroundColor: Colors.white,
          actions: [
            Switch(
              value: isDark,
              onChanged: (value) {
                setState(() {
                  isDark = value;
                });
              },
            ),
          ],
        ),

        body: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [


              // Student Profile
              Card(
                elevation: 3,
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    children: [
                      const CircleAvatar(
                        radius: 50,
                        backgroundColor: Colors.indigo,
                        child: Icon(
                          Icons.person,
                          size: 60,
                          color: Colors.white,
                        ),
                      ),

                      const SizedBox(height: 15),

                      const Text(
                        'Salihu Abdulmalik Shiru',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 21,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 5),
                      const Text(
                        'Software Engineering Student',
                        style: TextStyle(color: Colors.indigo),
                      ),

                      const SizedBox(height: 20),
                      const Divider(),

                      // Academic Information
                      const Align(
                        alignment: Alignment.centerLeft,
                        child: Text(
                          'Academic Information',
                          style: TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),

                      const SizedBox(height: 15),

                      const DetailRow(
                        icon: Icons.badge,
                        title: 'Matric Number',
                        value: '24/10MSS059',
                      ),

                      const DetailRow(
                        icon: Icons.school,
                        title: 'Department',
                        value: 'Software Engineering',
                      ),

                      const DetailRow(
                        icon: Icons.layers,
                        title: 'Level',
                        value: '300 Level',
                      ),

                      const SizedBox(height: 15),
                      const Divider(),

                      // Contact Information
                      const Align(
                        alignment: Alignment.centerLeft,
                        child: Text(
                          'Contact Information',
                          style: TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),

                      const SizedBox(height: 15),

                      const DetailRow(
                        icon: Icons.email,
                        title: 'Email',
                        value: 'shiru.abdulmalik@st.tau.edu.ng',
                      ),

                      const DetailRow(
                        icon: Icons.phone,
                        title: 'Phone',
                        value: '09165550714',
                      ),
                      const DetailRow(
                        icon: Icons.code,
                        title: 'GitHub',
                        value: '@Abdulmalik03-dev',
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 20),

              // About Me
              Card(
                elevation: 3,
                child: const Padding(
                  padding: EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'About Me',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 10),
                      Text(
                        'I am a Software Engineering student '
                            'of Thomas Adewumi university intrested in '
                            ' building useful digital solutions.',
                      ),
                    ],
                  ),
                ),
              ),




            ],
          ),
        ),
      ),
    );
  }
}

// Widget for displaying student details
class DetailRow extends StatelessWidget {
  final IconData icon;
  final String title;
  final String value;

  const DetailRow({
    super.key,
    required this.icon,
    required this.title,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 9),
      child: Row(
        children: [
          Icon(icon, color: Colors.indigo),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: Colors.grey,
                    fontSize: 12,
                  ),
                ),
                Text(
                  value,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
