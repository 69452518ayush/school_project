import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {

  final _formKey = GlobalKey<FormState>();

  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  bool isLoading = false;
  bool obscurePassword = true;

  Future<void> login() async {

    if (!_formKey.currentState!.validate()) {
      return;
    }

    try {

      setState(() {
        isLoading = true;
      });

      await FirebaseAuth.instance
          .signInWithEmailAndPassword(
        email: emailController.text.trim(),
        password: passwordController.text.trim(),
      );

      ScaffoldMessenger.of(context)
          .showSnackBar(
        const SnackBar(
          content: Text(
            "Login Successful",
          ),
        ),
      );

    } on FirebaseAuthException catch (e) {

      String message = "";

      if (e.code == "user-not-found") {
        message = "User not found";
      }

      else if (e.code == "wrong-password") {
        message = "Wrong password";
      }

      else if (e.code == "invalid-email") {
        message = "Invalid email";
      }

      else {
        message = e.message ?? "Login failed";
      }

      ScaffoldMessenger.of(context)
          .showSnackBar(
        SnackBar(
          content: Text(message),
        ),
      );

    }

    setState(() {
      isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      body: SafeArea(

        child: Padding(

          padding: const EdgeInsets.all(20),

          child: Form(

            key: _formKey,

            child: Column(

              mainAxisAlignment:
              MainAxisAlignment.center,

              children: [

                const Icon(
                  Icons.lock_outline,
                  size: 90,
                ),

                const SizedBox(
                  height: 20,
                ),

                const Text(
                  "Login",
                  style: TextStyle(
                    fontSize: 30,
                    fontWeight:
                    FontWeight.bold,
                  ),
                ),

                const SizedBox(
                  height: 30,
                ),

                TextFormField(

                  controller:
                  emailController,

                  keyboardType:
                  TextInputType.emailAddress,

                  decoration:
                  InputDecoration(

                    labelText:
                    "Email",

                    prefixIcon:
                    const Icon(
                      Icons.email,
                    ),

                    border:
                    OutlineInputBorder(
                      borderRadius:
                      BorderRadius.circular(
                        15,
                      ),
                    ),
                  ),

                  validator: (value){

                    if(value!.isEmpty){
                      return "Enter Email";
                    }

                    if(!RegExp(
                      r'^[\w-\.]+@([\w-]+\.)+[\w]{2,4}$',
                    ).hasMatch(value)){

                      return "Enter valid email";
                    }

                    return null;
                  },
                ),

                const SizedBox(
                  height: 15,
                ),

                TextFormField(

                  controller:
                  passwordController,

                  obscureText:
                  obscurePassword,

                  decoration:
                  InputDecoration(

                    labelText:
                    "Password",

                    prefixIcon:
                    const Icon(
                      Icons.lock,
                    ),

                    suffixIcon:
                    IconButton(

                      icon: Icon(

                        obscurePassword
                            ? Icons.visibility
                            : Icons.visibility_off,
                      ),

                      onPressed: () {

                        setState(() {

                          obscurePassword =
                          !obscurePassword;

                        });

                      },
                    ),

                    border:
                    OutlineInputBorder(
                      borderRadius:
                      BorderRadius.circular(
                        15,
                      ),
                    ),
                  ),

                  validator: (value){

                    if(value!.isEmpty){
                      return "Enter password";
                    }

                    if(value.length < 6){
                      return "Minimum 6 characters";
                    }

                    return null;
                  },
                ),

                const SizedBox(
                  height: 25,
                ),

                SizedBox(

                  width:
                  double.infinity,

                  height: 55,

                  child:
                  ElevatedButton(

                    onPressed:
                    isLoading
                        ? null
                        : login,

                    child:
                    isLoading
                        ? const CircularProgressIndicator()
                        : const Text(
                      "Login",
                      style: TextStyle(
                        fontSize: 18,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}