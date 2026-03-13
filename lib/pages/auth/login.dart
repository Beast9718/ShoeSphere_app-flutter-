import 'package:flutter/material.dart';
import 'package:shoesphere_app/pages/auth/signup.dart';
import 'package:shoesphere_app/services/api_service.dart';

class LoginPage extends StatefulWidget {
  static route()=>MaterialPageRoute(builder: (context)=>LoginPage());
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
   
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
final formkey=GlobalKey<FormState>();
  @override
  void dispose() {
   
    emailController.dispose();
    passwordController.dispose();
    

    super.dispose();
  }
   void signIn() async {
  if (formkey.currentState!.validate()) {
    try {
      final response = await AuthService.login(
    email: emailController.text,
    password: passwordController.text,
  );
      print(response);

      if (response.containsKey("access_token")) {
        print("Login successful");
      } else {
        print("Login failed");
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
                "SIGN IN",
                style: TextStyle(fontSize: 50, fontWeight: FontWeight.bold),
              ),
              
              const SizedBox(height: 15),
              TextFormField(controller:emailController,decoration: InputDecoration(hintText: 'email'),validator: (value){
                if(value!=null && value.trim().isEmpty)return "field can't be empty";
                return null;
              }
              ),
              const SizedBox(height: 15),
              TextFormField(controller: passwordController,obscureText: true,decoration: InputDecoration(hintText: 'password'),validator: (value){
                if(value!=null && value.trim().isEmpty)return "field can't be empty";
                return null;
              }
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: signIn,
                child: Text(
                  "Signin",
                  style: TextStyle(fontSize: 16, color: Colors.white),
                ),
              ),
              const SizedBox(height: 20),
              GestureDetector(
                onTap: (){Navigator.of(context).push(SignupPage.route());},
                child: RichText(
                  text: TextSpan(
                    text: "Don't have an account?",
                    style: Theme.of(context).textTheme.titleMedium,
                    children: [
                      TextSpan(
                        text: "create one",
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
