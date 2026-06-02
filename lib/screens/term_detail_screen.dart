import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../models/term.dart';
import '../providers/app_provider.dart';
import '../data/terms_data.dart';
import '../utils/theme.dart';

class TermDetailScreen extends StatefulWidget {
  final Term term;
  const TermDetailScreen({super.key, required this.term});

  static void go(BuildContext context, Term term) {
    Navigator.of(context).push(
      PageRouteBuilder(
        pageBuilder: (_, __, ___) => TermDetailScreen(term: term),
        transitionsBuilder: (_, anim, __, child) {
          final slide = Tween<Offset>(begin: const Offset(1, 0), end: Offset.zero)
              .animate(CurvedAnimation(parent: anim, curve: Curves.easeOutCubic));
          return SlideTransition(position: slide, child: child);
        },
        transitionDuration: const Duration(milliseconds: 350),
      ),
    );
  }

  @override
  State<TermDetailScreen> createState() => _TermDetailScreenState();
}

class _TermDetailScreenState extends State<TermDetailScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _animCtrl;
  late Animation<double> _fade;
  late Animation<Offset> _slide;

  @override
  void initState() {
    super.initState();
    _animCtrl = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 600));
    _fade = CurvedAnimation(parent: _animCtrl, curve: Curves.easeOut)
        .drive(Tween(begin: 0.0, end: 1.0));
    _slide = CurvedAnimation(parent: _animCtrl, curve: Curves.easeOutCubic)
        .drive(Tween(begin: const Offset(0, 0.1), end: Offset.zero));
    _animCtrl.forward();
  }

  @override
  void dispose() {
    _animCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final t = widget.term;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final catC = AppTheme.catColor(t.cat);
    final catS =
        isDark ? catC.withOpacity(0.15) : AppTheme.catSoft(t.cat);
    final bg = isDark ? const Color(0xFF0A1A12) : const Color(0xFFF0FDF4);
    final cardBg = isDark ? const Color(0xFF112318) : Colors.white;
    final border =
        isDark ? const Color(0xFF1A3D28) : const Color(0xFFD1FAE5);
    final textH =
        isDark ? const Color(0xFFD1FAE5) : const Color(0xFF064E3B);
    final textS =
        isDark ? const Color(0xFF6EE7B7) : const Color(0xFF047857);
    final textBody =
        isDark ? const Color(0xFFA7F3D0) : const Color(0xFF065F46);

    return Consumer<AppProvider>(
      builder: (context, provider, _) {
        final isBm = provider.isBookmarked(t.id);
        return Scaffold(
          backgroundColor: bg,
          body: CustomScrollView(
            slivers: [
              // ── Hero App Bar ──
              SliverAppBar(
                expandedHeight: 220,
                pinned: true,
                backgroundColor: cardBg,
                surfaceTintColor: Colors.transparent,
                leading: GestureDetector(
                  onTap: () => Navigator.pop(context),
                  child: Container(
                    margin: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: catS,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(Icons.arrow_back_ios_new_rounded,
                        size: 18, color: catC),
                  ),
                ),
                actions: [
                  GestureDetector(
                    onTap: () => provider.toggleBookmark(t.id),
                    child: Container(
                      margin: const EdgeInsets.all(8),
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: isBm ? catC.withOpacity(0.15) : catS,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: AnimatedSwitcher(
                        duration: const Duration(milliseconds: 200),
                        transitionBuilder: (child, anim) =>
                            ScaleTransition(scale: anim, child: child),
                        child: Icon(
                          isBm
                              ? Icons.bookmark_rounded
                              : Icons.bookmark_outline_rounded,
                          key: ValueKey(isBm),
                          color: isBm ? catC : textS,
                          size: 22,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 4),
                ],
                flexibleSpace: FlexibleSpaceBar(
                  background: Container(
                    decoration: BoxDecoration(
                      color: cardBg,
                      border: Border(bottom: BorderSide(color: border)),
                    ),
                    child: SafeArea(
                      child: Padding(
                        padding: const EdgeInsets.fromLTRB(20, 60, 20, 20),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            Row(
                              children: [
                                Container(
                                  width: 60,
                                  height: 60,
                                  decoration: BoxDecoration(
                                    gradient: LinearGradient(
                                      colors: [
                                        catC,
                                        catC.withOpacity(0.6)
                                      ],
                                      begin: Alignment.topLeft,
                                      end: Alignment.bottomRight,
                                    ),
                                    borderRadius: BorderRadius.circular(18),
                                    boxShadow: [
                                      BoxShadow(
                                          color: catC.withOpacity(0.4),
                                          blurRadius: 16,
                                          offset: const Offset(0, 6)),
                                    ],
                                  ),
                                  child: Center(
                                    child: Text(_catEmoji(t.cat),
                                        style:
                                            const TextStyle(fontSize: 28)),
                                  ),
                                ),
                                const SizedBox(width: 14),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Container(
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 10, vertical: 4),
                                        decoration: BoxDecoration(
                                            color: catS,
                                            borderRadius:
                                                BorderRadius.circular(99)),
                                        child: Text(t.cat,
                                            style:
                                                GoogleFonts.spaceGrotesk(
                                                    fontSize: 11,
                                                    fontWeight:
                                                        FontWeight.w700,
                                                    color: catC)),
                                      ),
                                      const SizedBox(height: 8),
                                      Text(
                                        t.term,
                                        style: GoogleFonts.spaceGrotesk(
                                            fontSize: 24,
                                            fontWeight: FontWeight.w800,
                                            color: textH,
                                            height: 1.2),
                                      ),
                                      Text(
                                        t.eng,
                                        style: GoogleFonts.inter(
                                            fontSize: 13,
                                            fontStyle: FontStyle.italic,
                                            color: textS.withOpacity(0.7)),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),

              // ── Content ──
              SliverToBoxAdapter(
                child: FadeTransition(
                  opacity: _fade,
                  child: SlideTransition(
                    position: _slide,
                    child: Padding(
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Short summary card
                          _SectionCard(
                            bg: catS,
                            border: catC.withOpacity(0.2),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Icon(Icons.lightbulb_outline_rounded,
                                    color: catC, size: 18),
                                const SizedBox(width: 10),
                                Expanded(
                                  child: Text(
                                    t.short,
                                    style: GoogleFonts.inter(
                                        fontSize: 14,
                                        height: 1.7,
                                        color: isDark ? textH : catC,
                                        fontWeight: FontWeight.w500),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 16),

                          // Definisi
                          _Label(text: 'DEFINISI LENGKAP', color: textS),
                          const SizedBox(height: 10),
                          _SectionCard(
                            bg: cardBg,
                            border: border,
                            child: Text(
                              t.def,
                              style: GoogleFonts.inter(
                                  fontSize: 14,
                                  height: 1.8,
                                  color: textBody),
                            ),
                          ),
                          const SizedBox(height: 16),

                          // Contoh
                          _Label(
                              text: 'CONTOH PENGGUNAAN', color: textS),
                          const SizedBox(height: 10),
                          // FIX: leftAccent via Stack+Positioned, bukan Row + height:infinity
                          _SectionCard(
                            bg: cardBg,
                            border: border,
                            leftAccent: catC,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(children: [
                                  Icon(Icons.format_quote_rounded,
                                      color: catC, size: 18),
                                  const SizedBox(width: 6),
                                  Text('Contoh kalimat',
                                      style: GoogleFonts.spaceGrotesk(
                                          fontSize: 11,
                                          fontWeight: FontWeight.w700,
                                          color: catC)),
                                ]),
                                const SizedBox(height: 8),
                                Text(
                                  t.ex,
                                  style: GoogleFonts.inter(
                                      fontSize: 14,
                                      height: 1.75,
                                      fontStyle: FontStyle.italic,
                                      color: textBody),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 24),

                          // Related category
                          _RelatedCategory(
                              term: t,
                              isDark: isDark,
                              catC: catC,
                              catS: catS,
                              textH: textH,
                              textS: textS),
                          const SizedBox(height: 40),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  String _catEmoji(String cat) {
    const m = {
      'Makro': '🌍',
      'Mikro': '🔬',
      'Pasar Modal': '📈',
      'Moneter': '🏦',
      'Perdagangan': '🚢'
    };
    return m[cat] ?? '📊';
  }
}

class _SectionCard extends StatelessWidget {
  final Widget child;
  final Color bg, border;
  final Color? leftAccent;
  const _SectionCard(
      {required this.child,
      required this.bg,
      required this.border,
      this.leftAccent});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.only(
        // FIX: kalau ada leftAccent, tambah padding kiri buat ruang accent bar
        left: leftAccent != null ? 20 : 16,
        right: 16,
        top: 16,
        bottom: 16,
      ),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: border),
        // FIX: pakai Stack + Positioned untuk accent bar, bukan Row + height:infinity
        boxShadow: [
          BoxShadow(
              color: Colors.black.withOpacity(0.03),
              blurRadius: 8,
              offset: const Offset(0, 2))
        ],
      ),
      child: Stack(
        children: [
          // FIX: accent bar pakai Positioned.fill → tidak butuh height:infinity
          if (leftAccent != null)
            Positioned(
              left: -20, // offset balik ke edge container (padding kiri 20)
              top: 0,
              bottom: 0,
              width: 3,
              child: Container(
                decoration: BoxDecoration(
                  color: leftAccent,
                  borderRadius: BorderRadius.circular(99),
                ),
              ),
            ),
          child,
        ],
      ),
    );
  }
}

class _Label extends StatelessWidget {
  final String text;
  final Color color;
  const _Label({required this.text, required this.color});

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: GoogleFonts.spaceGrotesk(
          fontSize: 11,
          fontWeight: FontWeight.w700,
          color: color,
          letterSpacing: 0.06),
    );
  }
}

class _RelatedCategory extends StatelessWidget {
  final Term term;
  final bool isDark;
  final Color catC, catS, textH, textS;

  const _RelatedCategory(
      {required this.term,
      required this.isDark,
      required this.catC,
      required this.catS,
      required this.textH,
      required this.textS});

  @override
  Widget build(BuildContext context) {
    final related = kTerms
        .where((t) => t.cat == term.cat && t.id != term.id)
        .take(3)
        .toList();
    if (related.isEmpty) return const SizedBox.shrink();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _Label(
            text: 'ISTILAH TERKAIT — ${term.cat.toUpperCase()}',
            color: textS),
        const SizedBox(height: 10),
        ...related.map((t) => GestureDetector(
              onTap: () => TermDetailScreen.go(context, t),
              child: Container(
                margin: const EdgeInsets.only(bottom: 8),
                padding: const EdgeInsets.symmetric(
                    horizontal: 14, vertical: 12),
                decoration: BoxDecoration(
                  color: catS,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: catC.withOpacity(0.2)),
                ),
                child: Row(
                  children: [
                    Expanded(
                        child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(t.term,
                            style: GoogleFonts.spaceGrotesk(
                                fontSize: 13,
                                fontWeight: FontWeight.w700,
                                color: catC)),
                        Text(t.eng,
                            style: GoogleFonts.inter(
                                fontSize: 11,
                                fontStyle: FontStyle.italic,
                                color: catC.withOpacity(0.7))),
                      ],
                    )),
                    Icon(Icons.arrow_forward_ios_rounded,
                        size: 13, color: catC),
                  ],
                ),
              ),
            )),
      ],
    );
  }
}