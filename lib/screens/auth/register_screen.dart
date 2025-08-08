import 'package:flutter/material.dart';
import 'verify_account_screen.dart';

class RegisterScreen extends StatefulWidget {
  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();
  String firstName = '';
  String lastName = '';
  String email = '';
  String password = '';
  String confirmPassword = '';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Register")),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [

              SizedBox(height: 20),

              TextFormField(
                decoration: InputDecoration(
                  labelText: 'First Name',
                  border: OutlineInputBorder(),
                ),
                onChanged: (val) => firstName = val,
                validator: (val) => val!.isEmpty ? 'Enter first name' : null,
              ),

              SizedBox(height: 16),

              TextFormField(
                decoration: InputDecoration(
                  labelText: 'Last Name',
                  border: OutlineInputBorder(),
                ),
                onChanged: (val) => lastName = val,
                validator: (val) => val!.isEmpty ? 'Enter last name' : null,
              ),

              SizedBox(height: 16),

              TextFormField(
                decoration: InputDecoration(
                  labelText: 'Email',
                  border: OutlineInputBorder(),
                ),
                onChanged: (val) => email = val,
                validator: (val) => val!.isEmpty ? 'Enter email' : null,
              ),

              SizedBox(height: 16),

              TextFormField(
                obscureText: true,
                decoration: InputDecoration(
                  labelText: 'Password',
                  border: OutlineInputBorder(),
                ),
                onChanged: (val) => password = val,
                validator: (val) => val!.isEmpty ? 'Enter password' : null,
              ),

              SizedBox(height: 16),

              TextFormField(
                obscureText: true,
                decoration: InputDecoration(
                  labelText: 'Confirm Password',
                  border: OutlineInputBorder(),
                ),
                onChanged: (val) => confirmPassword = val,
                validator: (val) =>
                val != password ? 'Passwords do not match' : null,
              ),

              SizedBox(height: 20),

              ElevatedButton(
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    // proceed to verify account
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => VerifyAccountScreen()),
                    );
                  }
                },
                child: Text("Create Account"),
              ),

              SizedBox(height: 10),

              Text(
                "By continuing, you agree to our Terms of Service and Privacy Policy.",
                style: TextStyle(fontSize: 12),
                textAlign: TextAlign.center,
              ),

            ],
          ),
        ),
      ),
    );
  }
}
