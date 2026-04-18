import 'dart:math';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:image_picker/image_picker.dart';
import '../models/disease_result.dart';
import 'result_screen.dart';

class ScanScreen extends StatefulWidget {
  const ScanScreen({super.key});

  @override
  State<ScanScreen> createState() => _ScanScreenState();
}

class _ScanScreenState extends State<ScanScreen> with TickerProviderStateMixin {
  late AnimationController _scanController;
  late Animation<double> _scanAnimation;
  late AnimationController _pulseController;
  late Animation<double> _pulseAnimation;
  bool _isAnalysing = false;
  String _statusText = 'Point camera at a leaf and tap Analyse';

  @override
  void initState() {
    super.initState();
    _scanController = AnimationController(vsync: this, duration: const Duration(seconds: 2))
      ..repeat(reverse: true);
    _scanAnimation = Tween<double>(begin: 0.1, end: 0.85).animate(
      CurvedAnimation(parent: _scanController, curve: Curves.easeInOut),
    );
    _pulseController = AnimationController(vsync: this, duration: const Duration(milliseconds: 900))
      ..repeat(reverse: true);
    _pulseAnimation = Tween<double>(begin: 0.5, end: 1.0).animate(_pulseController);
  }

  @override
  void dispose() {
    _scanController.dispose();
    _pulseController.dispose();
    super.dispose();
  }

  Future<void> _analyse() async {
    if (_isAnalysing) return;
    setState(() {
      _isAnalysing = true;
      _statusText = 'Analysing leaf pattern...';
    });

    await Future.delayed(const Duration(milliseconds: 900));
    if (!mounted) return;
    setState(() => _statusText = 'Running AI model...');

    await Future.delayed(const Duration(milliseconds: 900));
    if (!mounted) return;
    setState(() => _statusText = 'Generating results...');

    await Future.delayed(const Duration(milliseconds: 600));
    if (!mounted) return;

    final result = mockDiseases[Random().nextInt(mockDiseases.length)];
    setState(() {
      _isAnalysing = false;
      _statusText = 'Point camera at a leaf and tap Analyse';
    });

    if (!mounted) return;
    Navigator.push(context, MaterialPageRoute(builder: (_) => ResultScreen(result: result)));
  }

