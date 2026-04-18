import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'disease_result.dart';

class HistoryEntry {
  final String name;
  final String scientificName;
  final String severity;
  final int confidence;
  final bool isHealthy;
  final DateTime scannedAt;

  HistoryEntry({
    required this.name,
    required this.scientificName,
    required this.severity,
    required this.confidence,
    required this.isHealthy,
    required this.scannedAt,
  });

  Map<String, dynamic> toMap() => {
        'name': name,
        'scientificName': scientificName,
        'severity': severity,
        'confidence': confidence,
        'isHealthy': isHealthy,
        'scannedAt': scannedAt.toIso8601String(),
      };

  factory HistoryEntry.fromMap(Map<String, dynamic> map) => HistoryEntry(
        name: map['name'],
        scientificName: map['scientificName'],
        severity: map['severity'],
        confidence: map['confidence'],
        isHealthy: map['isHealthy'] ?? false,
        scannedAt: DateTime.parse(map['scannedAt']),
      );

  factory HistoryEntry.fromDisease(DiseaseResult d) => HistoryEntry(
        name: d.name,
        scientificName: d.scientificName,
        severity: d.severity,
        confidence: d.confidence,
        isHealthy: d.isHealthy,
        scannedAt: d.scannedAt,
      );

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
}

class HistoryProvider extends ChangeNotifier {
  List<HistoryEntry> _entries = [];
  static const _key = 'scan_history';

  List<HistoryEntry> get entries => List.unmodifiable(_entries);

  HistoryProvider() {
    _load();
  }

  Future<void> _load() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getStringList(_key) ?? [];
    _entries = raw
        .map((e) => HistoryEntry.fromMap(jsonDecode(e)))
        .toList()
        .reversed
        .toList();
    notifyListeners();
  }

  Future<void> addEntry(DiseaseResult result) async {
    final entry = HistoryEntry.fromDisease(result);
    _entries.insert(0, entry);
    final prefs = await SharedPreferences.getInstance();
    final all = _entries.map((e) => jsonEncode(e.toMap())).toList();
    await prefs.setStringList(_key, all);
    notifyListeners();
  }

  Future<void> clearHistory() async {
    _entries = [];
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_key);
    notifyListeners();
  }
}
