class DiseaseResult {
  final String name;
  final String scientificName;
  final String severity;
  final int confidence;
  final String about;
  final List<String> symptoms;
  final List<String> treatments;
  final List<String> preventions;
  final bool isHealthy;
  final DateTime scannedAt;

  DiseaseResult({
    required this.name,
    required this.scientificName,
    required this.severity,
    required this.confidence,
    required this.about,
    required this.symptoms,
    required this.treatments,
    required this.preventions,
    this.isHealthy = false,
    DateTime? scannedAt,
  }) : scannedAt = scannedAt ?? DateTime.now();

  Color get severityColor {
    switch (severity.toLowerCase()) {
      case 'high':
        return const Color(0xFFD85A30);
      case 'medium':
        return const Color(0xFFBA7517);
      case 'low':
        return const Color(0xFF1D9E75);
      default:
        return const Color(0xFF1D9E75);
    }
  }

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'scientificName': scientificName,
      'severity': severity,
      'confidence': confidence,
      'scannedAt': scannedAt.toIso8601String(),
      'isHealthy': isHealthy,
    };
  }
}

// ignore: must_be_immutable
import 'package:flutter/material.dart';

final List<DiseaseResult> mockDiseases = [
  DiseaseResult(
    name: 'Early Blight',
    scientificName: 'Alternaria solani',
    severity: 'High',
    confidence: 89,
    about:
        'A fungal disease causing dark concentric ring spots on older leaves. Spreads rapidly in warm, humid conditions and can cause significant yield loss if left untreated.',
    symptoms: [
      'Dark brown spots with concentric rings',
      'Yellow halo surrounding lesions',
      'Spots start on older lower leaves',
      'Premature leaf drop',
      'Stem lesions near soil level',
    ],
    treatments: [
      'Apply chlorothalonil-based fungicide',
      'Use copper-based fungicide spray',
      'Remove and destroy infected leaves',
      'Apply mancozeb fungicide every 7 days',
      'Improve air circulation around plants',
    ],
    preventions: [
      'Rotate crops each season',
      'Avoid overhead watering',
      'Use disease-resistant varieties',
      'Maintain proper plant spacing',
      'Apply mulch to prevent soil splash',
    ],
  ),
  DiseaseResult(
    name: 'Late Blight',
    scientificName: 'Phytophthora infestans',
    severity: 'High',
    confidence: 76,
    about:
        'A highly destructive water mold disease. One of the most serious plant diseases, responsible for the Irish potato famine. Spreads extremely fast in cool, wet weather.',
    symptoms: [
      'Water-soaked lesions on leaves',
      'White fuzzy growth on leaf undersides',
      'Brown-black irregular blotches',
      'Infected tubers turn reddish-brown',
      'Rapid plant collapse in wet weather',
    ],
    treatments: [
      'Apply Ridomil Gold fungicide immediately',
      'Use metalaxyl-based products',
      'Remove all infected plant material',
      'Apply preventive copper sprays',
      'Destroy infected plants completely',
    ],
    preventions: [
      'Plant certified disease-free seed',
      'Use resistant potato varieties',
      'Avoid planting in low wet areas',
      'Monitor weather forecasts closely',
      'Apply preventive fungicides before rain',
    ],
  ),
  DiseaseResult(
    name: 'Powdery Mildew',
    scientificName: 'Erysiphe cichoracearum',
    severity: 'Medium',
    confidence: 82,
    about:
        'A fungal disease appearing as a white powdery coating on leaf surfaces. Common in warm dry days with cool humid nights. Weakens plants and reduces yield quality.',
    symptoms: [
      'White powdery coating on leaves',
      'Yellowing of affected leaf areas',
      'Distorted new growth',
      'Premature leaf drop',
      'Reduced fruit quality',
    ],
    treatments: [
      'Spray with neem oil solution',
      'Apply potassium bicarbonate',
      'Use sulfur-based fungicide',
      'Apply baking soda spray (1 tbsp/litre)',
      'Use commercial mildew fungicides',
    ],
    preventions: [
      'Improve air circulation around plants',
      'Avoid excess nitrogen fertiliser',
      'Water at the base of plants only',
      'Plant resistant varieties',
      'Remove infected plant debris',
    ],
  ),
  DiseaseResult(
    name: 'Leaf Spot',
    scientificName: 'Cercospora beticola',
    severity: 'Low',
    confidence: 91,
    about:
        'A common fungal disease causing circular spots on leaves. Usually not fatal but can weaken plants significantly if left untreated, reducing photosynthesis capacity.',
    symptoms: [
      'Circular brown or black spots',
      'Yellow rings around spots',
      'Spots with darker borders',
      'Holes in leaves as spots dry out',
      'Heavy leaf drop in severe cases',
    ],
    treatments: [
      'Remove and dispose of infected leaves',
      'Apply copper fungicide spray',
      'Use chlorothalonil fungicide',
      'Improve drainage around plants',
      'Apply organic neem oil spray',
    ],
    preventions: [
      'Avoid wetting leaves when watering',
      'Space plants for good airflow',
      'Clean garden tools regularly',
      'Remove fallen leaves promptly',
      'Apply preventive fungicide early season',
    ],
  ),
  DiseaseResult(
    name: 'Rust Disease',
    scientificName: 'Puccinia striiformis',
    severity: 'Medium',
    confidence: 78,
    about:
        'A fungal disease producing rust-colored pustules on leaves. Can spread rapidly between plants. Most common in warm, humid weather with temperatures between 15–25°C.',
    symptoms: [
      'Orange or rust-colored pustules',
      'Yellow spots on upper leaf surface',
      'Brown powder that rubs off easily',
      'Distorted stems and leaves',
      'Premature defoliation',
    ],
    treatments: [
      'Apply propiconazole fungicide',
      'Use tebuconazole spray',
      'Remove heavily infected plants',
      'Apply sulfur dust as early treatment',
      'Use myclobutanil fungicide',
    ],
    preventions: [
      'Plant rust-resistant varieties',
      'Avoid overhead irrigation',
      'Remove infected plant debris',
      'Monitor plants regularly',
      'Apply preventive fungicide sprays',
    ],
  ),
  DiseaseResult(
    name: 'Healthy Plant',
    scientificName: 'No disease detected',
    severity: 'None',
    confidence: 95,
    isHealthy: true,
    about:
        'Your plant appears to be in excellent health! No signs of disease were detected. Continue your current care routine to keep your plants thriving all season.',
    symptoms: [
      'No disease symptoms detected',
      'Leaf color appears normal and vibrant',
      'Healthy leaf structure observed',
      'No spots or lesions visible',
      'Good overall plant vigor',
    ],
    treatments: [
      'No treatment needed at this time',
      'Continue regular watering schedule',
      'Maintain current fertilization',
      'Keep monitoring plants weekly',
      'Maintain good garden hygiene',
    ],
    preventions: [
      'Water at the base of plants',
      'Ensure good air circulation',
      'Use balanced fertilizer regularly',
      'Inspect plants at least weekly',
      'Remove dead leaves promptly',
    ],
  ),
];
