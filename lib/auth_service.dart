import 'package:http/http.dart' as http;
import 'package:flutter/material.dart';
import 'dart:convert';
import 'config.dart';


//
// Auth service - it makes login and register requests to the server
//


// Login
// Getting input controllers from view and output for seeing response from server
Future<void> login(
  TextEditingController usernameController,
  TextEditingController passwordController,
  {required void Function(String) changeOutput}
) async {

  // Parsing path to login post
  var url = Uri.parse((serverUrl + ':' + port + '/auth/login').toString());

  // Making post to server and record it to var response
  var response = await http.post(
    url,

    // Basic headers for post
    headers: <String, String>{
      'Content-Type': 'application/json; charset=UTF-8',
    },

    // Adding username and password to body and encoding it into json string(server will understand that)
    body: jsonEncode(<String, dynamic>{
      'username': usernameController.text,
      'password': passwordController.text,
    }),
  );

  // Changing output text in main screen just for see what we gonna get
  changeOutput(response.body);
}


// Register
// Getting input controllers from view and output for seeing response from server
Future<void> register(
  TextEditingController usernameController,
  TextEditingController passwordController,
  {required void Function(String) changeOutput}
) async {
  // Parsing path to register post
  var url = Uri.parse((serverUrl + ':' + port + '/auth/register').toString());

  // Making post to server and record it to var response
  var response = await http.post(
    url,

    // Basic headers for post
    headers: <String, String>{
      'Content-Type': 'application/json; charset=UTF-8',
    },

    // Adding username and password to body and encoding it into json string(server will understand that)
    body: jsonEncode(<String, dynamic>{
      'username': usernameController.text,
      'password': passwordController.text,
    }),
  );

  // Changing output text in main screen just for see what we gonna get
  changeOutput(response.body);
}