  Future<void> _pickImage() async {
    final picker = ImagePicker();
    final image = await picker.pickImage(source: ImageSource.gallery);
    if (image != null) _analyse();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
            child: Row(
              children: [
                Text('Scanner',
                    style: GoogleFonts.inter(fontSize: 22, fontWeight: FontWeight.w700, color: const Color(0xFF1A1A1A))),
                const Spacer(),
                AnimatedBuilder(
                  animation: _pulseAnimation,
                  builder: (_, __) => Opacity(
                    opacity: _isAnalysing ? 1.0 : _pulseAnimation.value,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(
                        color: const Color(0xFFE1F5EE),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Container(
                            width: 7,
                            height: 7,
                            decoration: const BoxDecoration(
                              color: Color(0xFF1D9E75),
                              shape: BoxShape.circle,
                            ),
                          ),
                          const SizedBox(width: 6),
                          Text(
                            _isAnalysing ? 'Analysing' : 'Live',
                            style: GoogleFonts.inter(
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                              color: const Color(0xFF1D9E75),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),

          // Camera viewfinder
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: AspectRatio(
              aspectRatio: 3 / 4,
              child: Container(
                decoration: BoxDecoration(
                  color: const Color(0xFF111111),
                  borderRadius: BorderRadius.circular(24),
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(24),
                  child: Stack(
                    children: [
                      // Simulated camera background
                      Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.eco, size: 80, color: Colors.white.withOpacity(0.08)),
                            const SizedBox(height: 8),
                            Text(
                              'Camera preview',
                              style: GoogleFonts.inter(color: Colors.white.withOpacity(0.15), fontSize: 13),
                            ),
                          ],
                        ),
                      ),

                      // Corner brackets
                      ..._buildCorners(),

                      // Scan line
                      if (!_isAnalysing)
                        AnimatedBuilder(
                          animation: _scanAnimation,
                          builder: (_, __) => Positioned(
                            top: MediaQuery.of(context).size.width * 0.6 * _scanAnimation.value,
                            left: 24,
                            right: 24,
                            child: Container(
                              height: 2,
                              decoration: BoxDecoration(
                                color: const Color(0xFF5DCAA5),
                                boxShadow: [
                                  BoxShadow(
                                    color: const Color(0xFF5DCAA5).withOpacity(0.6),
                                    blurRadius: 8,
                                    spreadRadius: 2,
                                  ),
                                ],
                                borderRadius: BorderRadius.circular(1),
                              ),
                            ),
                          ),
                        ),

                      // Analysing overlay
                      if (_isAnalysing)
                        Container(
                          color: Colors.black.withOpacity(0.5),
                          child: Center(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                const CircularProgressIndicator(color: Color(0xFF1D9E75)),
                                const SizedBox(height: 16),
                                Text(
                                  _statusText,
                                  style: GoogleFonts.inter(color: Colors.white, fontSize: 14, fontWeight: FontWeight.w500),
                                ),
                              ],
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 16),

          // Status text
          if (!_isAnalysing)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Text(
                _statusText,
                textAlign: TextAlign.center,
                style: GoogleFonts.inter(fontSize: 13, color: Colors.grey.shade500),
              ),
            ),
          const Spacer(),

          // Action buttons
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
            child: Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: _isAnalysing ? null : _pickImage,
                    icon: const Icon(Icons.photo_library_outlined, size: 18),
                    label: const Text('Gallery'),
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                      side: const BorderSide(color: Color(0xFF1D9E75)),
                      foregroundColor: const Color(0xFF1D9E75),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  flex: 2,
                  child: ElevatedButton.icon(
                    onPressed: _isAnalysing ? null : _analyse,
                    icon: const Icon(Icons.search, size: 18),
                    label: const Text('Analyse'),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  List<Widget> _buildCorners() {
    const color = Color(0xFF1D9E75);
    const size = 28.0;
    const thick = 3.0;
    const offset = 16.0;

    return [
      // TL
      Positioned(
        top: offset, left: offset,
        child: _Corner(color: color, size: size, thick: thick, top: true, left: true),
      ),
      // TR
      Positioned(
        top: offset, right: offset,
        child: _Corner(color: color, size: size, thick: thick, top: true, left: false),
      ),
      // BL
      Positioned(
        bottom: offset, left: offset,
        child: _Corner(color: color, size: size, thick: thick, top: false, left: true),
      ),
      // BR
      Positioned(
        bottom: offset, right: offset,
        child: _Corner(color: color, size: size, thick: thick, top: false, left: false),
      ),
    ];
  }
}

class _Corner extends StatelessWidget {
  final Color color;
  final double size, thick;
  final bool top, left;

  const _Corner({required this.color, required this.size, required this.thick, required this.top, required this.left});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size, height: size,
      child: CustomPaint(painter: _CornerPainter(color: color, thick: thick, top: top, left: left)),
    );
  }
}

class _CornerPainter extends CustomPainter {
  final Color color;
  final double thick;
  final bool top, left;

  _CornerPainter({required this.color, required this.thick, required this.top, required this.left});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = color..strokeWidth = thick..style = PaintingStyle.stroke..strokeCap = StrokeCap.round;
    final x = left ? 0.0 : size.width;
    final y = top ? 0.0 : size.height;
    final dx = left ? size.width : -size.width;
    final dy = top ? size.height : -size.height;
    canvas.drawLine(Offset(x, y), Offset(x + dx, y), paint);
    canvas.drawLine(Offset(x, y), Offset(x, y + dy), paint);
  }

  @override
  bool shouldRepaint(_) => false;
}
