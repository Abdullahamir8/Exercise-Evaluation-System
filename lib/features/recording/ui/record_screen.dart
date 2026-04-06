import 'dart:io';
import 'package:flutter/material.dart';
import 'package:camera/camera.dart';
import 'package:image_picker/image_picker.dart';
import 'package:video_player/video_player.dart';
import 'package:chewie/chewie.dart';

class RecordScreen extends StatefulWidget {
  const RecordScreen({super.key});

  @override
  State<RecordScreen> createState() => _RecordScreenState();
}

class _RecordScreenState extends State<RecordScreen> {
  XFile? _videoFile;
  VideoPlayerController? _videoController;
  ChewieController? _chewieController;

  // ---------------------------------------------------------------------------
  // PICK VIDEO
  // ---------------------------------------------------------------------------
  Future<void> _pickVideoFromGallery() async {
    final pickedFile =
    await ImagePicker().pickVideo(source: ImageSource.gallery);
    if (pickedFile != null) _setVideoFile(pickedFile);
  }

  // ---------------------------------------------------------------------------
  // SET VIDEO
  // ---------------------------------------------------------------------------
  void _setVideoFile(XFile file) {
    setState(() {
      _videoFile = file;
      _videoController?.dispose();
      _chewieController?.dispose();

      _videoController = VideoPlayerController.file(File(file.path))
        ..initialize().then((_) {
          _chewieController = ChewieController(
            videoPlayerController: _videoController!,
            autoPlay: false,
            looping: false,
          );
          setState(() {});
        });
    });
  }

  // ---------------------------------------------------------------------------
  // PROCEED DIRECTLY TO EVALUATION (NO VALIDATION)
  // ---------------------------------------------------------------------------
  void _proceedToEvaluation(String selectedExercise) {
    if (_videoFile == null) {
      _showErrorPopup("Please select or record a video first.");
      return;
    }

    Navigator.pushNamed(
      context,
      "/evaluation",
      arguments: {
        "exercise": selectedExercise,
        "videoPath": _videoFile!.path,
      },
    );
  }

  // ---------------------------------------------------------------------------
  // ERROR POPUP
  // ---------------------------------------------------------------------------
  void _showErrorPopup(String message) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Notice"),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("OK"),
          )
        ],
      ),
    );
  }

  @override
  void dispose() {
    _videoController?.dispose();
    _chewieController?.dispose();
    super.dispose();
  }

  // ---------------------------------------------------------------------------
  // UI
  // ---------------------------------------------------------------------------
  @override
  Widget build(BuildContext context) {
    final args = ModalRoute.of(context)?.settings.arguments;
    final exercise = (args is String) ? args : "Exercise";

    return Scaffold(
      backgroundColor: const Color(0xFF1D9FA9),
      appBar: AppBar(
        backgroundColor: const Color(0xFF1D9FA9),
        elevation: 0,
        title: Text(
          "Record: $exercise",
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: _buildBody(exercise),
    );
  }

  Widget _buildBody(String exercise) {
    return Center(
      child: SingleChildScrollView(
        child: Container(
          margin: const EdgeInsets.all(20),
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(24),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.12),
                blurRadius: 10,
                offset: const Offset(0, 4),
              )
            ],
          ),
          child: Column(
            children: [
              const Text(
                "Record or Upload Your Video",
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF002600),
                ),
              ),
              const SizedBox(height: 20),

              // Record Button
              ElevatedButton.icon(
                onPressed: () async {
                  final result = await Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) =>
                          CameraRecordingScreen(exercise: exercise),
                    ),
                  );
                  if (result != null && result is XFile) _setVideoFile(result);
                },
                icon: const Icon(Icons.videocam, color: Colors.white),
                label: const Text(
                  "Start Recording",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.deepOrangeAccent,
                  padding: const EdgeInsets.symmetric(
                      horizontal: 36, vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                ),
              ),
              const SizedBox(height: 12),

              // Upload Button
              OutlinedButton.icon(
                onPressed: _pickVideoFromGallery,
                icon: const Icon(Icons.upload, color: Color(0xFF002600)),
                label: const Text(
                  "Upload from Gallery",
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF002600),
                  ),
                ),
                style: OutlinedButton.styleFrom(
                  side: const BorderSide(color: Color(0xFF002600), width: 1.5),
                  padding: const EdgeInsets.symmetric(
                      horizontal: 30, vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                ),
              ),
              const SizedBox(height: 25),

              // Video Preview
              if (_chewieController != null &&
                  _videoController!.value.isInitialized)
                AspectRatio(
                  aspectRatio: _videoController!.value.aspectRatio,
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Chewie(controller: _chewieController!),
                  ),
                )
              else if (_videoFile != null)
                Text(
                  "Selected: ${_videoFile!.path.split('/').last}",
                  style: const TextStyle(fontSize: 14, color: Colors.black54),
                ),

              const SizedBox(height: 25),

              // Submit Button → Direct to Evaluation
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: _videoFile != null
                      ? () => _proceedToEvaluation(exercise)
                      : null,
                  icon: const Icon(Icons.check_circle_outline),
                  label: const Text("Finish & Evaluate"),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF002600),
                    disabledBackgroundColor: Colors.grey,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                    textStyle: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                    ),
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

