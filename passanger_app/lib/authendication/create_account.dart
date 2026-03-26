import 'package:flutter/material.dart';
import 'package:passanger_app/authendication/signIn_page.dart';
import 'package:passanger_app/Complete_profile.dart';
import 'package:provider/provider.dart';
import 'package:easy_localization/easy_localization.dart';

class signUp extends StatefulWidget {
  const signUp({super.key});

  @override
  State<signUp> createState() => _signUpState();
}

class _signUpState extends State<signUp> {
  bool obsecureText = true;
  final TextEditingController nameController=TextEditingController();
  final TextEditingController emailcontroller = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
 @override
 void initState(){
   super.initState();
   Future.microtask((){
     context.read<AuthController>().errorMessage="";
   });
 }

  @override
  Widget build(BuildContext context) {
   final auth =context.watch<accountController>();
    return Scaffold(
      body: SingleChildScrollView(
        child: SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              SizedBox(height: 50),
              Center(
                child: Column(
                  children: [
                    Text(
                      'Create Account'.tr(),
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: 25,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 10),
                    Text(
                      'Fill your information below or register \n with  your social account.'.tr(),
                      style: TextStyle(color: Colors.grey, fontSize: 15),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
              SizedBox(height: 20),

              //NAME

              Container(
                width: 400,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Name'.tr()),
                    TextFormField(
                      controller: nameController,
                      decoration: InputDecoration(
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    ),


                    SizedBox(height: 20),

                    //EMAIL

                    Text('Email'.tr()),
                    TextFormField(
                      controller: emailcontroller,
                      decoration: InputDecoration(
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    ),


                    SizedBox(height: 20),

                    //PASSWORD

                    Text('Password'.tr()),
                    TextFormField(
                      obscureText: obsecureText,
                      controller: passwordController,
                      decoration: InputDecoration(
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    ),


                    SizedBox(height: 20),

                    if(auth.errorMessage.isNotEmpty)
                      Text(auth.errorMessage,
                      style: TextStyle(color: Colors.red),),


                    Row(
                      children: [
                        SizedBox(height: 10, width: 10),
                        Checkbox(
                          value:auth.isChecked,
                          activeColor: Colors.orange,
                          shape: RoundedRectangleBorder(),
                          onChanged: (value) {
                            auth.togglecheckbox( value!);
                          },
                        ),
                        RichText(
                          text: TextSpan(
                            text: 'Agree with '.tr(),
                            style: TextStyle(color: Colors.black, fontSize: 20),
                            children: [
                              TextSpan(
                                text: 'Terms & Condition'.tr(),
                                style: TextStyle(
                                  color: Colors.orange,
                                  fontSize: 20,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),


                    //BUTTON


                    SizedBox(height: 10),
                    Container(
                      margin: EdgeInsets.all(20),
                      height: 50,
                      width: 500,
                      child: ElevatedButton(
                        onPressed: ()  {
                          auth.create(
                            nameController.text,
                               emailcontroller.text,
                              passwordController.text,
                          );
                          if (auth.errorMessage.isEmpty){
                            Navigator.pushReplacement(context,
                                MaterialPageRoute(builder: (_)=>Profile()),
                            );
                          }
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.orange,
                          minimumSize: Size(500, 50),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(20),
                          ),
                        ),
                        child: Text(
                          'Sign Up'.tr(),
                          style: TextStyle(color: Colors.white),
                        ),
                      ),
                    ),
                    SizedBox(height: 10),
                    Row(
                      children: [
                        Padding(padding: EdgeInsets.only(right: 10, left: 10)),
                        Expanded(
                          child: Divider(thickness: 1, color: Colors.grey),
                        ),
                        Padding(
                          padding: EdgeInsets.all(10),
                          child: Text(
                            'Or sign in with'.tr(),
                            style: TextStyle(color: Colors.grey, fontSize: 15),
                          ),
                        ),
                        Expanded(
                          child: Divider(thickness: 1, color: Colors.grey),
                        ),
                      ],
                    ),
                    SizedBox(height: 20),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        CircleAvatar(
                          backgroundColor: Colors.white,
                          maxRadius: 25,
                          child: Image.asset('assets/images/apple_icon.png'),
                        ),
                        CircleAvatar(
                          backgroundColor: Colors.white,
                          maxRadius: 25,
                          child: Image.asset('assets/images/google_icon.png'),
                        ),
                        CircleAvatar(
                          backgroundColor: Colors.white,
                          maxRadius: 25,
                          child: Image.asset('assets/images/facebook_icon.png'),
                        ),
                      ],
                    ),
                    SizedBox(height: 20),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text("Don't have an account ?".tr()),
                        TextButton(
                          onPressed: () {
                            Navigator.pushReplacement(
                              context,
                              MaterialPageRoute(builder: (_) => Profile()),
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
            ],
          ),
        ),
      ),
    );
  }
}

class accountController extends ChangeNotifier{
  String errorMessage="";
  bool isObsecureText = true;

  //checkbox
  bool isChecked=false;
  void togglecheckbox(bool value){
    isChecked=value;
    notifyListeners();
  }
  void tooglePasswordVisibility (){
    isObsecureText =! isObsecureText;
    notifyListeners();
}
Future<void>create(String name, String email, String password)async{
    if(name.isEmpty || email.isEmpty || password.isEmpty){
      errorMessage ="Please fill all the fields";
      notifyListeners();
      return;
    }
    if (password.length<8){
      errorMessage ="password must be container 8 characters";
      notifyListeners();
      return;
    }

    if(!email.contains("@")){
      errorMessage="Invalid email";
      notifyListeners();
      return;
    }

errorMessage ="";
    notifyListeners();
}
}
