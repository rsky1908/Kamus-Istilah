import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../providers/app_provider.dart';
import '../utils/theme.dart';
import 'main_shell.dart';

class AuthScreen extends StatefulWidget {
  const AuthScreen({super.key});
  @override
  State<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends State<AuthScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tab;
  final _loginEmail = TextEditingController();
  final _loginPass  = TextEditingController();
  final _regName    = TextEditingController();
  final _regEmail   = TextEditingController();
  final _regPass    = TextEditingController();
  String? _err;
  bool _obscureL = true, _obscureR = true;

  @override
  void initState() {
    super.initState();
    _tab = TabController(length: 2, vsync: this)
      ..addListener(() => setState(() => _err = null));
  }

  @override
  void dispose() {
    _tab.dispose();
    _loginEmail.dispose(); _loginPass.dispose();
    _regName.dispose(); _regEmail.dispose(); _regPass.dispose();
    super.dispose();
  }

  void _navigate() {
    Navigator.of(context).pushReplacement(PageRouteBuilder(
      pageBuilder: (_, __, ___) => const MainShell(),
      transitionsBuilder: (_, a, __, child) => FadeTransition(opacity: a, child: child),
      transitionDuration: const Duration(milliseconds: 350),
    ));
  }

  void _doLogin() {
    final err = context.read<AppProvider>().login(_loginEmail.text.trim(), _loginPass.text);
    if (err != null) { setState(() => _err = err); return; }
    _navigate();
  }