// ============================================================================
// CAMERA RECORDING SCREEN (UNCHANGED)
// ============================================================================
class CameraRecordingScreen extends StatefulWidget {
  final String exercise;
  const CameraRecordingScreen({super.key, required this.exercise});

  @override
  State<CameraRecordingScreen> createState() => _CameraRecordingScreenState();
}

class _CameraRecordingScreenState extends State<CameraRecordingScreen> {
  CameraController? _cameraController;
  List<CameraDescription>? _cameras;
  bool _isRecording = false;
  int _selectedCameraIndex = 0;

  @override
  void initState() {
    super.initState();
    _initializeCamera(_selectedCameraIndex);
  }

  Future<void> _initializeCamera(int index) async {
    _cameras = await availableCameras();
    _cameraController =
        CameraController(_cameras![index], ResolutionPreset.high);
    await _cameraController!.initialize();
    if (mounted) setState(() {});
  }

  Future<void> _startRecording() async {
    if (_cameraController == null || _isRecording) return;
    await _cameraController!.startVideoRecording();
    setState(() => _isRecording = true);
  }

  Future<void> _stopRecording() async {
    if (_cameraController == null || !_isRecording) return;
    final file = await _cameraController!.stopVideoRecording();
    setState(() => _isRecording = false);
    Navigator.pop(context, file);
  }

  void _switchCamera() async {
    if (_cameras == null || _cameras!.length < 2) return;
    _selectedCameraIndex = (_selectedCameraIndex + 1) % _cameras!.length;
    await _initializeCamera(_selectedCameraIndex);
  }

  @override
  void dispose() {
    _cameraController?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: _cameraController != null &&
          _cameraController!.value.isInitialized
          ? Stack(
        children: [
          CameraPreview(_cameraController!),
          Align(
            alignment: Alignment.bottomCenter,
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  IconButton(
                    icon: const Icon(Icons.cameraswitch,
                        color: Colors.white, size: 36),
                    onPressed: _switchCamera,
                  ),
                  GestureDetector(
                    onTap: _isRecording ? _stopRecording : _startRecording,
                    child: Container(
                      width: 80,
                      height: 80,
                      decoration: BoxDecoration(
                        color: _isRecording ? Colors.red : Colors.white,
                        shape: BoxShape.circle,
                      ),
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.close,
                        color: Colors.white, size: 36),
                    onPressed: () => Navigator.pop(context),
                  ),
                ],
              ),
            ),
          )
        ],
      )
          : const Center(
        child: CircularProgressIndicator(color: Colors.white),
      ),
    );
  }
}