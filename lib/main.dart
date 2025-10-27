import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'firebase_options.dart';
import 'home_page.dart';
import 'login_page.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  try {
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );
    // Print some diagnostics to help debug `configuration-not-found` errors
    // (these will appear in the device/IDE console)
    print('Firebase initialized successfully.');
    try {
      // Print list of initialized apps
      print('Firebase.apps: ${Firebase.apps}');
    } catch (e) {
      print('Could not read Firebase.apps: $e');
    }
    try {
      final opts = DefaultFirebaseOptions.currentPlatform;
      // Print the options object to inspect which platform config is being used.
      print('Used FirebaseOptions: $opts');
    } catch (e) {
      print('Could not read DefaultFirebaseOptions: $e');
    }
  } catch (e, st) {
    // If initialization fails, we surface the full error + stacktrace so the logs
    // will help pinpoint issues like missing configuration or platform mismatches.
    print('Firebase.initializeApp error: $e');
    print(st);
  }

  runApp(const MyApp());
}

Future<void> registrarUsuarioPrueba() async {
  try {
    final email = 'usuario@ejemplo.com';
    final password = '12345678';

    // Intentar registrar
    UserCredential userCredential = await FirebaseAuth.instance
        .createUserWithEmailAndPassword(email: email, password: password);

    print('Usuario registrado: ${userCredential.user?.email}');
  } on FirebaseAuthException catch (e) {
    if (e.code == 'email-already-in-use') {
      print('El usuario ya existe');
    } else if (e.code == 'weak-password') {
      print('La contraseña es muy débil');
    } else {
      print('Error: ${e.message}');
    }
  }
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const AuthGate(),
    );
  }
}

class AuthGate extends StatelessWidget {
  const AuthGate({super.key});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<User?>(
      stream: FirebaseAuth.instance.authStateChanges(),
      builder: (context, snap) {
        if (snap.connectionState == ConnectionState.waiting) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }
        final user = snap.data;
        if (user != null) return const HomePage();
        return const LoginPage();
      },
    );
  }
}
