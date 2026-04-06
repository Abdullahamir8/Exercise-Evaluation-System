import 'package:flutter/material.dart';
import '../features/auth/ui/login_screen.dart';
import '../features/auth/ui/signup_screen.dart';
import '../features/home_screen/home_screen.dart';
import '../features/exercise_selection/ui/exercise_selection_screen.dart';
import '../features/tutorial/ui/tutorial_screen.dart';
import '../features/recording/ui/record_screen.dart';
import '../features/evaluation/ui/evaluation_screen.dart';
import '../features/feedback/ui/feedback_screen.dart';

class AppRoutes {
  static const home = '/home';
  static const login = '/login';
  static const signup = '/signup';
  static const selection = '/selection';
  static const tutorial = '/tutorial';
  static const recording = '/recording';
  static const evaluation = '/evaluation';
  static const feedback = '/feedback';

  // ✅ Unified route generator
  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case login:
        return MaterialPageRoute(builder: (_) => const LoginScreen());

      case signup:
        return MaterialPageRoute(builder: (_) => const SignupScreen());

      case home:
        return MaterialPageRoute(builder: (_) => const HomeScreen());

      case selection:
        return MaterialPageRoute(builder: (_) => const ExerciseSelectionScreen());

      case tutorial:
        return MaterialPageRoute(builder: (_) => const TutorialScreen());

      case recording:
        return MaterialPageRoute(builder: (_) => const RecordScreen());

      case evaluation:
        final args = settings.arguments as Map<String, dynamic>;
        return MaterialPageRoute(
          builder: (_) => EvaluationScreen(
            exercise: args['exercise'],
            videoPath: args['videoPath'],
          ),
        );

      case feedback:
        final args = settings.arguments as Map<String, dynamic>;
        return MaterialPageRoute(
          builder: (_) => FeedbackScreen(
            exercise: args['exercise'],
            passed: args['passed'],
            feedback: args['feedback'], // ✅ Updated
          ),
        );

      default:
        return MaterialPageRoute(
          builder: (_) => const Scaffold(
            body: Center(child: Text('404 — Page not found')),
          ),
        );
    }
  }
}
