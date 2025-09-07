import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
// import 'package:flutter/services.dart';
import 'package:weather_app/MainScreen.dart';
// import 'package:flutter/services.dart';
// import 'package:http/http.dart';

class LoginClass extends StatefulWidget {
  const LoginClass({super.key});

  @override
  State<LoginClass> createState() => _LoginClassState();
}

class _LoginClassState extends State<LoginClass> {
  final TextEditingController _email = TextEditingController();
  final TextEditingController _password = TextEditingController();

  void check() {
    String email = _email.text;
    String password = _password.text;

    if (email.isEmpty || password.isEmpty) {
    } else if (!email.endsWith("@gmail.com")) {
    } else if (password.length < 7) {
    } else {
      changeScreen(context);
    }
    // email.isNotEmpty || password.isNotEmpty
    //     ? changeScreen(context)
    //     : Text("Invalid Data");
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        drawer: DrawerClass(),
        appBar: AppBar(title: Text("Sign In"), centerTitle: true),
        body: Padding(
          padding: const EdgeInsets.fromLTRB(17, 0, 17, 0),
          child: Column(
            children: [
              SizedBox(height: 30),
              TextField(
                controller: _email,
                cursorColor: Colors.black,
                keyboardType: TextInputType.emailAddress,
                style: TextStyle(color: Colors.black),
                decoration: InputDecoration(
                  hintText: "Enter your email",
                  prefixIcon: Icon(Icons.email),
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.green),
                    borderRadius: BorderRadius.circular(5),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.black),
                    borderRadius: BorderRadius.circular(5),
                  ),
                ),
              ),

              const SizedBox(height: 15),

              TextField(
                controller: _password,
                keyboardType: TextInputType.visiblePassword,
                style: TextStyle(color: Colors.black),
                cursorColor: Colors.black,
                decoration: InputDecoration(
                  hintText: "Enter your password",
                  prefixIcon: Icon(Icons.lock),
                  suffixIcon: Icon(Icons.remove_red_eye),
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.green),
                    borderRadius: BorderRadius.circular(5),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.black),
                    borderRadius: BorderRadius.circular(5),
                  ),
                ),
              ),

              SizedBox(height: 30),
              ElevatedButton(
                onPressed: () {
                  check();
                  // changeScreen(context);
                },
                style: const ButtonStyle(
                  foregroundColor: WidgetStatePropertyAll(Colors.white),
                  minimumSize: WidgetStatePropertyAll(
                    Size(double.infinity, 50),
                  ),
                ),
                child: Text("Sign in ", style: TextStyle(color: Colors.green)),
              ),
              SizedBox(height: 20),
              Center(
                child: TextButton(
                  onPressed: () {},
                  child: const Text(
                    "Forgot your password ?",
                    style: TextStyle(color: Colors.green, fontSize: 15),
                  ),
                ),
              ),
              Center(
                child: TextButton(
                  onPressed: () {},
                  child: const Text(
                    "Don't have an account? sign up",
                    style: TextStyle(color: Colors.green, fontSize: 15),
                  ),
                ),
              ),

              SizedBox(height: 25),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Iconss(icon: Icons.access_alarm),
                  Iconss(icon: Icons.music_note_sharp),
                  Iconss(icon: Icons.safety_check),
                  Iconss(icon: Icons.access_alarm),
                  Iconss(icon: Icons.music_note_sharp),
                  Iconss(icon: Icons.safety_check),
                ],
              ),
              Image.asset("assets/stu.jpg", width: 100, height: 100),
            ],
          ),
        ),
      ),
    );
  }
}

class Iconss extends StatelessWidget {
  final IconData icon;

  const Iconss({super.key, required this.icon});

  @override
  Widget build(BuildContext context) {
    return Icon(icon, size: 40);
  }
}

class DrawerClass extends StatelessWidget {
  const DrawerClass({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.fromLTRB(0, 50, 0, 0),
      width: 200,
      color: Colors.white,
      child: Column(
        children: [
          Text(
            "Weather App",
            style: TextStyle(
              color: Colors.black,
              fontWeight: FontWeight.bold,
              fontSize: 25,
            ),
          ),
        ],
      ),
    );
  }
}

void changeScreen(context) {
  Navigator.push(
    context,
    MaterialPageRoute(builder: (context) => MainScreenn()),
  );
}
