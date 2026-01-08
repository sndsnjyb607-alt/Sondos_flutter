import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

List<String> users = ['سندس', 'أحمد', 'محمد'];

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: SplashScreen(),
    );
  }
}

class SplashScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    Future.delayed(Duration(seconds: 2), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => LoginPage()),
      );
    });

    return Scaffold(
      body: Center(
        child: Text(
          'تطبيق الملاحظات',
          style: TextStyle(fontSize: 24),
        ),
      ),
    );
  }
}

class LoginPage extends StatefulWidget {
  @override
  _LoginPageState createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  TextEditingController nameController = TextEditingController();
  String message = '';

  void login() {
    String name = nameController.text;

    if (users.contains(name)) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => NotesPage(username: name),
        ),
      );
    } else {
      setState(() {
        message = 'الحساب غير موجود، أنشئ حساب';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('تسجيل الدخول')),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: nameController,
              decoration: InputDecoration(labelText: 'اسم المستخدم'),
            ),
            SizedBox(height: 10),
            ElevatedButton(
              onPressed: login,
              child: Text('تسجيل الدخول'),
            ),
            SizedBox(height: 10),
            Text(message, style: TextStyle(color: Colors.red)),
            TextButton(
              child: Text('إنشاء حساب'),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) =>
                        CreateAccountPage(username: nameController.text),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

class CreateAccountPage extends StatelessWidget {
  final String username;

  CreateAccountPage({required this.username});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('إنشاء حساب')),
      body: Center(
        child: ElevatedButton(
          child: Text('تأكيد إنشاء الحساب'),
          onPressed: () {
            users.add(username);

            Navigator.pushReplacement(
              context,
              MaterialPageRoute(
                builder: (context) => NotesPage(username: username),
              ),
            );
          },
        ),
      ),
    );
  }
}

class NotesPage extends StatelessWidget {
  final String username;

  NotesPage({required this.username});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('كل الملاحظات')),
      body: Center(
        child: Text(
          'مرحبًا $username',
          style: TextStyle(fontSize: 20),
        ),
      ),
    );
  }
}