  void _doReg() {
    final err = context.read<AppProvider>().register(_regName.text.trim(), _regEmail.text.trim(), _regPass.text);
    if (err != null) { setState(() => _err = err); return; }
    _navigate();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bg = isDark ? const Color(0xFF0A1A12) : const Color(0xFFECFDF5);
    final card = isDark ? const Color(0xFF112318) : Colors.white;
    final border = isDark ? const Color(0xFF1A3D28) : const Color(0xFFBBF7D0);
    final muted = isDark ? const Color(0xFF6EE7B7) : const Color(0xFF047857);

    return Scaffold(
      backgroundColor: bg,
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 420),
            child: Column(
              children: [
                // Logo
                Container(
                  width: 64, height: 64,
                  decoration: BoxDecoration(
                    color: AppTheme.emerald,
                    borderRadius: BorderRadius.circular(18),
                    boxShadow: [BoxShadow(color: AppTheme.emerald.withOpacity(0.35), blurRadius: 20, offset: const Offset(0, 8))],
                  ),
                  child: const Center(child: Text('📊', style: TextStyle(fontSize: 28))),
                ),
                const SizedBox(height: 16),
                RichText(
                  text: TextSpan(
                    style: GoogleFonts.spaceGrotesk(fontSize: 28, fontWeight: FontWeight.w800,
                        color: isDark ? const Color(0xFFD1FAE5) : const Color(0xFF064E3B)),
                    children: [
                      const TextSpan(text: 'eco'),
                      TextSpan(text: 'Pedia', style: TextStyle(color: AppTheme.emerald)),
                    ],
                  ),
                ),
                const SizedBox(height: 6),
                Text('Masuk untuk mulai belajar ekonomi',
                  style: GoogleFonts.inter(fontSize: 13, color: muted)),
                const SizedBox(height: 28),

                // Card
                Container(
                  decoration: BoxDecoration(
                    color: card,
                    borderRadius: BorderRadius.circular(24),
                    border: Border.all(color: border),
                    boxShadow: [BoxShadow(color: Colors.black.withOpacity(isDark ? 0.3 : 0.06), blurRadius: 24, offset: const Offset(0, 8))],
                  ),
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    children: [
                      // Tab switcher
                      Container(
                        decoration: BoxDecoration(
                          color: isDark ? const Color(0xFF1A3D28) : const Color(0xFFD1FAE5),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        padding: const EdgeInsets.all(3),
                        child: TabBar(
                          controller: _tab,
                          indicator: BoxDecoration(
                            color: AppTheme.emerald,
                            borderRadius: BorderRadius.circular(9),
                          ),
                          indicatorSize: TabBarIndicatorSize.tab,
                          dividerColor: Colors.transparent,
                          labelColor: Colors.white,
                          unselectedLabelColor: muted,
                          labelStyle: GoogleFonts.spaceGrotesk(fontWeight: FontWeight.w600, fontSize: 13),
                          tabs: const [Tab(text: 'Masuk'), Tab(text: 'Daftar')],
                        ),
                      ),
                      const SizedBox(height: 22),

                      // Error
                      if (_err != null) ...[
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                          decoration: BoxDecoration(
                            color: const Color(0xFFFEF2F2),
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(color: const Color(0xFFFECACA)),
                          ),
                          child: Row(children: [
                            const Icon(Icons.error_outline, color: Color(0xFFDC2626), size: 16),
                            const SizedBox(width: 8),
                            Expanded(child: Text(_err!, style: const TextStyle(color: Color(0xFFDC2626), fontSize: 13))),
                          ]),
                        ),
                        const SizedBox(height: 16),
                      ],

                      SizedBox(
                        height: _tab.index == 0 ? 210 : 270,
                        child: TabBarView(
                          controller: _tab,
                          children: [_loginForm(isDark, muted), _regForm(isDark, muted)],
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text('Demo: email apapun + password 8+ karakter',
                        style: GoogleFonts.inter(fontSize: 11, color: muted.withOpacity(0.7)),
                        textAlign: TextAlign.center),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _loginForm(bool isDark, Color muted) => Column(children: [
    _field(_loginEmail, 'Email', 'email@kamu.com', isDark, muted, type: TextInputType.emailAddress),
    const SizedBox(height: 12),
    _field(_loginPass, 'Kata Sandi', '••••••••', isDark, muted, obscure: _obscureL,
        onToggle: () => setState(() => _obscureL = !_obscureL), onSubmit: _doLogin),
    const SizedBox(height: 18),
    _submitBtn('Masuk →', _doLogin),
  ]);

  Widget _regForm(bool isDark, Color muted) => Column(children: [
    _field(_regName, 'Nama', 'Nama kamu', isDark, muted),
    const SizedBox(height: 10),
    _field(_regEmail, 'Email', 'email@kamu.com', isDark, muted, type: TextInputType.emailAddress),
    const SizedBox(height: 10),
    _field(_regPass, 'Kata Sandi', 'Min. 8 karakter', isDark, muted, obscure: _obscureR,
        onToggle: () => setState(() => _obscureR = !_obscureR), onSubmit: _doReg),
    const SizedBox(height: 18),
    _submitBtn('Buat Akun →', _doReg),
  ]);

  Widget _field(TextEditingController ctrl, String label, String hint,
      bool isDark, Color muted, {
        TextInputType? type,
        bool obscure = false,
        VoidCallback? onToggle,
        VoidCallback? onSubmit,
      }) {
    final fill = isDark ? const Color(0xFF0D2B1A) : const Color(0xFFF0FDF4);
    final border = isDark ? const Color(0xFF1A3D28) : const Color(0xFFBBF7D0);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label.toUpperCase(),
          style: GoogleFonts.spaceGrotesk(fontSize: 10, fontWeight: FontWeight.w600,
              color: muted, letterSpacing: 0.06)),
        const SizedBox(height: 5),
        TextField(
          controller: ctrl,
          keyboardType: type,
          obscureText: obscure,
          onSubmitted: onSubmit != null ? (_) => onSubmit() : null,
          style: GoogleFonts.inter(fontSize: 14,
              color: isDark ? const Color(0xFFD1FAE5) : const Color(0xFF064E3B)),
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: GoogleFonts.inter(fontSize: 14, color: muted.withOpacity(0.5)),
            filled: true,
            fillColor: fill,
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide(color: border)),
            enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide(color: border)),
            focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: const BorderSide(color: AppTheme.emerald, width: 1.5)),
            contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
            suffixIcon: onToggle != null ? IconButton(
              icon: Icon(obscure ? Icons.visibility_off_outlined : Icons.visibility_outlined,
                size: 18, color: muted),
              onPressed: onToggle,
            ) : null,
          ),
        ),
      ],
    );
  }

  Widget _submitBtn(String label, VoidCallback onTap) => SizedBox(
    width: double.infinity,
    child: ElevatedButton(
      onPressed: onTap,
      style: ElevatedButton.styleFrom(
        backgroundColor: AppTheme.emerald,
        foregroundColor: Colors.white,
        padding: const EdgeInsets.symmetric(vertical: 14),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        elevation: 0,
      ),
      child: Text(label, style: GoogleFonts.spaceGrotesk(fontWeight: FontWeight.w700, fontSize: 15)),
    ),
  );
}
