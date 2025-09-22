import 'package:demoapp/AdvancedAPIImplementation/ApiServices/apiEndpoint.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show FilteringTextInputFormatter;

class forms extends StatefulWidget {
  const forms({super.key});

  @override
  State<forms> createState() => _formsState();
}

class _formsState extends State<forms> {
  final _formkey = GlobalKey<FormState>();
  final TextEditingController userName = TextEditingController();
  final TextEditingController Emailcontroller = TextEditingController();
  final TextEditingController password = TextEditingController();
  final TextEditingController fName = TextEditingController();
  final TextEditingController lName = TextEditingController();

  final endpointApiClient apisCalls = endpointApiClient();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(50.50),
          child: Form(
            key: _formkey,
            child: Column(
              children: [
                TextFormField(
                  controller: userName,
                  decoration: InputDecoration(
                    labelText: "User Name",
                    hintText: "Enter your User Name",
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.person),
                  ),
                  onChanged: (text) {},
                  onFieldSubmitted: (text) {},
                  validator: (value) {
                    if (value!.isEmpty) {
                      return "please enter your User name";
                    }
                    return null;
                  },
                ),
                SizedBox(height: 10),

                TextFormField(
                  controller: Emailcontroller,
                  decoration: InputDecoration(
                    labelText: "Email",
                    hintText: "Enter your Email",
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.email),
                  ),
                  keyboardType: TextInputType.emailAddress,
                  onChanged: (text) {
                    // print("text changed:$text");
                  },
                  onFieldSubmitted: (text) {},
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "please enter your Email";
                    }
                    return null;
                  },
                ),
                SizedBox(height: 10),
                TextFormField(
                  controller: password,
                  decoration: InputDecoration(
                    labelText: "password",
                    hintText: "Enter your password",
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.phone),
                  ),

                  // keyboardType: TextInputType.phone,
                  // inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                  onChanged: (text) {
                    // print("text changed:$text");
                  },
                  onFieldSubmitted: (text) {
                    //name=text;//if the user is enter the text
                    //print("name:$name");
                  },
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "please enter your password";
                    }
                    return null;
                  },
                ),
                SizedBox(height: 10),
                TextFormField(
                  controller: fName,
                  decoration: InputDecoration(
                    labelText: "First Name",
                    hintText: "Enter your First Name",
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.phone),
                  ),

                  // keyboardType: TextInputType.phone,
                  // inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                  onChanged: (text) {
                    // print("text changed:$text");
                  },
                  onFieldSubmitted: (text) {
                    //name=text;//if the user is enter the text
                    //print("name:$name");
                  },
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "please enter your First Name";
                    }
                    return null;
                  },
                ),
                SizedBox(height: 10),
                TextFormField(
                  controller: lName,
                  decoration: InputDecoration(
                    labelText: "Last Name",
                    hintText: "Enter your Last Name",
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.phone),
                  ),

                  // keyboardType: TextInputType.phone,
                  // inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                  onChanged: (text) {
                    // print("text changed:$text");
                  },
                  onFieldSubmitted: (text) {
                    //name=text;//if the user is enter the text
                    //print("name:$name");
                  },
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "please enter your Last Name";
                    }
                    return null;
                  },
                ),
                SizedBox(height: 10),
                ElevatedButton(
                  onPressed: () {
                    print("click button pressed");
                    if (_formkey.currentState!.validate()) {
                      print("form is validating");

                      apisCalls.studentRegistration(
                        userName.text,
                        Emailcontroller.text,
                        password.text,
                        fName.text,
                        lName.text,
                      );
                    }
                    print("Name: ${userName.text}");
                  },
                  child: Text("Submit"),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
