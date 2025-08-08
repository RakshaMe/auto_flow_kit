import 'package:flutter/material.dart';

class CreateNewPasswordScreen extends StatefulWidget {
  @override
  State<CreateNewPasswordScreen> createState() => _CreateNewPasswordScreenState();
}

class _CreateNewPasswordScreenState extends State<CreateNewPasswordScreen> {
  final _formKey = GlobalKey<FormState>();
  String password = '';
  String confirmPassword = '';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Create New Password")),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [

              SizedBox(height: 20),
              Text("Please enter and confirm your new password."),

              SizedBox(height: 20),

              TextFormField(
                obscureText: true,
                decoration: InputDecoration(
                  labelText: 'Password',
                  border: OutlineInputBorder(),
                ),
                onChanged: (val) => password = val,
                validator: (val) => val!.isEmpty ? 'Enter new password' : null,
              ),

              SizedBox(height: 16),

              TextFormField(
                obscureText: true,
                decoration: InputDecoration(
                  labelText: 'Confirm Password',
                  border: OutlineInputBorder(),
                ),
                onChanged: (val) => confirmPassword = val,
                validator: (val) => val != password ? 'Passwords do not match' : null,
              ),

              SizedBox(height: 20),

              ElevatedButton(
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    // proceed to login after password reset
                    ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text("Password reset successful!"))
                    );
                  }
                },
                child: Text("Reset Password"),
              ),

            ],
          ),
        ),
      ),
    );
  }
}
