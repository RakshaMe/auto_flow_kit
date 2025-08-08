import 'package:flutter/material.dart';
import 'forgot_password_screen.dart';

class LoginScreen extends StatefulWidget {
  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  String email = '';
  String password = '';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Login")),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [

              SizedBox(height: 20),

              TextFormField(
                decoration: InputDecoration(
                  labelText: 'Email',
                  border: OutlineInputBorder(),
                ),
                onChanged: (val) => email = val,
                validator: (val) => val!.isEmpty ? 'Enter your email' : null,
              ),

              SizedBox(height: 20),

              TextFormField(
                obscureText: true,
                decoration: InputDecoration(
                  labelText: 'Password',
                  border: OutlineInputBorder(),
                ),
                onChanged: (val) => password = val,
                validator: (val) => val!.isEmpty ? 'Enter your password' : null,
              ),

              Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => ForgotPasswordScreen()),
                    );
                  },
                  child: Text('Forgot Password?'),
                ),
              ),

              SizedBox(height: 20),

              ElevatedButton(
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    // do login
                    ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text('Logging in...'))
                    );
                  }
                },
                child: Text("Login"),
              ),

              SizedBox(height: 16),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text("or login with"),
                ],
              ),

              SizedBox(height: 16),

              ElevatedButton.icon(
                onPressed: () {
                  // TODO: Google sign-in
                },
                icon: Icon(Icons.login),
                label: Text("Login with Google"),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white,
                ),
              ),

            ],
          ),
        ),
      ),
    );
  }
}
