import 'dart:convert';
import 'dart:typed_data';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

/// Service class for handling voice recording operations with the backend API
class VoiceRecordingService {
  static const String baseUrl = 'http://10.83.124.8:5000';

  /// Get authentication token from SharedPreferences
  static Future<String?> _getAuthToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString('auth_token');
  }

  /// Get headers with authentication token
  static Future<Map<String, String>> _getHeaders() async {
    final token = await _getAuthToken();
    return {
      'Content-Type': 'application/json',
      if (token != null) 'Authorization': 'Bearer $token',
    };
  }

  /// Save a voice recording to the backend
  ///
  /// [audioData] - Base64 encoded audio data
  /// [duration] - Duration of recording in seconds
  /// [language] - Language of the speech (default: 'Somali')
  /// [transcription] - Optional text transcription
  static Future<Map<String, dynamic>> saveRecording({
    required String audioData,
    required double duration,
    String language = 'Somali',
    String transcription = '',
  }) async {
    try {
      final headers = await _getHeaders();
      final url = Uri.parse('$baseUrl/voice/save');
      final response = await http.post(
        url,
        headers: headers,
        body: json.encode({
          'audio_data': audioData,
          'duration': duration,
          'language': language,
          'transcription': transcription,
        }),
      );

      if (response.statusCode == 200) {
        return json.decode(response.body);
      } else {
        final errorData = json.decode(response.body);
        throw Exception(errorData['error'] ?? 'Failed to save recording');
      }
    } catch (e) {
      throw Exception('Network error: $e');
    }
  }

  /// Get all voice recordings for the current user
  static Future<List<Map<String, dynamic>>> getRecordings() async {
    try {
      final headers = await _getHeaders();
      final url = Uri.parse('$baseUrl/voice/recordings');
      final response = await http.get(url, headers: headers);

      if (response.statusCode == 200) {
        final List<dynamic> data = json.decode(response.body);
        return data.cast<Map<String, dynamic>>();
      } else {
        final errorData = json.decode(response.body);
        throw Exception(errorData['error'] ?? 'Failed to get recordings');
      }
    } catch (e) {
      throw Exception('Network error: $e');
    }
  }

  /// Get a specific voice recording by ID
  static Future<Map<String, dynamic>> getRecording(String recordingId) async {
    try {
      final headers = await _getHeaders();
      final url = Uri.parse('$baseUrl/voice/recordings/$recordingId');
      final response = await http.get(url, headers: headers);

      if (response.statusCode == 200) {
        return json.decode(response.body);
      } else {
        final errorData = json.decode(response.body);
        throw Exception(errorData['error'] ?? 'Failed to get recording');
      }
    } catch (e) {
      throw Exception('Network error: $e');
    }
  }

  /// Toggle favorite status of a voice recording
  static Future<Map<String, dynamic>> toggleFavorite(String recordingId) async {
    try {
      final headers = await _getHeaders();
      final url = Uri.parse('$baseUrl/voice/recordings/$recordingId/favorite');
      final response = await http.post(url, headers: headers);

      if (response.statusCode == 200) {
        return json.decode(response.body);
      } else {
        final errorData = json.decode(response.body);
        throw Exception(errorData['error'] ?? 'Failed to toggle favorite');
      }
    } catch (e) {
      throw Exception('Network error: $e');
    }
  }

  /// Get all favorite voice recordings
  static Future<List<Map<String, dynamic>>> getFavorites() async {
    try {
      final headers = await _getHeaders();
      final url = Uri.parse('$baseUrl/voice/favorites');
      final response = await http.get(url, headers: headers);

      if (response.statusCode == 200) {
        final List<dynamic> data = json.decode(response.body);
        return data.cast<Map<String, dynamic>>();
      } else {
        final errorData = json.decode(response.body);
        throw Exception(errorData['error'] ?? 'Failed to get favorites');
      }
    } catch (e) {
      throw Exception('Network error: $e');
    }
  }

  /// Delete a voice recording
  static Future<void> deleteRecording(String recordingId) async {
    try {
      final headers = await _getHeaders();
      final url = Uri.parse('$baseUrl/voice/recordings/$recordingId');
      final response = await http.delete(url, headers: headers);

      if (response.statusCode != 200) {
        final errorData = json.decode(response.body);
        throw Exception(errorData['error'] ?? 'Failed to delete recording');
      }
    } catch (e) {
      throw Exception('Network error: $e');
    }
  }

  /// Delete all voice recordings for the current user
  static Future<Map<String, dynamic>> clearAllRecordings() async {
    try {
      final headers = await _getHeaders();
      final url = Uri.parse('$baseUrl/voice/recordings');
      final response = await http.delete(url, headers: headers);

      if (response.statusCode == 200) {
        return json.decode(response.body);
      } else {
        final errorData = json.decode(response.body);
        throw Exception(errorData['error'] ?? 'Failed to clear recordings');
      }
    } catch (e) {
      throw Exception('Network error: $e');
    }
  }

  /// Convert audio bytes to base64 string
  static String audioToBase64(Uint8List audioBytes) {
    return base64Encode(audioBytes);
  }

  /// Convert base64 string back to audio bytes
  static Uint8List base64ToAudio(String base64String) {
    return base64Decode(base64String);
  }
}

/// Model class for voice recording data
class VoiceRecording {
  final String id;
  final String userId;
  final String audioData;
  final double duration;
  final String language;
  final String transcription;
  final DateTime timestamp;
  final bool isFavorite;

  VoiceRecording({
    required this.id,
    required this.userId,
    required this.audioData,
    required this.duration,
    required this.language,
    required this.transcription,
    required this.timestamp,
    required this.isFavorite,
  });

  /// Create VoiceRecording from JSON data
  factory VoiceRecording.fromJson(Map<String, dynamic> json) {
    return VoiceRecording(
      id: json['_id'] ?? '',
      userId: json['user_id'] ?? '',
      audioData: json['audio_data'] ?? '',
      duration: (json['duration'] ?? 0).toDouble(),
      language: json['language'] ?? 'Somali',
      transcription: json['transcription'] ?? '',
      timestamp: DateTime.parse(
        json['timestamp'] ?? DateTime.now().toIso8601String(),
      ),
      isFavorite: json['is_favorite'] ?? false,
    );
  }

  /// Convert VoiceRecording to JSON
  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'user_id': userId,
      'audio_data': audioData,
      'duration': duration,
      'language': language,
      'transcription': transcription,
      'timestamp': timestamp.toIso8601String(),
      'is_favorite': isFavorite,
    };
  }

  /// Create a copy with updated fields
  VoiceRecording copyWith({
    String? id,
    String? userId,
    String? audioData,
    double? duration,
    String? language,
    String? transcription,
    DateTime? timestamp,
    bool? isFavorite,
  }) {
    return VoiceRecording(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      audioData: audioData ?? this.audioData,
      duration: duration ?? this.duration,
      language: language ?? this.language,
      transcription: transcription ?? this.transcription,
      timestamp: timestamp ?? this.timestamp,
      isFavorite: isFavorite ?? this.isFavorite,
    );
  }
}
