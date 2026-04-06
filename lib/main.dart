import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'config/app_routes.dart';
import 'config/api_config.dart';

// Feature imports
import 'features/splash_screen/splash_screen.dart';
import 'features/auth/ui/login_screen.dart';
import 'features/auth/ui/signup_screen.dart';
import 'features/home_screen/home_screen.dart';
import 'features/exercise_selection/ui/exercise_selection_screen.dart';
import 'features/tutorial/ui/tutorial_screen.dart';
import 'features/recording/ui/record_screen.dart';
import 'features/evaluation/ui/evaluation_screen.dart';
import 'features/feedback/ui/feedback_screen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(); // Initialize Firebase
  await ApiConfig.initialize();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Exercise Evaluation App',
      theme: ThemeData(
        primaryColor: const Color(0xFF1D9FA9),
        scaffoldBackgroundColor: Colors.white,
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF1D9FA9),
          elevation: 0,
        ),
      ),

      // Start from Splash Screen
      initialRoute: '/splash',

      // Static routes (screens without arguments)
      routes: {
        '/splash': (context) => const SplashScreen(),
        '/login': (context) => const LoginScreen(),
        '/signup': (context) => const SignupScreen(),
        '/home': (context) => const HomeScreen(),
        AppRoutes.selection: (context) => const ExerciseSelectionScreen(),
        AppRoutes.tutorial: (context) => const TutorialScreen(),
        AppRoutes.recording: (context) => const RecordScreen(),
      },

      // Dynamic routes (screens with arguments)
      onGenerateRoute: (settings) {
        if (settings.name == AppRoutes.evaluation) {
          final args = settings.arguments as Map<String, dynamic>;
          return MaterialPageRoute(
            builder: (_) => EvaluationScreen(
              exercise: args['exercise'],
              videoPath: args['videoPath'],
            ),
          );
        }

        if (settings.name == AppRoutes.feedback) {
          final args = settings.arguments as Map<String, dynamic>;
          return MaterialPageRoute(
            builder: (_) => FeedbackScreen(
              exercise: args['exercise'],
              passed: args['passed'],
              feedback: args['feedback'],
            ),
          );
        }

        // Unknown route fallback
        return MaterialPageRoute(
          builder: (_) => const Scaffold(
            body: Center(
              child: Text(
                '404 — Page Not Found',
                style: TextStyle(fontSize: 18),
              ),
            ),
          ),
        );
      },
    );
  }
}
