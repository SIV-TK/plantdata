import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../models/disease_result.dart';
import '../models/history_provider.dart';

class ResultScreen extends StatefulWidget {
  final DiseaseResult result;
  const ResultScreen({super.key, required this.result});

  @override
  State<ResultScreen> createState() => _ResultScreenState();
}

class _ResultScreenState extends State<ResultScreen> {
  bool _saved = false;

  Future<void> _save() async {
    await context.read<HistoryProvider>().addEntry(widget.result);
    setState(() => _saved = true);
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Saved to history', style: GoogleFonts.inter()),
        backgroundColor: const Color(0xFF1D9E75),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final r = widget.result;

    return Scaffold(
      backgroundColor: const Color(0xFFF7FAF9),
      appBar: AppBar(
        title: const Text('Result'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, size: 18),
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          if (!_saved)
            TextButton.icon(
              onPressed: _save,
              icon: const Icon(Icons.bookmark_border, size: 18, color: Color(0xFF1D9E75)),
              label: Text('Save', style: GoogleFonts.inter(color: const Color(0xFF1D9E75), fontWeight: FontWeight.w600)),
            )
          else
            Padding(
              padding: const EdgeInsets.only(right: 16),
              child: Icon(Icons.bookmark, color: const Color(0xFF1D9E75), size: 22),
            ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Disease header card
            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(18),
                border: Border.all(color: Colors.grey.shade100),
              ),
              child: Row(
                children: [
                  Container(
                    width: 56,
                    height: 56,
                    decoration: BoxDecoration(
                      color: r.isHealthy ? const Color(0xFFE1F5EE) : const Color(0xFFFAECE7),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Icon(
                      r.isHealthy ? Icons.check_circle : Icons.bug_report,
                      color: r.isHealthy ? const Color(0xFF1D9E75) : const Color(0xFFD85A30),
                      size: 28,
                    ),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(r.name,
                            style: GoogleFonts.inter(fontSize: 17, fontWeight: FontWeight.w700, color: const Color(0xFF1A1A1A))),
                        Text(r.scientificName,
                            style: GoogleFonts.inter(fontSize: 12, color: Colors.grey.shade500, fontStyle: FontStyle.italic)),
                        const SizedBox(height: 6),
                        Row(
                          children: [
                            _Badge(label: '${r.confidence}% confident', color: const Color(0xFF1D9E75)),
                            const SizedBox(width: 6),
                            _Badge(label: r.severity, color: r.severityColor),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),

            // Confidence bar
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: Colors.grey.shade100),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Detection confidence',
                          style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w600, color: const Color(0xFF1A1A1A))),
                      Text('${r.confidence}%',
                          style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w700, color: const Color(0xFF1D9E75))),
                    ],
                  ),
                  const SizedBox(height: 10),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(99),
                    child: LinearProgressIndicator(
                      value: r.confidence / 100,
                      minHeight: 8,
                      backgroundColor: Colors.grey.shade100,
                      valueColor: AlwaysStoppedAnimation<Color>(
                        r.confidence > 80 ? const Color(0xFF1D9E75) : const Color(0xFFBA7517),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),

            _SectionCard(
              title: 'About this disease',
              icon: Icons.info_outline,
              child: Text(r.about, style: GoogleFonts.inter(fontSize: 13, color: Colors.grey.shade600, height: 1.6)),
            ),
            const SizedBox(height: 12),
            _SectionCard(
              title: 'Symptoms',
              icon: Icons.medical_information_outlined,
              child: Column(
                children: r.symptoms
                    .map((s) => Padding(
                          padding: const EdgeInsets.only(bottom: 6),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                width: 6,
                                height: 6,
                                margin: const EdgeInsets.only(top: 6, right: 10),
                                decoration: BoxDecoration(
                                  color: r.isHealthy ? const Color(0xFF1D9E75) : const Color(0xFFD85A30),
                                  shape: BoxShape.circle,
                                ),
                              ),
                              Expanded(
                                  child: Text(s, style: GoogleFonts.inter(fontSize: 13, color: Colors.grey.shade600, height: 1.5))),
                            ],
                          ),
                        ))
                    .toList(),
              ),
            ),
            const SizedBox(height: 12),
            _SectionCard(
              title: 'Treatment',
              icon: Icons.healing_outlined,
              child: Wrap(
                spacing: 8,
                runSpacing: 8,
                children: r.treatments
                    .map((t) => Container(
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
                          decoration: BoxDecoration(
                            color: const Color(0xFFFAECE7),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Text(t,
                              style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w500, color: const Color(0xFF993C1D))),
                        ))
                    .toList(),
              ),
            ),
            const SizedBox(height: 12),
            _SectionCard(
              title: 'Prevention',
              icon: Icons.shield_outlined,
              child: Column(
                children: r.preventions
                    .map((p) => Padding(
                          padding: const EdgeInsets.only(bottom: 6),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                width: 6,
                                height: 6,
                                margin: const EdgeInsets.only(top: 6, right: 10),
                                decoration: const BoxDecoration(
                                  color: Color(0xFF1D9E75),
                                  shape: BoxShape.circle,
                                ),
                              ),
                              Expanded(
                                  child: Text(p, style: GoogleFonts.inter(fontSize: 13, color: Colors.grey.shade600, height: 1.5))),
                            ],
                          ),
                        ))
                    .toList(),
              ),
            ),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () => Navigator.pop(context),
                icon: const Icon(Icons.qr_code_scanner, size: 18),
                label: const Text('Scan another leaf'),
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}

class _Badge extends StatelessWidget {
  final String label;
  final Color color;
  const _Badge({required this.label, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(label, style: GoogleFonts.inter(fontSize: 11, fontWeight: FontWeight.w600, color: color)),
    );
  }
}

class _SectionCard extends StatelessWidget {
  final String title;
  final IconData icon;
  final Widget child;
  const _SectionCard({required this.title, required this.icon, required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey.shade100),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, size: 16, color: const Color(0xFF1D9E75)),
              const SizedBox(width: 6),
              Text(title,
                  style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w600, color: const Color(0xFF1A1A1A))),
            ],
          ),
          const SizedBox(height: 12),
          child,
        ],
      ),
    );
  }
}
