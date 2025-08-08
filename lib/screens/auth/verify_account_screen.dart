import 'package:flutter/material.dart';

class VerifyAccountScreen extends StatefulWidget {
  @override
  State<VerifyAccountScreen> createState() => _VerifyAccountScreenState();
}

class _VerifyAccountScreenState extends State<VerifyAccountScreen> {
  final _formKey = GlobalKey<FormState>();
  String code = '';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Verify Account")),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [

              SizedBox(height: 20),
              Text(
                "Code has been sent to your email. Please verify your account.",
                style: TextStyle(fontSize: 14),
              ),

              SizedBox(height: 16),

              TextFormField(
                decoration: InputDecoration(
                  labelText: '6 Digit Code',
                  border: OutlineInputBorder(),
                ),
                onChanged: (val) => code = val,
                validator: (val) => val!.isEmpty ? 'Enter code' : null,
              ),

              SizedBox(height: 20),

              ElevatedButton(
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    // verify code
                    ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text("Code Verified!"))
                    );
                  }
                },
                child: Text("Verify Account"),
              ),

              SizedBox(height: 10),
              TextButton(
                onPressed: () {
                  // resend code
                },
                child: Text("Didn't Receive Code? Resend Code"),
              ),

            ],
          ),
        ),
      ),
    );
  }
}
