import 'package:flutter/material.dart';
import 'package:shoesphere_app/pages/auth/login.dart';
import 'package:shoesphere_app/services/api_service.dart';

class SignupPage extends StatefulWidget {
  static route() => MaterialPageRoute(builder: (context) => SignupPage());
  const SignupPage({super.key});

  @override
  State<SignupPage> createState() => _SignupPageState();
}

class _SignupPageState extends State<SignupPage> {
  final firstNameController = TextEditingController();
  final lastNameController = TextEditingController();
  final usernameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final formkey=GlobalKey<FormState>();

  @override
  void dispose() {
    firstNameController.dispose();
    lastNameController.dispose();
usernameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    

    super.dispose();
  }
 void signUp() async {
  if (formkey.currentState!.validate()) {
    try {
       final response = await AuthService.signup(
    firstName: firstNameController.text,
    lastName: lastNameController.text,
    username: usernameController.text,
    email: emailController.text,
    password: passwordController.text,
  );

      print(response);

      if (response.containsKey("message")) {
        print("Signup successful");
      } else {
        print("Signup failed");
      }
    } catch (e) {
      print(e);
    }
  }
}

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: EdgeInsetsGeometry.all(15),
        child: Form(
          key: formkey,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                "Signup",
                style: TextStyle(fontSize: 50, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 15),
              TextFormField(controller: firstNameController,decoration: InputDecoration(hintText: 'First Name'),validator: (value){
                if(value!=null && value.trim().isEmpty){return "field can't be empty";}
                return null;
              },
              ),
              const SizedBox(height: 15),
              TextFormField(controller: lastNameController,decoration: InputDecoration(hintText: 'Last Name'),validator: (value){
                if(value!=null && value.trim().isEmpty)return "field can't be empty";
                return null;
              },
              ),
              const SizedBox(height: 15),
              TextFormField(controller: usernameController,decoration: InputDecoration(hintText: 'username'),validator: (value){
                if(value!=null && value.trim().isEmpty)return "field can't be empty";
                return null;
              },
              ),
              const SizedBox(height: 15),
              TextFormField(controller: emailController,decoration: InputDecoration(hintText: 'email'),validator: (value){
                if(value!=null && value.trim().isEmpty)return "field can't be empty";
                return null;
              },
              ),
              const SizedBox(height: 15),
              TextFormField(controller: passwordController,obscureText: true,decoration: InputDecoration(hintText: 'password'),validator: (value){
                if(value!=null && value.trim().isEmpty)return "field can't be empty";
                return null;
              },
              ),

              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: signUp,
                child: Text(
                  "Signup",
                  style: TextStyle(fontSize: 16, color: Colors.white),
                ),
              ),
              const SizedBox(height: 20),
              GestureDetector(
                onTap: () {
                  Navigator.of(context).push(LoginPage.route());
                },
                child: RichText(
                  text: TextSpan(
                    text: "Already have an accunt?",
                    style: Theme.of(context).textTheme.titleMedium,
                    children: [
                      TextSpan(
                        text: "Signin",
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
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
