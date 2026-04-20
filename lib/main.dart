import 'package:flutter/material.dart';
import 'package:normal_task/providers/auth_provider.dart';
import 'package:normal_task/providers/task_provider.dart';
import 'package:normal_task/screens/home_screen.dart';
import 'package:normal_task/screens/logoin_screen.dart';
import 'package:normal_task/screens/register_screen.dart';
import 'package:provider/provider.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => AuthProvider()..checkIfPasswordExists(),
        ),
        ChangeNotifierProvider(create: (_) => TaskProvider()),
      ],
      child: const MyApp(),
    ),
    // ChangeNotifierProvider(
    //   create: (_)=> AuthProvider(),
    //     child: ChangeNotifierProvider(
    //         create: (_)=> TaskProvider(),
    //         child: const MyApp() ,),
    // )
  );
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  late AuthProvider authProvider;

  @override
  void initState() {
    super.initState();

    /*authProvider = Provider.of<AuthProvider>(context);
//
    WidgetsBinding.instance.addPostFrameCallback((_){
      authProvider.

    })*/
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Task App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
        useMaterial3: true,
      ),
      home: Consumer<AuthProvider>(
        builder: (context, auth, child) {
          if (auth.isLoading) {
            return const Scaffold(
              body: Center(child: CircularProgressIndicator()),
            );
          }

          if (auth.isLoggedIn) {
            return const HomeScreen();
          }

          if (auth.hasPassword) {
            return const LoginScreen();
          }

          return const RegisterScreen();
        },
      ),
    );
  }
}
