import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import '../components/my_textfield.dart';
import '../components/my_buttons.dart';
import '../helpers/validators.dart';
import 'package:fluttertoast/fluttertoast.dart';

void displayAToast(String message) {
  Fluttertoast.showToast(
    msg: message,
    toastLength: Toast.LENGTH_SHORT,
    gravity: ToastGravity.CENTER,
    timeInSecForIosWeb: 1,
    backgroundColor: Colors.red,
    textColor: Colors.white,
    fontSize: 16.0,
  );
}

class SignupScreen extends StatelessWidget {
  final TextEditingController userController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController pwdController = TextEditingController();
  final TextEditingController confirmPwdController = TextEditingController();

  GlobalKey<FormState> keyFormState = GlobalKey<FormState>();

  SignupScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // appBar: AppBar(title: Text('Signup')),
      body: SingleChildScrollView(
        // padding: EdgeInsets.all(16),
        child: Container(
          // height: MediaQuery.of(context).size.height ,
          margin: EdgeInsets.symmetric(horizontal: 20),
          child: Form(
            key: keyFormState,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              // verticalDirection: VerticalDirection.down,
              children: [
                const SizedBox(height: 35),
                Text(
                  "Create your account",
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 20),
                MyTextField(
                  hintText: 'Username',
                  isObscure: false,
                  icon: Icon(Icons.person),
                  controller: userController,
                  validator: (value) => usernameValidationFct(value),
                ),
                SizedBox(height: 20),
                MyTextField(
                  hintText: 'Email',
                  controller: emailController,
                  icon: Icon(Icons.email),
                  validator: (value) => emailValidationFct(value),
                ),
                SizedBox(height: 20),
                MyTextField(
                  hintText: 'Password',
                  controller: pwdController,
                  isObscure: true,
                  icon: Icon(Icons.lock),
                  validator: (value) => pwdValidationFct(value),
                ),
                SizedBox(height: 20),
                MyTextField(
                  hintText: 'Confirm Password',
                  controller: confirmPwdController,
                  isObscure: true,
                  icon: Icon(Icons.lock),
                  validator: (value) {
                    if (value != pwdController.text) {
                      return 'Passwords do not match';
                    } else if (value!.isEmpty) {
                      return 'Password Can\'t be empty';
                    }
                    return null;
                  },
                ),
                SizedBox(height: 20),
                MyElevatedButton(
                  buttonLabel: 'Signup',
onPressed: () async {
  if (keyFormState.currentState!.validate()) {
    try {
      // إنشاء الحساب في فايربيز
      await FirebaseAuth.instance.createUserWithEmailAndPassword(
        email: emailController.text.trim(),
        password: pwdController.text,
      );

      displayAToast("Account created successfully!");

      // الانتقال مباشرة للصفحة الرئيسية
      Navigator.pushReplacementNamed(context, "HomeScreen");
      
    } on FirebaseAuthException catch (e) {
      if (e.code == 'weak-password') {
        displayAToast("The password is too weak.");
      } else if (e.code == 'email-already-in-use') {
        displayAToast("This email is already in use.");
      } else {
        displayAToast(e.message ?? "Error occurred");
      }
    }
  }
},               ),
                SizedBox(height: 15),
                Text("OR"),
                SizedBox(height: 15),
                MyElevatedButton(
                  buttonLabel: "Sign with Google",
                  onPressed: () {},
                ),
                SizedBox(height: 25),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text("Already have an account"),
                    MyTextButton(
                      buttonLabel: "Login",
                      onPressed: () {
                        Navigator.pushReplacementNamed(context, "LoginScreen");
                      },
                    ),
                  ],
                ),
                const SizedBox(height: 10),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
