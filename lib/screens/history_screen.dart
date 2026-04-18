import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../models/history_provider.dart';
import 'package:intl/intl.dart';

class HistoryScreen extends StatelessWidget {
  const HistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final entries = context.watch<HistoryProvider>().entries;

    return SafeArea(
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
            child: Row(
              children: [
                Text('Scan history',
                    style: GoogleFonts.inter(fontSize: 22, fontWeight: FontWeight.w700, color: const Color(0xFF1A1A1A))),
                const Spacer(),
                if (entries.isNotEmpty)
                  TextButton(
                    onPressed: () async {
                      final confirm = await showDialog<bool>(
                        context: context,
                        builder: (_) => AlertDialog(
                          title: Text('Clear history', style: GoogleFonts.inter(fontWeight: FontWeight.w600)),
                          content: Text('This will delete all saved scans.', style: GoogleFonts.inter()),
                          actions: [
                            TextButton(
                                onPressed: () => Navigator.pop(context, false),
                                child: Text('Cancel', style: GoogleFonts.inter(color: Colors.grey))),
                            TextButton(
                                onPressed: () => Navigator.pop(context, true),
                                child: Text('Clear',
                                    style: GoogleFonts.inter(color: Colors.red, fontWeight: FontWeight.w600))),
                          ],
                        ),
                      );
                      if (confirm == true && context.mounted) {
                        context.read<HistoryProvider>().clearHistory();
                      }
                    },
                    child: Text('Clear all',
                        style: GoogleFonts.inter(color: Colors.red.shade300, fontSize: 13, fontWeight: FontWeight.w500)),
                  ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          Expanded(
            child: entries.isEmpty
                ? Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.history, size: 64, color: Colors.grey.shade200),
                        const SizedBox(height: 12),
                        Text('No history yet',
                            style: GoogleFonts.inter(fontSize: 16, color: Colors.grey.shade400, fontWeight: FontWeight.w500)),
                        Text('Your scans will appear here',
                            style: GoogleFonts.inter(fontSize: 13, color: Colors.grey.shade300)),
                      ],
                    ),
                  )
                : ListView.separated(
                    padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
                    itemCount: entries.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 10),
                    itemBuilder: (context, index) {
                      final e = entries[index];
                      return Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(color: Colors.grey.shade100),
                        ),
                        child: Row(
                          children: [
                            Container(
                              width: 46,
                              height: 46,
                              decoration: BoxDecoration(
                                color: e.isHealthy ? const Color(0xFFE1F5EE) : const Color(0xFFFAECE7),
                                borderRadius: BorderRadius.circular(14),
                              ),
                              child: Icon(
                                e.isHealthy ? Icons.check_circle : Icons.bug_report,
                                color: e.isHealthy ? const Color(0xFF1D9E75) : const Color(0xFFD85A30),
                                size: 22,
                              ),
                            ),
                            const SizedBox(width: 14),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(e.name,
                                      style: GoogleFonts.inter(
                                          fontSize: 14, fontWeight: FontWeight.w600, color: const Color(0xFF1A1A1A))),
                                  Text(e.scientificName,
                                      style: GoogleFonts.inter(
                                          fontSize: 11, color: Colors.grey.shade400, fontStyle: FontStyle.italic)),
                                  const SizedBox(height: 4),
                                  Text(
                                    DateFormat('MMM d, y • h:mm a').format(e.scannedAt),
                                    style: GoogleFonts.inter(fontSize: 11, color: Colors.grey.shade400),
                                  ),
                                ],
                              ),
                            ),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                                  decoration: BoxDecoration(
                                    color: e.severityColor.withOpacity(0.1),
                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                  child: Text(e.severity,
                                      style: GoogleFonts.inter(
                                          fontSize: 11, fontWeight: FontWeight.w600, color: e.severityColor)),
                                ),
                                const SizedBox(height: 4),
                                Text('${e.confidence}%',
                                    style: GoogleFonts.inter(
                                        fontSize: 12, color: const Color(0xFF1D9E75), fontWeight: FontWeight.w600)),
                              ],
                            ),
                          ],
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
