import 'package:flutter/material.dart';
import 'package:passanger_app/authendication/create_account.dart';
import 'package:passanger_app/authendication/passwordreset_page.dart';
import 'package:passanger_app/current_location.dart';
import 'package:provider/provider.dart';
import 'package:easy_localization/easy_localization.dart';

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
       floatingActionButton: Consumer<LangProvider>(
    builder: (context, lang, child) {
      return FloatingActionButton.extended(
        onPressed: () {
          context.read<LangProvider>().toggleLanguage(context);
        },
        backgroundColor: Colors.orange,
        label: Text(
          lang.isTamil ? "EN" : "தமிழ்",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
      );
    },
  ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.all(20),
            child: Column(
              children: [
                SizedBox(height: 80),

                Text(
                  'Sign In'.tr(),
                  style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold,
                    fontFamily: "Merriweather",
                  ),
                ),

                SizedBox(height: 10),

                Text(
                  "Hi! Welcome back, you've been missed".tr(),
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
                          labelText: 'Email'.tr(),
                          hintText: 'example@gmail.com'.tr(),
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
                          labelText: 'Password'.tr(),
                          hintText: 'Enter your password'.tr(),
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
                            'Forgot Password?'.tr(),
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

                        //SIGN IN BUTTON
                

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
                                MaterialPageRoute(builder: (_) =>CurrentLocation()),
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
                            'Sign In'.tr(),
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
                        'Or sign in with'.tr(),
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
                    Text("Don't have an account? ".tr()),
                    TextButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (_) => signUp()),
                        );
                      },
                      child: Text(
                        'Sign Up'.tr(),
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
      errorMessage = "Please enter email and password".tr();
      notifyListeners();
      return;
    }
    if(!email.contains("@")){
      errorMessage ="Invalid email".tr();
      notifyListeners();
      return;
    }

    if (password.length<8){
      errorMessage ="Password contains at least 8 characters".tr();
      notifyListeners();
      return;
    }
    errorMessage="";
    notifyListeners();
  }
}

class LangProvider extends ChangeNotifier {
  bool isTamil = false;

  void toggleLanguage(BuildContext context) {
    isTamil = !isTamil;
    if (isTamil) {
      context.setLocale(Locale('ta'));
    } else {
      context.setLocale(Locale('en'));
    }
    notifyListeners();
  }
}
