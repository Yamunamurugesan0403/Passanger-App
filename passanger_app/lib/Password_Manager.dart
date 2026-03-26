import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class PasswordManagerPage extends StatefulWidget {
  const PasswordManagerPage({super.key});

  @override
  State<PasswordManagerPage> createState() => _PasswordManagerPageState();
}

class _PasswordManagerPageState extends State<PasswordManagerPage> {
  // Controllers for the input fields
  final TextEditingController newPasswordController = TextEditingController();
  final TextEditingController confirmPasswordController = TextEditingController();

  @override
  void dispose() {
    newPasswordController.dispose();
    confirmPasswordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Listen to the provider
    final provider = context.watch<PasswordManagerProvider>();

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              // --- Header ---
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
                child: Row(
                  children: [
                    IconButton(
                      onPressed: () => Navigator.pop(context),
                      icon: const Icon(Icons.arrow_back),
                    ),
                    const Expanded(
                      child: Text(
                        "Password Manager",
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    const SizedBox(width: 40),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              // --- Form Fields ---
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  children: [
                    // New Password Field
                    TextField(
                      controller: newPasswordController,
                      obscureText: provider.passwordObsecure,
                      decoration: InputDecoration(
                        labelText: "New Password",
                        hintText: "Enter new password",
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(20),
                        ),
                        suffixIcon: IconButton(
                          onPressed: () => provider.togglePasswordVisibility(),
                          icon: Icon(
                            provider.passwordObsecure
                                ? Icons.visibility_off
                                : Icons.visibility,
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 20),

                    // Confirm Password Field
                    TextField(
                      controller: confirmPasswordController,
                      obscureText: provider.confirmPasswordObsecure,
                      decoration: InputDecoration(
                        labelText: "Confirm Password",
                        hintText: "Re-type new password",
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(20),
                        ),
                        suffixIcon: IconButton(
                          onPressed: () => provider.toggleConfirmPasswordVisibility(),
                          icon: Icon(
                            provider.confirmPasswordObsecure
                                ? Icons.visibility_off
                                : Icons.visibility,
                          ),
                        ),
                      ),
                    ),

                    // --- Error Message Display ---
                    // This will now show because it's uncommented
                    if (provider.errorMessage.isNotEmpty)
                      Padding(
                        padding: const EdgeInsets.only(top: 20),
                        child: Text(
                          provider.errorMessage,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            color: Colors.red,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),

      // --- Bottom Button Section ---
      bottomNavigationBar: Container(
        height: 100,
        width: double.infinity,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
          boxShadow: [
            BoxShadow(
              spreadRadius: 3,
              blurRadius: 10,
              color: Colors.black.withOpacity(0.1),
              offset: const Offset(0, -4),
            )
          ],
        ),
        padding: const EdgeInsets.all(20),
        child: SizedBox(
          width: double.infinity,
          height: 50,
          child: ElevatedButton(
            onPressed: () {
              // Trigger the validation logic in Provider
              provider.passwordReset(
                newPasswordController.text,
                confirmPasswordController.text,
              );

              // If validation passes (no error message), you can proceed
              if (provider.errorMessage.isEmpty && newPasswordController.text.isNotEmpty) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Password updated successfully!")),
                );
                Navigator.pop(context);
              }
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.orange,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(15),
              ),
            ),
            child: const Text(
              "Update Password",
              style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold),
            ),
          ),
        ),
      ),
    );
  }
}

class PasswordManagerProvider extends ChangeNotifier {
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

  void passwordReset(String password, String confirmPassword) {
    // Reset error message first
    errorMessage = "";

    if (password.isEmpty || confirmPassword.isEmpty) {
      errorMessage = "Fields cannot be empty";
    } else if (password.length < 8) {
      errorMessage = "Password must contain at least 8 characters";
    } else if (password != confirmPassword) {
      errorMessage = "Passwords do not match";
    } else {
      errorMessage = ""; // Success case
    }
    
    notifyListeners();
  }
}
