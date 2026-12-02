import 'package:flutter/material.dart';

import 'home_page.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _testPassword = '123456';
  final _testEmail = 'admin@taskflow.com';
  final _passwordController = TextEditingController();
  final _loginController = TextEditingController();
  bool obscure_password = true;

  void _showerror(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        duration: Duration(seconds: 3),
        backgroundColor: Colors.red,
      ),
    );
  }

  void _login() {
    final login = _loginController.text.trim();
    final password = _passwordController.text;

    if (login.isEmpty || password.isEmpty) {
      _showerror('Fields cannot be empty');
      return;
    }

    if (password.length < 6) {
      _showerror('Password must contain at least 6');
      return;
    }

    if (!login.contains('@') || !login.contains('.')) {
      _showerror('Invalid email address');
      return;
    }

    if (password != _testPassword || login != _testEmail) {
      _showerror('Incorrect email or password');
      return;
    }

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => HomePage()),
    );
  }

  @override
  void dispose() {
    _loginController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF101218),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsetsGeometry.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                const SizedBox(height: 50),

                Container(
                  width: 52,
                  height: 52,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: Color(0xFF6759E8),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: IconButton(
                    onPressed: () {},
                    icon: Icon(Icons.task),
                    color: Colors.white,
                    iconSize: 28,
                  ),
                ),

                const SizedBox(height: 20),

                const Text(
                  'Welcome back',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 8),

                const Text(
                  'Sign in to your TaskFlow account',
                  style: TextStyle(color: Colors.grey, fontSize: 15),
                ),

                const SizedBox(height: 20),

                const Text(
                  'Email',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                ),

                const SizedBox(height: 8),

                TextField(
                  controller: _loginController,
                  key: ValueKey('email'),
                  decoration: InputDecoration(
                    filled: true,
                    fillColor: Color(0xFF1D2029),
                    hintStyle: TextStyle(color: Colors.grey),
                    hintText: 'Enter your email',
                    prefixIcon: Icon(Icons.email_outlined),
                    prefixIconColor: Colors.white,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                      borderSide: BorderSide(color: Color(0xFF353944)),
                    ),
                  ),
                  style: TextStyle(color: Colors.white),
                ),

                const SizedBox(height: 15),

                const Text(
                  'Password',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  ),
                ),

                const SizedBox(height: 8),

                TextField(
                  controller: _passwordController,
                  key: ValueKey('password'),
                  decoration: InputDecoration(
                    filled: true,
                    fillColor: Color(0xFF1D2029),
                    hintStyle: TextStyle(color: Colors.grey),
                    suffixIcon: IconButton(
                      color: Colors.white,
                      key: const ValueKey('toggle_password'),
                      onPressed: () {
                        setState(() {
                          obscure_password = !obscure_password;
                        });
                      },
                      icon: Icon(
                        obscure_password
                            ? Icons.visibility_off
                            : Icons.visibility,
                      ),
                    ),
                    hintText: 'Enter your password',
                    prefixIcon: Icon(Icons.password_outlined),
                    prefixIconColor: Colors.white,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                      borderSide: BorderSide(color: Color(0xFF353944)),
                    ),
                  ),
                  style: TextStyle(color: Colors.white),
                  obscureText: obscure_password,
                ),

                const SizedBox(height: 10),

                Row(
                  children: [
                    Spacer(),

                    TextButton(
                      key: const ValueKey('forgot_password'),
                      onPressed: () {},
                      child: Text(
                        'Forgot password?',
                        style: TextStyle(
                          fontSize: 14,
                          color: Color(0xFF6759E8),
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 15),

                SizedBox(
                  height: 65,
                  width: double.infinity,
                  child: ElevatedButton(
                    key: const ValueKey('login'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Color(0xFF6759E8),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadiusGeometry.circular(8),
                      ),
                    ),
                    onPressed: () {
                      _login();
                    },
                    child: Text(
                      'Sign in',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                Row(
                  children: [
                    Text(
                      "Don't have an account?",
                      style: TextStyle(color: Colors.grey, fontSize: 14),
                    ),

                    TextButton(
                      key: const ValueKey('signup'),
                      onPressed: () {},
                      child: Text(
                        'Sign up',
                        style: TextStyle(
                          color: Color(0xFF6759E8),
                          fontSize: 14,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
