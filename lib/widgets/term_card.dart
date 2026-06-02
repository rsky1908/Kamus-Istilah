import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../models/term.dart';
import '../providers/app_provider.dart';
import '../utils/theme.dart';

class TermCard extends StatefulWidget {
  final Term term;
  final VoidCallback onTap;
  final int index;

  const TermCard({super.key, required this.term, required this.onTap, this.index = 0});

  @override
  State<TermCard> createState() => _TermCardState();
}

class _TermCardState extends State<TermCard>
    with SingleTickerProviderStateMixin {
  late AnimationController _hoverCtrl;
  late Animation<double> _scale;
  bool _pressed = false;

  @override
  void initState() {
    super.initState();
    _hoverCtrl = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 120));
    _scale = Tween(begin: 1.0, end: 0.97).animate(
        CurvedAnimation(parent: _hoverCtrl, curve: Curves.easeOut));
  }

  @override
  void dispose() {
    _hoverCtrl.dispose();
    super.dispose();
  }

  void _onTapDown(TapDownDetails _) {
    _hoverCtrl.forward();
    setState(() => _pressed = true);
  }

  void _onTapUp(TapUpDetails _) {
    _hoverCtrl.reverse();
    setState(() => _pressed = false);
  }

  void _onTapCancel() {
    _hoverCtrl.reverse();
    setState(() => _pressed = false);
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final catC = AppTheme.catColor(widget.term.cat);
    final catS = isDark ? catC.withOpacity(0.15) : AppTheme.catSoft(widget.term.cat);
    final cardBg = isDark ? const Color(0xFF112318) : Colors.white;
    final border = isDark ? catC.withOpacity(0.25) : catC.withOpacity(0.18);
    final textH = isDark ? const Color(0xFFD1FAE5) : const Color(0xFF064E3B);
    final textS = isDark ? const Color(0xFF6EE7B7) : const Color(0xFF047857);

    return Consumer<AppProvider>(
      builder: (ctx, provider, _) {
        final isBm = provider.isBookmarked(widget.term.id);
        return AnimatedBuilder(
          animation: _scale,
          builder: (_, child) =>
              Transform.scale(scale: _scale.value, child: child),
          child: GestureDetector(
            onTapDown: _onTapDown,
            onTapUp: _onTapUp,
            onTapCancel: _onTapCancel,
            // FIX: onTap (bukan onTapUp) supaya navigasi reliable
            onTap: widget.onTap,
            child: Container(
              margin: const EdgeInsets.only(bottom: 12),
              decoration: BoxDecoration(
                color: cardBg,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: border, width: 1.5),
                boxShadow: [
                  BoxShadow(
                    color: catC.withOpacity(isDark ? 0.08 : 0.06),
                    blurRadius: 16,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Coloured top accent strip
                    Container(
                      height: 4,
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                            colors: [catC, catC.withOpacity(0.4)]),
                      ),
                    ),

                    Padding(
                      padding: const EdgeInsets.fromLTRB(16, 14, 16, 16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Header row
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              // Category icon bubble
                              Container(
                                width: 46,
                                height: 46,
                                decoration: BoxDecoration(
                                  color: catS,
                                  borderRadius: BorderRadius.circular(13),
                                ),
                                child: Center(
                                  child: Text(
                                    _catEmoji(widget.term.cat),
                                    style: const TextStyle(fontSize: 22),
                                  ),
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      widget.term.term,
                                      style: GoogleFonts.spaceGrotesk(
                                        fontSize: 16,
                                        fontWeight: FontWeight.w700,
                                        color: textH,
                                      ),
                                    ),
                                    const SizedBox(height: 2),
                                    Text(
                                      widget.term.eng,
                                      style: GoogleFonts.inter(
                                        fontSize: 11,
                                        fontStyle: FontStyle.italic,
                                        color: textS.withOpacity(0.7),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              // FIX: Bookmark pakai GestureDetector dengan stopPropagation
                              GestureDetector(
                                onTap: () {
                                  provider.toggleBookmark(widget.term.id);
                                },
                                // Penting: stop event supaya tidak trigger onTap card
                                behavior: HitTestBehavior.opaque,
                                child: AnimatedContainer(
                                  duration: const Duration(milliseconds: 200),
                                  padding: const EdgeInsets.all(7),
                                  decoration: BoxDecoration(
                                    color: isBm
                                        ? catC.withOpacity(0.12)
                                        : catS,
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  child: AnimatedSwitcher(
                                    duration: const Duration(milliseconds: 200),
                                    transitionBuilder: (child, anim) =>
                                        ScaleTransition(
                                            scale: anim, child: child),
                                    child: Icon(
                                      isBm
                                          ? Icons.bookmark_rounded
                                          : Icons.bookmark_outline_rounded,
                                      key: ValueKey(isBm),
                                      color: isBm
                                          ? catC
                                          : textS.withOpacity(0.5),
                                      size: 20,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 12),

                          // Category tag
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 10, vertical: 4),
                            decoration: BoxDecoration(
                              color: catS,
                              borderRadius: BorderRadius.circular(99),
                            ),
                            child: Text(
                              widget.term.cat,
                              style: GoogleFonts.spaceGrotesk(
                                fontSize: 10,
                                fontWeight: FontWeight.w700,
                                color: catC,
                              ),
                            ),
                          ),
                          const SizedBox(height: 10),

                          // Short def
                          Text(
                            widget.term.short,
                            style: GoogleFonts.inter(
                              fontSize: 13,
                              height: 1.65,
                              color: textS,
                            ),
                            maxLines: 3,
                            overflow: TextOverflow.ellipsis,
                          ),
                          const SizedBox(height: 12),

                          // Divider
                          Container(height: 1, color: border),
                          const SizedBox(height: 10),

                          // Footer - FIX: tidak perlu GestureDetector terpisah,
                          // sudah di-handle oleh onTap di atas
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Row(children: [
                                Icon(Icons.menu_book_outlined,
                                    size: 13, color: textS.withOpacity(0.6)),
                                const SizedBox(width: 5),
                                Text(
                                  'Lihat penjelasan lengkap',
                                  style: GoogleFonts.spaceGrotesk(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w600,
                                    color: catC,
                                  ),
                                ),
                              ]),
                              Icon(Icons.chevron_right_rounded,
                                  size: 18, color: catC),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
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
      'Perdagangan': '🚢',
    };
    return m[cat] ?? '📊';
  }
}