import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../utils/theme.dart';
import '../providers/app_provider.dart';
import 'auth_screen.dart';
import 'main_shell.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});
  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with TickerProviderStateMixin {
  late AnimationController _logoCtrl;
  late AnimationController _contentCtrl;
  late AnimationController _floatCtrl;
  late Animation<double> _logoScale;
  late Animation<double> _logoFade;
  late Animation<double> _contentFade;
  late Animation<Offset> _contentSlide;
  late Animation<double> _float;

  @override
  void initState() {
    super.initState();

    _logoCtrl = AnimationController(vsync: this, duration: const Duration(milliseconds: 900));
    _contentCtrl = AnimationController(vsync: this, duration: const Duration(milliseconds: 700));
    _floatCtrl = AnimationController(vsync: this, duration: const Duration(milliseconds: 2200))
      ..repeat(reverse: true);

    _logoScale = CurvedAnimation(parent: _logoCtrl, curve: Curves.elasticOut)
        .drive(Tween(begin: 0.0, end: 1.0));
    _logoFade = CurvedAnimation(parent: _logoCtrl, curve: const Interval(0.0, 0.5))
        .drive(Tween(begin: 0.0, end: 1.0));
    _contentFade = CurvedAnimation(parent: _contentCtrl, curve: Curves.easeOut)
        .drive(Tween(begin: 0.0, end: 1.0));
    _contentSlide = CurvedAnimation(parent: _contentCtrl, curve: Curves.easeOutCubic)
        .drive(Tween(begin: const Offset(0, 0.3), end: Offset.zero));
    _float = CurvedAnimation(parent: _floatCtrl, curve: Curves.easeInOut)
        .drive(Tween(begin: -8.0, end: 8.0));

    Future.delayed(const Duration(milliseconds: 200), () => _logoCtrl.forward());
    Future.delayed(const Duration(milliseconds: 800), () => _contentCtrl.forward());
  }

  @override
  void dispose() {
    _logoCtrl.dispose();
    _contentCtrl.dispose();
    _floatCtrl.dispose();
    super.dispose();
  }

  void _goToDictionary(BuildContext context) {
    final provider = context.read<AppProvider>();
    final dest = provider.isLoggedIn ? const MainShell() : const AuthScreen();
    Navigator.of(context).pushReplacement(
      PageRouteBuilder(
        pageBuilder: (_, __, ___) => dest,
        transitionsBuilder: (_, anim, __, child) =>
            FadeTransition(opacity: anim, child: child),
        transitionDuration: const Duration(milliseconds: 400),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bg1 = isDark ? const Color(0xFF0A1A12) : const Color(0xFFECFDF5);
    final bg2 = isDark ? const Color(0xFF0D2B1A) : const Color(0xFFD1FAE5);
    final textH = isDark ? const Color(0xFFD1FAE5) : const Color(0xFF064E3B);
    final textS = isDark ? const Color(0xFF6EE7B7) : const Color(0xFF047857);

    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [bg1, bg2],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              // Top decorative dots
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _Dot(size: 8, color: AppTheme.emeraldLight.withOpacity(0.5)),
                    _Dot(size: 5, color: AppTheme.emeraldLight.withOpacity(0.3)),
                  ],
                ),
              ),

              Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 32),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      // Floating logo
                      AnimatedBuilder(
                        animation: _float,
                        builder: (_, child) => Transform.translate(
                          offset: Offset(0, _float.value),
                          child: child,
                        ),
                        child: ScaleTransition(
                          scale: _logoScale,
                          child: FadeTransition(
                            opacity: _logoFade,
                            child: _LogoMark(isDark: isDark),
                          ),
                        ),
                      ),
                      const SizedBox(height: 40),

                      // Content
                      FadeTransition(
                        opacity: _contentFade,
                        child: SlideTransition(
                          position: _contentSlide,
                          child: Column(
                            children: [
                              // App name
                              RichText(
                                textAlign: TextAlign.center,
                                text: TextSpan(
                                  style: GoogleFonts.spaceGrotesk(
                                    fontSize: 38,
                                    fontWeight: FontWeight.w800,
                                    color: textH,
                                    letterSpacing: -1,
                                  ),
                                  children: [
                                    const TextSpan(text: 'eco'),
                                    TextSpan(
                                      text: 'Pedia',
                                      style: TextStyle(color: AppTheme.emerald),
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(height: 8),
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 5),
                                decoration: BoxDecoration(
                                  color: AppTheme.emerald.withOpacity(0.12),
                                  borderRadius: BorderRadius.circular(99),
                                  border: Border.all(color: AppTheme.emerald.withOpacity(0.3)),
                                ),
                                child: Text(
                                  'Kamus Istilah Ekonomi Indonesia',
                                  style: GoogleFonts.spaceGrotesk(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w600,
                                    color: AppTheme.emerald,
                                  ),
                                ),
                              ),
                              const SizedBox(height: 32),

                              // Description
                              Text(
                                'Pahami dunia ekonomi dengan mudah.\necoPedia hadir dengan 24 istilah ekonomi '
                                'lengkap, dari makro hingga pasar modal — '
                                'disajikan dengan bahasa yang jelas dan contoh nyata.',
                                textAlign: TextAlign.center,
                                style: GoogleFonts.inter(
                                  fontSize: 14,
                                  height: 1.75,
                                  color: textS,
                                ),
                              ),
                              const SizedBox(height: 36),

                              // Feature pills
                              Wrap(
                                spacing: 8,
                                runSpacing: 8,
                                alignment: WrapAlignment.center,
                                children: [
                                  _FeaturePill(icon: '📚', label: '24 Istilah', isDark: isDark),
                                  _FeaturePill(icon: '🔍', label: 'Cari & Filter', isDark: isDark),
                                  _FeaturePill(icon: '🔖', label: 'Simpan Favorit', isDark: isDark),
                                  _FeaturePill(icon: '🌙', label: 'Dark Mode', isDark: isDark),
                                ],
                              ),
                              const SizedBox(height: 44),

                              // CTA Button
                              SizedBox(
                                width: double.infinity,
                                child: ElevatedButton(
                                  onPressed: () => _goToDictionary(context),
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: AppTheme.emerald,
                                    foregroundColor: Colors.white,
                                    padding: const EdgeInsets.symmetric(vertical: 16),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(16),
                                    ),
                                    elevation: 0,
                                  ),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Text(
                                        'Mulai Jelajahi Kamus',
                                        style: GoogleFonts.spaceGrotesk(
                                          fontSize: 16,
                                          fontWeight: FontWeight.w700,
                                          color: Colors.white,
                                        ),
                                      ),
                                      const SizedBox(width: 8),
                                      const Icon(Icons.arrow_forward_rounded, size: 20, color: Colors.white),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              Padding(
                padding: const EdgeInsets.only(bottom: 24),
                child: Text(
                  'by ecoPedia © 2024',
                  style: GoogleFonts.inter(
                    fontSize: 11,
                    color: textS.withOpacity(0.5),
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

class _LogoMark extends StatelessWidget {
  final bool isDark;
  const _LogoMark({required this.isDark});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 130,
      height: 130,
      decoration: BoxDecoration(
        color: AppTheme.emerald,
        borderRadius: BorderRadius.circular(36),
        boxShadow: [
          BoxShadow(
            color: AppTheme.emerald.withOpacity(0.4),
            blurRadius: 32,
            offset: const Offset(0, 12),
          ),
        ],
      ),
      child: Stack(
        alignment: Alignment.center,
        children: [
          // BG circle
          Positioned(
            right: -10, bottom: -10,
            child: Container(
              width: 70, height: 70,
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.1),
                shape: BoxShape.circle,
              ),
            ),
          ),
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text('📊', style: TextStyle(fontSize: 40)),
              const SizedBox(height: 4),
              Text(
                'eco',
                style: GoogleFonts.spaceGrotesk(
                  fontSize: 18,
                  fontWeight: FontWeight.w800,
                  color: Colors.white,
                  letterSpacing: -0.5,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _FeaturePill extends StatelessWidget {
  final String icon;
  final String label;
  final bool isDark;
  const _FeaturePill({required this.icon, required this.label, required this.isDark});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
      decoration: BoxDecoration(
        color: isDark
            ? AppTheme.emerald.withOpacity(0.12)
            : AppTheme.emeraldSurface,
        borderRadius: BorderRadius.circular(99),
        border: Border.all(color: AppTheme.emerald.withOpacity(0.25)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(icon, style: const TextStyle(fontSize: 13)),
          const SizedBox(width: 5),
          Text(
            label,
            style: GoogleFonts.spaceGrotesk(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: isDark ? AppTheme.mint : AppTheme.emeraldDark,
            ),
          ),
        ],
      ),
    );
  }
}

class _Dot extends StatelessWidget {
  final double size;
  final Color color;
  const _Dot({required this.size, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size, height: size,
      decoration: BoxDecoration(color: color, shape: BoxShape.circle),
    );
  }
}
