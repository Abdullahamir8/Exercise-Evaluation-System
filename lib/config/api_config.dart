import 'dart:io';
import 'package:path_provider/path_provider.dart';

class ApiConfig {
  static const String defaultApiUrl = 'http://192.168.18.32:5000';
  static late String _apiUrl;

  static Future<void> initialize() async {
    _apiUrl = defaultApiUrl;
    await _loadConfigFromFile();
  }

  static Future<void> _loadConfigFromFile() async {
    try {
      final directory = await getApplicationDocumentsDirectory();
      final configFile = File('${directory.path}/api_config.txt');

      if (configFile.existsSync()) {
        final url = await configFile.readAsString();
        _apiUrl = url.trim().isNotEmpty ? url.trim() : defaultApiUrl;
        print('✅ Loaded API URL from config: $_apiUrl');
      } else {
        print('⚠️ Config file not found, using default: $defaultApiUrl');
        await _createDefaultConfigFile(configFile);
      }
    } catch (e) {
      print('❌ Error loading config: $e, using default');
      _apiUrl = defaultApiUrl;
    }
  }

  static Future<void> _createDefaultConfigFile(File configFile) async {
    try {
      await configFile.create(recursive: true);
      await configFile.writeAsString(defaultApiUrl);
      print('📝 Created default config file');
    } catch (e) {
      print('❌ Error creating config file: $e');
    }
  }

  static String getApiUrl() => _apiUrl;

  static Future<void> setApiUrl(String url) async {
    _apiUrl = url;
    try {
      final directory = await getApplicationDocumentsDirectory();
      final configFile = File('${directory.path}/api_config.txt');
      await configFile.writeAsString(url);
      print('✅ API URL updated: $url');
    } catch (e) {
      print('❌ Error saving API URL: $e');
    }
  }
}
