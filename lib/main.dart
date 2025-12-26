import 'package:flutter/material.dart';
import 'auth_service.dart';


// Login screen, just layout and using auth_service.dart in buttons, inputs and etc

void main() {
  runApp(const AuthenticationApp());
}

class AuthenticationApp extends StatelessWidget {
  const AuthenticationApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Authentication',
      theme: ThemeData(colorScheme: .fromSeed(seedColor: const Color.fromARGB(255, 250, 242, 248))),
      home: const AuthenticationAppPage(),
    );
  }
}

class AuthenticationAppPage extends StatefulWidget {
  const AuthenticationAppPage({super.key});

  @override
  State<AuthenticationAppPage> createState() => AuthenticationAppPageState();
}

class AuthenticationAppPageState extends State<AuthenticationAppPage> {
  final ScrollController _scrollController = ScrollController();

  String output = " ";

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  TextEditingController usernameController = TextEditingController();
  TextEditingController passwordContoller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Container(
          height: 500,
          width: 500,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            mainAxisAlignment: MainAxisAlignment.center,

            children: [
              TextField(
                decoration: InputDecoration(hintText: "Username"),
                style: TextStyle(fontSize: 22, color: Colors.blue),
                textAlign: .center,
                controller: usernameController,
              ),
              TextField(
                decoration: InputDecoration(hintText: "Password"),
                style: TextStyle(fontSize: 22, color: Colors.blue),
                textAlign: .center,
                controller: passwordContoller,
              ),
              TextButton(
                style: ButtonStyle(
                  foregroundColor: MaterialStateProperty.all<Color>(
                    Colors.blue,
                  ),
                ),
                onPressed: () {
                  login(usernameController, passwordContoller,     
                    changeOutput: (value) {
                      setState(() {
                      output = value;
                    });});
                },
                child: Text('Log-in'),
              ),

              TextButton(
                style: ButtonStyle(
                  foregroundColor: MaterialStateProperty.all<Color>(
                    Colors.blue,
                  ),
                ),
                onPressed: () {
                  register(usernameController, passwordContoller,     
                    changeOutput: (value) {
                      setState(() {
                          output = value;
                        });
                      }
                    );
                },
                child: Text('Register'),
              ),
              Text("output:"),
              SizedBox(
                height: 200,
                  child: Scrollbar(
                    controller: _scrollController,
                    thumbVisibility: true,
                      child: SingleChildScrollView(
                        controller: _scrollController,
                        child: Text(output),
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
