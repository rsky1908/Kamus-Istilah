import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../providers/app_provider.dart';
import '../utils/theme.dart';
import '../widgets/term_card.dart';
import '../screens/term_detail_screen.dart';
import '../data/terms_data.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen>
    with SingleTickerProviderStateMixin {
  final _searchCtrl = TextEditingController();
  late AnimationController _headerCtrl;
  late Animation<double> _headerFade;
  late Animation<Offset> _headerSlide;

  @override
  void initState() {
    super.initState();
    _headerCtrl = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 700));
    _headerFade = CurvedAnimation(parent: _headerCtrl, curve: Curves.easeOut)
        .drive(Tween(begin: 0.0, end: 1.0));
    _headerSlide =
        CurvedAnimation(parent: _headerCtrl, curve: Curves.easeOutCubic)
            .drive(Tween(begin: const Offset(0, -0.15), end: Offset.zero));
    _headerCtrl.forward();
  }

  @override
  void dispose() {
    _headerCtrl.dispose();
    _searchCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bg = isDark ? const Color(0xFF0A1A12) : const Color(0xFFF0FDF4);
    final headerBg = isDark ? const Color(0xFF0D1F15) : Colors.white;
    final border =
        isDark ? const Color(0xFF1A3D28) : const Color(0xFFD1FAE5);
    final textH =
        isDark ? const Color(0xFFD1FAE5) : const Color(0xFF064E3B);
    final textS =
        isDark ? const Color(0xFF6EE7B7) : const Color(0xFF047857);

    return Consumer<AppProvider>(
      builder: (ctx, provider, _) {
        final terms = provider.filteredTerms;

        return Scaffold(
          backgroundColor: bg,
          body: NestedScrollView(
            headerSliverBuilder: (ctx, _) => [
              SliverToBoxAdapter(
                child: FadeTransition(
                  opacity: _headerFade,
                  child: SlideTransition(
                    position: _headerSlide,
                    child: Container(
                      color: headerBg,
                      child: SafeArea(
                        bottom: false,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Top bar
                            Padding(
                              padding:
                                  const EdgeInsets.fromLTRB(20, 16, 16, 0),
                              child: Row(
                                children: [
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        RichText(
                                          text: TextSpan(
                                            style: GoogleFonts.spaceGrotesk(
                                              fontSize: 22,
                                              fontWeight: FontWeight.w800,
                                              color: textH,
                                            ),
                                            children: [
                                              const TextSpan(text: 'eco'),
                                              TextSpan(
                                                  text: 'Pedia',
                                                  style: TextStyle(
                                                      color:
                                                          AppTheme.emerald)),
                                            ],
                                          ),
                                        ),
                                        Text('Kamus Istilah Ekonomi',
                                            style: GoogleFonts.inter(
                                                fontSize: 12,
                                                color:
                                                    textS.withOpacity(0.7))),
                                      ],
                                    ),
                                  ),
                                  // Sort
                                  PopupMenuButton<String>(
                                    icon: Container(
                                      padding: const EdgeInsets.all(8),
                                      decoration: BoxDecoration(
                                        color: isDark
                                            ? const Color(0xFF1A3D28)
                                            : const Color(0xFFD1FAE5),
                                        borderRadius:
                                            BorderRadius.circular(10),
                                      ),
                                      child: Icon(Icons.sort_rounded,
                                          size: 18, color: AppTheme.emerald),
                                    ),
                                    color: headerBg,
                                    shape: RoundedRectangleBorder(
                                        borderRadius:
                                            BorderRadius.circular(14)),
                                    onSelected: provider.setSort,
                                    itemBuilder: (_) => [
                                      _menuItem('az', 'A → Z',
                                          provider.sortMode, AppTheme.emerald),
                                      _menuItem('za', 'Z → A',
                                          provider.sortMode, AppTheme.emerald),
                                      _menuItem('cat', 'Per Kategori',
                                          provider.sortMode, AppTheme.emerald),
                                    ],
                                  ),
                                ],
                              ),
                            ),

                            // Search bar
                            Padding(
                              padding:
                                  const EdgeInsets.fromLTRB(16, 14, 16, 0),
                              child: TextField(
                                controller: _searchCtrl,
                                onChanged: provider.setSearch,
                                style: GoogleFonts.inter(
                                    fontSize: 14,
                                    color: isDark
                                        ? const Color(0xFFD1FAE5)
                                        : const Color(0xFF064E3B)),
                                decoration: InputDecoration(
                                  hintText: 'Cari istilah ekonomi...',
                                  hintStyle: GoogleFonts.inter(
                                      fontSize: 14,
                                      color: textS.withOpacity(0.5)),
                                  prefixIcon: Padding(
                                    padding: const EdgeInsets.all(12),
                                    child: Icon(Icons.search_rounded,
                                        size: 20, color: AppTheme.emerald),
                                  ),
                                  suffixIcon: _searchCtrl.text.isNotEmpty
                                      ? IconButton(
                                          icon: Icon(Icons.clear_rounded,
                                              size: 18, color: textS),
                                          onPressed: () {
                                            _searchCtrl.clear();
                                            provider.setSearch('');
                                          },
                                        )
                                      : null,
                                  filled: true,
                                  fillColor: isDark
                                      ? const Color(0xFF112318)
                                      : const Color(0xFFECFDF5),
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(16),
                                    borderSide: BorderSide(color: border),
                                  ),
                                  enabledBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(16),
                                    borderSide: BorderSide(color: border),
                                  ),
                                  focusedBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(16),
                                    borderSide: const BorderSide(
                                        color: AppTheme.emerald, width: 1.5),
                                  ),
                                  contentPadding:
                                      const EdgeInsets.symmetric(
                                          horizontal: 16, vertical: 14),
                                ),
                              ),
                            ),

                            // Category chips
                            const SizedBox(height: 12),
                            SizedBox(
                              height: 36,
                              child: ListView.separated(
                                scrollDirection: Axis.horizontal,
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 16),
                                separatorBuilder: (_, __) =>
                                    const SizedBox(width: 8),
                                itemCount: kCategories.length,
                                itemBuilder: (_, i) {
                                  final cat = kCategories[i];
                                  final active =
                                      provider.selectedCategory == cat;
                                  final catC = cat == 'Semua'
                                      ? AppTheme.emerald
                                      : AppTheme.catColor(cat);
                                  return GestureDetector(
                                    onTap: () => provider.setCategory(cat),
                                    child: AnimatedContainer(
                                      duration:
                                          const Duration(milliseconds: 200),
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 14, vertical: 6),
                                      decoration: BoxDecoration(
                                        color: active
                                            ? catC
                                            : (isDark
                                                ? const Color(0xFF1A3D28)
                                                : const Color(0xFFECFDF5)),
                                        borderRadius:
                                            BorderRadius.circular(99),
                                        border: Border.all(
                                          color: active
                                              ? catC
                                              : catC.withOpacity(0.25),
                                        ),
                                      ),
                                      child: Text(cat,
                                          style: GoogleFonts.spaceGrotesk(
                                            fontSize: 12,
                                            fontWeight: FontWeight.w600,
                                            color: active
                                                ? Colors.white
                                                : textS,
                                          )),
                                    ),
                                  );
                                },
                              ),
                            ),

                            // A-Z filter
                            const SizedBox(height: 10),
                            SizedBox(
                              height: 32,
                              child: ListView.separated(
                                scrollDirection: Axis.horizontal,
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 16),
                                separatorBuilder: (_, __) =>
                                    const SizedBox(width: 4),
                                itemCount: 27,
                                itemBuilder: (_, i) {
                                  final alpha = i == 0
                                      ? ''
                                      : String.fromCharCode(64 + i);
                                  final label = i == 0 ? 'A-Z' : alpha;
                                  final active =
                                      provider.selectedAlpha == alpha;
                                  return GestureDetector(
                                    onTap: () => provider.setAlpha(alpha),
                                    child: AnimatedContainer(
                                      duration:
                                          const Duration(milliseconds: 150),
                                      width: i == 0 ? 40 : 28,
                                      decoration: BoxDecoration(
                                        color: active
                                            ? AppTheme.emerald
                                            : (isDark
                                                ? const Color(0xFF1A3D28)
                                                : const Color(0xFFECFDF5)),
                                        borderRadius:
                                            BorderRadius.circular(8),
                                      ),
                                      alignment: Alignment.center,
                                      child: Text(label,
                                          style: GoogleFonts.spaceGrotesk(
                                            fontSize: 11,
                                            fontWeight: FontWeight.w600,
                                            color: active
                                                ? Colors.white
                                                : textS,
                                          )),
                                    ),
                                  );
                                },
                              ),
                            ),

                            // Count
                            Padding(
                              padding:
                                  const EdgeInsets.fromLTRB(16, 10, 16, 12),
                              child: Row(
                                children: [
                                  Container(
                                    width: 4,
                                    height: 16,
                                    decoration: BoxDecoration(
                                        color: AppTheme.emerald,
                                        borderRadius:
                                            BorderRadius.circular(99)),
                                  ),
                                  const SizedBox(width: 8),
                                  Text('${terms.length} istilah ditemukan',
                                      style: GoogleFonts.spaceGrotesk(
                                          fontSize: 12,
                                          fontWeight: FontWeight.w600,
                                          color: textS)),
                                ],
                              ),
                            ),

                            Container(height: 1, color: border),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
            // FIX: pakai Builder supaya itemBuilder dapat context
            // yang punya Navigator (bukan context dari Consumer/NestedScrollView)
            body: terms.isEmpty
                ? _emptyState(textS, isDark)
                : Builder(
                    builder: (innerCtx) => ListView.builder(
                      padding:
                          const EdgeInsets.fromLTRB(16, 16, 16, 24),
                      itemCount: terms.length,
                      itemBuilder: (listCtx, i) => _AnimatedItem(
                        index: i,
                        child: TermCard(
                          term: terms[i],
                          index: i,
                          // FIX: pakai innerCtx bukan context dari Consumer
                          onTap: () =>
                              TermDetailScreen.go(innerCtx, terms[i]),
                        ),
                      ),
                    ),
                  ),
          ),
        );
      },
    );
  }

  Widget _emptyState(Color textS, bool isDark) => Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 80,
              height: 80,
              decoration: BoxDecoration(
                color: isDark
                    ? const Color(0xFF1A3D28)
                    : const Color(0xFFD1FAE5),
                borderRadius: BorderRadius.circular(20),
              ),
              child: const Center(
                  child: Text('🔍', style: TextStyle(fontSize: 36))),
            ),
            const SizedBox(height: 16),
            Text('Tidak ditemukan',
                style: GoogleFonts.spaceGrotesk(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: textS)),
            const SizedBox(height: 6),
            Text('Coba kata kunci atau filter lain',
                style: GoogleFonts.inter(
                    fontSize: 13, color: textS.withOpacity(0.6))),
          ],
        ),
      );

  PopupMenuItem<String> _menuItem(
      String value, String label, String current, Color accent) {
    final active = current == value;
    return PopupMenuItem(
      value: value,
      child: Row(children: [
        Text(label,
            style: GoogleFonts.spaceGrotesk(fontWeight: FontWeight.w500)),
        if (active) ...[
          const Spacer(),
          Icon(Icons.check_rounded, size: 16, color: accent)
        ],
      ]),
    );
  }
}

class _AnimatedItem extends StatefulWidget {
  final Widget child;
  final int index;
  const _AnimatedItem({required this.child, required this.index});
  @override
  State<_AnimatedItem> createState() => _AnimatedItemState();
}

class _AnimatedItemState extends State<_AnimatedItem>
    with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;
  late Animation<double> _fade;
  late Animation<Offset> _slide;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 400),
    );
    _fade = CurvedAnimation(parent: _ctrl, curve: Curves.easeOut)
        .drive(Tween(begin: 0.0, end: 1.0));
    _slide = CurvedAnimation(parent: _ctrl, curve: Curves.easeOutCubic)
        .drive(Tween(begin: const Offset(0, 0.12), end: Offset.zero));

    Future.delayed(Duration(milliseconds: widget.index * 60), () {
      if (mounted) _ctrl.forward();
    });
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => FadeTransition(
        opacity: _fade,
        child: SlideTransition(position: _slide, child: widget.child),
      );
}