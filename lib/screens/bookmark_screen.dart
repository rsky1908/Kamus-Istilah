import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../providers/app_provider.dart';
import '../utils/theme.dart';
import '../widgets/term_card.dart';
import '../screens/term_detail_screen.dart';

class BookmarkScreen extends StatelessWidget {
  const BookmarkScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bg = isDark ? const Color(0xFF0A1A12) : const Color(0xFFF0FDF4);
    final headerBg = isDark ? const Color(0xFF0D1F15) : Colors.white;
    final border = isDark ? const Color(0xFF1A3D28) : const Color(0xFFD1FAE5);
    final textH = isDark ? const Color(0xFFD1FAE5) : const Color(0xFF064E3B);
    final textS = isDark ? const Color(0xFF6EE7B7) : const Color(0xFF047857);

    return Consumer<AppProvider>(
      builder: (context, provider, _) {
        final bms = provider.bookmarkedTerms;
        return Scaffold(
          backgroundColor: bg,
          body: CustomScrollView(
            slivers: [
              SliverToBoxAdapter(
                child: Container(
                  color: headerBg,
                  child: SafeArea(
                    bottom: false,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: const EdgeInsets.fromLTRB(20, 16, 20, 16),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              RichText(
                                text: TextSpan(
                                  style: GoogleFonts.spaceGrotesk(fontSize: 22, fontWeight: FontWeight.w800, color: textH),
                                  children: [
                                    const TextSpan(text: 'Tersim'),
                                    TextSpan(text: 'pan', style: TextStyle(color: AppTheme.emerald)),
                                  ],
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text('${bms.length} istilah kamu simpan',
                                style: GoogleFonts.inter(fontSize: 12, color: textS.withOpacity(0.7))),
                            ],
                          ),
                        ),
                        Container(height: 1, color: border),
                      ],
                    ),
                  ),
                ),
              ),
              if (bms.isEmpty)
                SliverFillRemaining(
                  child: Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                          width: 80, height: 80,
                          decoration: BoxDecoration(
                            color: isDark ? const Color(0xFF1A3D28) : const Color(0xFFD1FAE5),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: const Center(child: Text('🔖', style: TextStyle(fontSize: 36))),
                        ),
                        const SizedBox(height: 16),
                        Text('Belum ada yang disimpan',
                          style: GoogleFonts.spaceGrotesk(fontSize: 16, fontWeight: FontWeight.w700, color: textS)),
                        const SizedBox(height: 6),
                        Text('Tekan ikon bookmark pada kartu istilah',
                          style: GoogleFonts.inter(fontSize: 13, color: textS.withOpacity(0.6))),
                      ],
                    ),
                  ),
                )
              else
                SliverPadding(
                  padding: const EdgeInsets.fromLTRB(16, 16, 16, 32),
                  sliver: SliverList(
                    delegate: SliverChildBuilderDelegate(
                      (ctx, i) => TermCard(
                        term: bms[i],
                        index: i,
                        onTap: () => TermDetailScreen.go(context, bms[i]),
                      ),
                      childCount: bms.length,
                    ),
                  ),
                ),
            ],
          ),
        );
      },
    );
  }
}
