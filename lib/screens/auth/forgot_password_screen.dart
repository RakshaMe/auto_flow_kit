import 'package:flutter/material.dart';
import 'verify_account_screen.dart';

class ForgotPasswordScreen extends StatefulWidget {
  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  final _formKey = GlobalKey<FormState>();
  String email = '';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Forgot Password")),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [

              SizedBox(height: 20),

              Text("We will send you an email with reset instructions."),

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

              ElevatedButton(
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => VerifyAccountScreen()),
                    );
                  }
                },
                child: Text("Send Reset Instructions"),
              ),

            ],
          ),
        ),
      ),
    );
  }
}
