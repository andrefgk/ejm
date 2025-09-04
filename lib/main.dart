import 'package:flutter/material.dart';

class LoginData {
  String username = "";
  String password = "";
}

void main() => runApp(MyApp());

class MyApp extends StatefulWidget {
  const MyApp({Key? key}) : super(key: key);
  @override
  _MyAppState createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  final LoginData _loginData = LoginData();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Codigo Flutter',
      home: Scaffold(
        appBar: AppBar(title: const Text('Codigo Flutter')),
        body: Padding(
          padding: const EdgeInsets.all(50.0),
          child: Formulario(formKey: _formKey, loginData: _loginData),
        ),
      ),
    );
  }
}

class Formulario extends StatelessWidget {
  const Formulario({
    Key? key,
    required this.formKey,
    required this.loginData,
  }) : super(key: key);

  final GlobalKey<FormState> formKey;
  final LoginData loginData;

  @override
  Widget build(BuildContext context) {
    return Form(
      key: formKey,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          TextFormField(
            keyboardType: TextInputType.emailAddress,
            validator: (inValue) =>
                inValue!.isEmpty ? 'Introduce nombre de usuario' : null,
            onSaved: (inValue) => loginData.username = inValue!,
            decoration: const InputDecoration(
              hintText: 'none@none.com',
              labelText: 'Usuario (eMail)',
            ),
          ),
          TextFormField(
            obscureText: true,
            validator: (inValue) => inValue!.length < 10
                ? 'La contrasena debe tener al menos 10 caracteres'
                : null,
            onSaved: (inValue) => loginData.password = inValue!,
            decoration: const InputDecoration(
              hintText: 'Contrasena',
              labelText: 'Contrasena',
            ),
          ),
          const SizedBox(height: 20),
          ElevatedButton(
            child: const Text('Acceso'),
            onPressed: () {
              if (formKey.currentState!.validate()) {
                formKey.currentState!.save();
                print('Usuario: ${loginData.username}');
                print('Contrasena: ${loginData.password}');
              }
            },
          ),
        ],
      ),
    );
  }
}