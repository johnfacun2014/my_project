import 'package:flutter/material.dart';
import 'package:my_project/AppProvidersWrapper.dart';
import 'package:my_project/services/auth_service.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  TextEditingController txtEmail = TextEditingController();
  TextEditingController txtPassword = TextEditingController();

  void login() {
    String email = txtEmail.text;
    String password = txtPassword.text;

    AuthService.login(email, password).then((value) => {
          if (value)
            {
              Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(
                      builder: (context) => const AppProvidersWrapper(),))
            }
          else
            {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Invalid username and password!'),
                  duration: Duration(seconds: 2),
                ),
              )
            }
        });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Login Page'),
      ),
      body: Container(
        padding: EdgeInsets.all(10),
        child: Column(
          children: [
            TextField(
              controller: txtEmail,
              decoration: InputDecoration(hintText: "Username"),
            ),
            TextField(
              controller: txtPassword,
              obscureText: true,
              decoration: InputDecoration(hintText: "Password"),
            ),
            ElevatedButton(onPressed: () => {login()}, child: Text('Login'))
          ],
        ),
      ),
    );
  }
}
