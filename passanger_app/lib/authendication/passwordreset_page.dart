import 'package:flutter/material.dart';
import 'package:passanger_app/authendication/signIn_page.dart';
import 'package:provider/provider.dart';
import 'package:easy_localization/easy_localization.dart';

class reSet extends StatefulWidget {
  const reSet({super.key});

  @override
  State<reSet> createState() => _reSetState();
}

class _reSetState extends State<reSet> {

  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPasswordController = TextEditingController();

  @override
  Widget build(BuildContext context) {

    final auth = context.watch<ResetPasswordController>();

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [

              /// BACK BUTTON
              Row(
                children: [
                  IconButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    icon: const Icon(Icons.arrow_back),
                  ),
                ],
              ),

              const SizedBox(height: 20),

              /// TITLE
              const Text(
                'New Password',
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),

              const SizedBox(height: 10),

              const Text(
                'Your new password must be different\nfrom previously used password',
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.grey),
              ),

              const SizedBox(height: 30),

              /// PASSWORD
              const Align(
                alignment: Alignment.centerLeft,
                child: Text("Password"),
              ),

              const SizedBox(height: 5),

              TextFormField(
                controller: passwordController,
                obscureText: auth.passwordObsecure,
                decoration: InputDecoration(
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                  suffixIcon: IconButton(
                    onPressed: () {
                      auth.togglePasswordVisibility();
                    },
                    icon: Icon(
                      auth.passwordObsecure
                          ? Icons.visibility_off
                          : Icons.visibility,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 20),

              /// CONFIRM PASSWORD
              const Align(
                alignment: Alignment.centerLeft,
                child: Text("Confirm Password"),
              ),

              const SizedBox(height: 5),

              TextFormField(
                controller: confirmPasswordController,
                obscureText: auth.confirmPasswordObsecure,
                decoration: InputDecoration(
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                  suffixIcon: IconButton(
                    onPressed: () {
                      auth.toggleConfirmPasswordVisibility();
                    },
                    icon: Icon(
                      auth.confirmPasswordObsecure
                          ? Icons.visibility_off
                          : Icons.visibility,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 20),

              /// ERROR MESSAGE
              if (auth.errorMessage.isNotEmpty)
                Text(
                  auth.errorMessage,
                  style: const TextStyle(color: Colors.red),
                ),

              const SizedBox(height: 30),

              /// BUTTON
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: () {

                    auth.passwordReset(
                      passwordController.text.trim(),
                      confirmPasswordController.text.trim(),
                    );

                    if (auth.errorMessage.isEmpty) {

                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const SignIn(),
                        ),
                      );
                    }

                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.orange,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                  child: const Text(
                    "Create New Password",
                    style: TextStyle(color: Colors.white, fontSize: 16),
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


class ResetPasswordController extends ChangeNotifier {

  String errorMessage = "";

  bool passwordObsecure = true;
  bool confirmPasswordObsecure = true;

  void togglePasswordVisibility() {
    passwordObsecure = !passwordObsecure;
    notifyListeners();
  }

  void toggleConfirmPasswordVisibility() {
    confirmPasswordObsecure = !confirmPasswordObsecure;
    notifyListeners();
  }

  Future<void> passwordReset(String password, String confirmPassword) async {

    if (password.isEmpty || confirmPassword.isEmpty) {
      errorMessage = "Fields cannot be empty";
      notifyListeners();
      return;
    }

    if (password.length < 8) {
      errorMessage = "Password must contain at least 8 characters";
      notifyListeners();
      return;
    }

    if (password != confirmPassword) {
      errorMessage = "Passwords do not match";
      notifyListeners();
      return;
    }

    errorMessage = "";
    notifyListeners();
  }
}