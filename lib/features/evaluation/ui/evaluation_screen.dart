import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:http_parser/http_parser.dart';
import '../../../config/api_config.dart';
import '../../feedback/ui/feedback_screen.dart';

class EvaluationScreen extends StatefulWidget {
  final String exercise;
  final String videoPath;

  const EvaluationScreen({
    super.key,
    required this.exercise,
    required this.videoPath,
  });

  @override
  State<EvaluationScreen> createState() => _EvaluationScreenState();
}

class _EvaluationScreenState extends State<EvaluationScreen> {
  bool _isLoading = true;
  String _errorMessage = '';

  @override
  void initState() {
    super.initState();
    _uploadVideoForEvaluation();
  }

  Future<void> _uploadVideoForEvaluation() async {
    try {
      final baseUrl = ApiConfig.getApiUrl();
      final uri = Uri.parse('$baseUrl/evaluate');

      var request = http.MultipartRequest('POST', uri);

      request.files.add(await http.MultipartFile.fromPath(
        'video',
        widget.videoPath,
        contentType: MediaType('video', 'mp4'),
        filename: 'recorded_video.mp4',
      ));

      print('📤 Sending video to API for evaluation...');
      print('🌐 API URL: $baseUrl');

      var response = await request.send();
      var responseBody = await response.stream.bytesToString();

      print('📥 API Response: $responseBody');

      if (response.statusCode == 200) {
        final data = jsonDecode(responseBody);

        // 🔍 Debug: Print the entire response
        print('✅ Parsed Data: $data');

        if (data['success'] == true) {
          final bool isCorrect = data['isCorrect'] ?? false;
          final String feedback = data['feedback'] ?? 'No feedback available';
          final String predictedLabel = data['predictedLabel'] ?? '';

          print('🎯 isCorrect: $isCorrect');
          print('💬 Feedback: $feedback');
          print('🏷️ Predicted Label: $predictedLabel');

          // Navigate to feedback screen after 2 seconds
          await Future.delayed(const Duration(seconds: 2));

          if (!mounted) return;

          Navigator.pushReplacement(
            context,
            MaterialPageRoute(
              builder: (_) => FeedbackScreen(
                exercise: widget.exercise,
                passed: isCorrect,
                feedback: feedback,
              ),
            ),
          );
        } else {
          setState(() {
            _errorMessage = data['message'] ?? 'Evaluation failed';
            _isLoading = false;
          });
        }
      } else {
        setState(() {
          _errorMessage = "Server Error: ${response.statusCode}\n$responseBody";
          _isLoading = false;
        });
      }
    } catch (e) {
      print('❌ Error during evaluation: $e');
      setState(() {
        _errorMessage = "Error during evaluation:\n$e";
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1D9FA9),
      appBar: AppBar(
        backgroundColor: const Color(0xFF1D9FA9),
        title: const Text('Evaluating Exercise'),
        elevation: 0,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: _isLoading
              ? const Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CircularProgressIndicator(color: Colors.white),
              SizedBox(height: 20),
              Text(
                "Analyzing your exercise... Please wait",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          )
              : Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.error, color: Colors.red, size: 48),
                const SizedBox(height: 16),
                Text(
                  _errorMessage,
                  style: const TextStyle(color: Colors.red),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 16),
                ElevatedButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text('Go Back'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}