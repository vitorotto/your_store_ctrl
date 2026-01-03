import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:provider/provider.dart';

// Firebase settings
import 'firebase_options.dart';

// Repositories
import 'package:your_store_ctrl/src/repositories/auth_repository.dart';
import 'package:your_store_ctrl/src/repositories/store_repository.dart';

// ViewModels
import 'package:your_store_ctrl/src/viewmodels/login_viewmodel.dart';
import 'package:your_store_ctrl/src/viewmodels/register_viewmodel.dart';

// Views
import 'package:your_store_ctrl/src/views/auth/login_view.dart';
import 'package:your_store_ctrl/src/views/home/home_view.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Init firebase before run app
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        // Repos
        Provider<AuthRepository>(create: (_) => AuthRepository()),
        Provider<StoreRepository>(create: (_) => StoreRepository()),

        // ViewModels
        // LoginViewModel
        ChangeNotifierProvider<LoginViewModel>(
          create: (context) => LoginViewModel(context.read<AuthRepository>()),
        ),

        // RegisterViewModel
        ChangeNotifierProvider<RegisterViewModel>(
          create: (context) => RegisterViewModel(
            context.read<AuthRepository>(),
            context.read<StoreRepository>(),
          ),
        ),
      ],
      child: MaterialApp(
        title: 'Gestão Loja',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(primarySwatch: Colors.blue, useMaterial3: true),
        // Set the "AuthWrapper" as home for manage auto login flow
        home: const AuthWrapper(),
      ),
    );
  }
}

// --- AuthWrapper ---
// Chose which screen show based on user state logged or not
class AuthWrapper extends StatelessWidget {
  const AuthWrapper({super.key});

  @override
  Widget build(BuildContext context) {
    // We access the AuthRepository to listen the authentication stream auth
    final authRepository = Provider.of<AuthRepository>(context, listen: false);

    return StreamBuilder(
      stream: authRepository.authStateChanges, // Getter from AuthRepository
      builder: (context, snapshot) {
        // if is loading (verifying token)...
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }

        // if has data (User logged)...
        if (snapshot.hasData) {
          return const HomeView();
        }

        // if hasn't data (user out)...
        return const LoginView();
      },
    );
  }
}
