import 'dart:convert';
import 'dart:io';
import 'package:google_generative_ai/google_generative_ai.dart';

class GeminiService {
  // Set your API key here locally. Do NOT commit this to git.
  // Get your free key at: https://aistudio.google.com/apikey
  static const String _apiKey = String.fromEnvironment('GEMINI_KEY', defaultValue: '');

  late final GenerativeModel _model;

  GeminiService() {
    _model = GenerativeModel(
      model: 'gemini-1.5-flash',
      apiKey: _apiKey,
    );
  }

  /// Identify a vehicle part from an image file.
  /// Returns a parsed JSON map or throws an error.
  Future<Map<String, dynamic>> identifyPart(File imageFile) async {
    if (_apiKey == 'YOUR_API_KEY') {
      throw Exception('API_KEY_NOT_SET');
    }

    final imageBytes = await imageFile.readAsBytes();

    // Determine MIME type
    final path = imageFile.path.toLowerCase();
    String mimeType = 'image/jpeg';
    if (path.endsWith('.png')) {
      mimeType = 'image/png';
    } else if (path.endsWith('.webp')) {
      mimeType = 'image/webp';
    }

    final prompt = TextPart("""
Identify this vehicle/car part from the image.
You are an expert automotive mechanic. Analyze the image carefully.
If this is not a vehicle part, still try to identify what it is and note it.

Respond ONLY with valid JSON in this exact format (no markdown, no code blocks):
{
  "name_en": "Part name in English",
  "name_ar": "اسم القطعة بالعربية",
  "name_fr": "Nom de la pièce en français",
  "confidence": "high",
  "function": "Brief description of what this part does in the vehicle",
  "fits_vehicles": ["Renault Symbol", "Peugeot 206", "Hyundai Accent"],
  "estimated_lifespan": "40,000 - 60,000 km"
}

For confidence, use: "high" if very certain, "medium" if somewhat certain, "low" if unsure.
For fits_vehicles, include popular Algerian market cars: Renault Symbol, Peugeot 206, Peugeot 208, Hyundai Accent, Hyundai i10, Hyundai Tucson, Dacia Logan, Dacia Sandero, Volkswagen Golf, Seat Ibiza, Toyota Corolla.
""");

    final imagePart = DataPart(mimeType, imageBytes);

    final response = await _model.generateContent([
      Content.multi([prompt, imagePart])
    ]);

    final text = response.text;
    if (text == null || text.isEmpty) {
      throw Exception('EMPTY_RESPONSE');
    }

    // Clean response — remove markdown code fences if present
    String cleaned = text.trim();
    if (cleaned.startsWith('```')) {
      cleaned = cleaned.replaceFirst(RegExp(r'^```json?\s*'), '');
      cleaned = cleaned.replaceFirst(RegExp(r'\s*```$'), '');
    }

    try {
      final json = jsonDecode(cleaned) as Map<String, dynamic>;
      return json;
    } catch (e) {
      throw Exception('PARSE_ERROR: $cleaned');
    }
  }
}
