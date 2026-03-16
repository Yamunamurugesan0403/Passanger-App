import 'package:flutter/material.dart';
import 'package:passanger_app/authendication/create_account.dart';
import 'package:passanger_app/authendication/passwordreset_page.dart';
import 'package:passanger_app/profile.dart';
import 'package:provider/provider.dart';

class SignIn extends StatefulWidget {
  const SignIn({super.key});

  @override
  State<SignIn> createState() => _SignInState();
}

class _SignInState extends State<SignIn> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      context.read<AuthController>().errorMessage = "";
    });
  }

  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthController>();
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.all(20),
            child: Column(
              children: [
                SizedBox(height: 80),

                Text(
                  'Sign In',
                  style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold,
                    fontFamily: "Merriweather",
                  ),
                ),

                SizedBox(height: 10),

                Text(
                  "Hi! Welcome back, you've been missed",
                  style: TextStyle(color: Colors.grey, fontSize: 15),
                ),

                SizedBox(height: 80),

                Form(
                  key: _formKey,
                  child: Column(
                    children: [
                      TextFormField(
                        controller: emailController,
                        decoration: InputDecoration(
                          labelText: 'Email',
                          hintText: 'example@gmail.com',
                          prefixIcon: Icon(Icons.email_outlined),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                      ),

                      SizedBox(height: 20),

                      TextFormField(
                        controller: passwordController,
                        obscureText: auth.isObsecureText,
                        decoration: InputDecoration(
                          labelText: 'Password',
                          hintText: 'Enter your password',
                          suffixIcon: IconButton(
                            onPressed: () {
                              auth.togglePasswordVisibility();
                            },
                            icon: Icon(
                              auth.isObsecureText
                                  ? Icons.visibility_off
                                  : Icons.visibility,
                            ),
                          ),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                      ),

                      SizedBox(height: 10),

                      Align(
                        alignment: Alignment.centerRight,
                        child: TextButton(
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(builder: (_) => reSet()),
                            );
                          },
                          child: Text(
                            'Forgot Password?',
                            style: TextStyle(color: Colors.orange),
                          ),
                        ),
                      ),

                      SizedBox(height: 20),

                      if (auth.errorMessage.isNotEmpty)
                        Text(
                          auth.errorMessage,
                          style: TextStyle(color: Colors.red),
                        ),

                      SizedBox(
                        width: double.infinity,
                        height: 50,
                        child: ElevatedButton(
                          onPressed: ()async{
                           await auth.login(
                              emailController.text,
                              passwordController.text,
                            );
                            if (auth.errorMessage.isEmpty) {
                              Navigator.push(
                                context,
                                MaterialPageRoute(builder: (_) => Profile()),
                              );
                            }
                          },

                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.orange,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(50),
                            ),
                          ),
                          child: Text(
                            'Sign In',
                            style: TextStyle(color: Colors.white, fontSize: 16),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                SizedBox(height: 30),

                Row(
                  children: [
                    Expanded(child: Divider()),
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 10),
                      child: Text(
                        'Or sign in with',
                        style: TextStyle(color: Colors.grey),
                      ),
                    ),
                    Expanded(child: Divider()),
                  ],
                ),

                SizedBox(height: 50),

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    CircleAvatar(
                      backgroundColor: Colors.white,
                      radius: 20,
                      child: Image.asset('assets/images/apple_icon.png',),
                    ),
                    CircleAvatar(
                      backgroundColor: Colors.white,
                      radius: 20,
                      child: Image.asset('assets/images/google_icon.png'),
                    ),
                    CircleAvatar(
                      backgroundColor: Colors.white,
                      radius: 20,
                      child: Image.asset('assets/images/facebook_icon.png'),
                    ),
                  ],
                ),

                SizedBox(height: 80),

                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text("Don't have an account? "),
                    TextButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (_) => signUp()),
                        );
                      },
                      child: Text(
                        'Sign Up',
                        style: TextStyle(color: Colors.orange),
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

class AuthController extends ChangeNotifier {
  String errorMessage = "";
  bool isObsecureText = true;

  void togglePasswordVisibility() {
    isObsecureText = !isObsecureText;
    notifyListeners();
  }

  Future<void> login(String email, String password) async {
    if (email.isEmpty || password.isEmpty) {
      errorMessage = "Please enter email and password";
      notifyListeners();
      return;
    }
    if(!email.contains("@")){
      errorMessage ="Invalid email";
      notifyListeners();
      return;
    }

    if (password.length<8){
      errorMessage ="Password contains at least 8 characters";
      notifyListeners();
      return;
    }
    errorMessage="";
    notifyListeners();
  }
}
