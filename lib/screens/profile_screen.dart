import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../providers/app_provider.dart';
import '../utils/theme.dart';
import '../data/terms_data.dart';
import 'splash_screen.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bg = isDark ? const Color(0xFF0A1A12) : const Color(0xFFF0FDF4);
    final cardBg = isDark ? const Color(0xFF112318) : Colors.white;
    final border = isDark ? const Color(0xFF1A3D28) : const Color(0xFFD1FAE5);
    final textH = isDark ? const Color(0xFFD1FAE5) : const Color(0xFF064E3B);
    final textS = isDark ? const Color(0xFF6EE7B7) : const Color(0xFF047857);

    return Consumer<AppProvider>(
      builder: (context, provider, _) {
        final user = provider.currentUser;
        final bmCount = provider.bookmarks.length;
        final initial = user?.name.substring(0, user.name.length >= 2 ? 2 : 1).toUpperCase() ?? 'U';

        return Scaffold(
          backgroundColor: bg,
          body: CustomScrollView(
            slivers: [
              // ── Header ──
              SliverToBoxAdapter(
                child: Container(
                  color: isDark ? const Color(0xFF0D1F15) : Colors.white,
                  child: SafeArea(
                    bottom: false,
                    child: Column(
                      children: [
                        Padding(
                          padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
                          child: Row(
                            children: [
                              Text('Profil',
                                style: GoogleFonts.spaceGrotesk(
                                  fontSize: 22, fontWeight: FontWeight.w800, color: textH,
                                )),
                              const Spacer(),
                              // Theme toggle
                              GestureDetector(
                                onTap: provider.toggleTheme,
                                child: Container(
                                  padding: const EdgeInsets.all(9),
                                  decoration: BoxDecoration(
                                    color: isDark ? const Color(0xFF1A3D28) : const Color(0xFFD1FAE5),
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  child: Icon(
                                    provider.themeMode == ThemeMode.dark
                                        ? Icons.wb_sunny_outlined
                                        : Icons.nightlight_outlined,
                                    size: 20,
                                    color: AppTheme.emerald,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 24),

                        // Avatar
                        Container(
                          width: 90, height: 90,
                          decoration: BoxDecoration(
                            gradient: const LinearGradient(
                              colors: [AppTheme.emerald, AppTheme.teal],
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                            ),
                            shape: BoxShape.circle,
                            boxShadow: [
                              BoxShadow(color: AppTheme.emerald.withOpacity(0.4), blurRadius: 20, offset: const Offset(0, 8)),
                            ],
                          ),
                          child: Center(
                            child: Text(initial,
                              style: GoogleFonts.spaceGrotesk(
                                fontSize: 32, fontWeight: FontWeight.w800, color: Colors.white,
                              )),
                          ),
                        ),
                        const SizedBox(height: 14),
                        Text(user?.name ?? 'Pengguna',
                          style: GoogleFonts.spaceGrotesk(fontSize: 18, fontWeight: FontWeight.w700, color: textH)),
                        const SizedBox(height: 4),
                        Text(user?.email ?? '',
                          style: GoogleFonts.inter(fontSize: 13, color: textS.withOpacity(0.7))),
                        const SizedBox(height: 24),

                        // Stats row
                        Padding(
                          padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
                          child: Row(
                            children: [
                              _StatCard(
                                label: 'Total Istilah', value: '${kTerms.length}',
                                emoji: '📚', isDark: isDark, textH: textH, textS: textS, border: border, cardBg: cardBg,
                              ),
                              const SizedBox(width: 10),
                              _StatCard(
                                label: 'Tersimpan', value: '$bmCount',
                                emoji: '🔖', isDark: isDark, textH: textH, textS: textS, border: border, cardBg: cardBg,
                              ),
                              const SizedBox(width: 10),
                              _StatCard(
                                label: 'Kategori', value: '5',
                                emoji: '🗂️', isDark: isDark, textH: textH, textS: textS, border: border, cardBg: cardBg,
                              ),
                            ],
                          ),
                        ),
                        Container(height: 1, color: border),
                      ],
                    ),
                  ),
                ),
              ),

              // ── Settings list ──
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('PENGATURAN',
                        style: GoogleFonts.spaceGrotesk(
                          fontSize: 11, fontWeight: FontWeight.w700,
                          color: textS, letterSpacing: 0.08,
                        )),
                      const SizedBox(height: 12),

                      _SettingItem(
                        icon: Icons.palette_outlined,
                        label: provider.themeMode == ThemeMode.dark ? 'Mode Terang' : 'Mode Gelap',
                        subtitle: provider.themeMode == ThemeMode.dark ? 'Ganti ke tampilan terang' : 'Ganti ke tampilan gelap',
                        color: AppTheme.emerald,
                        cardBg: cardBg, border: border, textH: textH, textS: textS, isDark: isDark,
                        trailing: Switch(
                          value: provider.themeMode == ThemeMode.dark,
                          onChanged: (_) => provider.toggleTheme(),
                          activeColor: AppTheme.emerald,
                        ),
                        onTap: provider.toggleTheme,
                      ),
                      const SizedBox(height: 10),

                      _SettingItem(
                        icon: Icons.bookmark_outline_rounded,
                        label: 'Istilah Tersimpan',
                        subtitle: '$bmCount istilah sudah kamu simpan',
                        color: const Color(0xFF0891B2),
                        cardBg: cardBg, border: border, textH: textH, textS: textS, isDark: isDark,
                        trailing: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                          decoration: BoxDecoration(
                            color: const Color(0xFF0891B2).withOpacity(0.12),
                            borderRadius: BorderRadius.circular(99),
                          ),
                          child: Text('$bmCount',
                            style: GoogleFonts.spaceGrotesk(fontSize: 12, fontWeight: FontWeight.w700, color: const Color(0xFF0891B2))),
                        ),
                        onTap: () {},
                      ),
                      const SizedBox(height: 10),

                      _SettingItem(
                        icon: Icons.info_outline_rounded,
                        label: 'Tentang ecoPedia',
                        subtitle: 'Versi 1.0.0 · Kamus Ekonomi Indonesia',
                        color: const Color(0xFF7C3AED),
                        cardBg: cardBg, border: border, textH: textH, textS: textS, isDark: isDark,
                        trailing: Icon(Icons.chevron_right_rounded, color: textS.withOpacity(0.5)),
                        onTap: () => _showAbout(context, isDark, cardBg, textH, textS, border),
                      ),
                      const SizedBox(height: 24),

                      Text('AKUN',
                        style: GoogleFonts.spaceGrotesk(
                          fontSize: 11, fontWeight: FontWeight.w700,
                          color: textS, letterSpacing: 0.08,
                        )),
                      const SizedBox(height: 12),

                      GestureDetector(
                        onTap: () => _confirmLogout(context, provider),
                        child: Container(
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: const Color(0xFFFFF1F1),
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(color: const Color(0xFFFFCDD2)),
                          ),
                          child: Row(
                            children: [
                              Container(
                                padding: const EdgeInsets.all(8),
                                decoration: BoxDecoration(
                                  color: const Color(0xFFFFEBEE),
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: const Icon(Icons.logout_rounded, color: Color(0xFFE53935), size: 18),
                              ),
                              const SizedBox(width: 12),
                              Expanded(child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text('Keluar', style: GoogleFonts.spaceGrotesk(fontSize: 14, fontWeight: FontWeight.w700, color: const Color(0xFFE53935))),
                                  Text('Kamu akan keluar dari akun', style: GoogleFonts.inter(fontSize: 12, color: const Color(0xFFEF9A9A))),
                                ],
                              )),
                              const Icon(Icons.chevron_right_rounded, color: Color(0xFFE53935)),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 40),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  void _confirmLogout(BuildContext context, AppProvider provider) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Text('Keluar?', style: GoogleFonts.spaceGrotesk(fontWeight: FontWeight.w700)),
        content: Text('Yakin mau keluar dari ecoPedia?', style: GoogleFonts.inter()),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Batal', style: GoogleFonts.spaceGrotesk(color: AppTheme.emerald)),
          ),
          ElevatedButton(
            onPressed: () {
              provider.logout();
              Navigator.of(context).pushAndRemoveUntil(
                MaterialPageRoute(builder: (_) => const SplashScreen()),
                (_) => false,
              );
            },
            style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFFE53935), foregroundColor: Colors.white),
            child: Text('Keluar', style: GoogleFonts.spaceGrotesk(fontWeight: FontWeight.w600)),
          ),
        ],
      ),
    );
  }

  void _showAbout(BuildContext context, bool isDark, Color cardBg, Color textH, Color textS, Color border) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (_) => Container(
        margin: const EdgeInsets.all(16),
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: cardBg,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: border),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 60, height: 60,
              decoration: BoxDecoration(color: AppTheme.emerald, borderRadius: BorderRadius.circular(16)),
              child: const Center(child: Text('📊', style: TextStyle(fontSize: 28))),
            ),
            const SizedBox(height: 12),
            Text('ecoPedia', style: GoogleFonts.spaceGrotesk(fontSize: 20, fontWeight: FontWeight.w800, color: textH)),
            Text('Kamus Istilah Ekonomi Indonesia', style: GoogleFonts.inter(fontSize: 13, color: textS)),
            const SizedBox(height: 16),
            Text('Versi 1.0.0\nDibuat untuk memudahkan pemahaman istilah ekonomi bagi pelajar dan masyarakat umum Indonesia.',
              style: GoogleFonts.inter(fontSize: 13, color: textS, height: 1.7),
              textAlign: TextAlign.center),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  final String label, value, emoji;
  final bool isDark;
  final Color textH, textS, border, cardBg;
  const _StatCard({required this.label, required this.value, required this.emoji,
      required this.isDark, required this.textH, required this.textS,
      required this.border, required this.cardBg});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 12),
        decoration: BoxDecoration(
          color: isDark ? const Color(0xFF1A3D28) : const Color(0xFFECFDF5),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: border),
        ),
        child: Column(children: [
          Text(emoji, style: const TextStyle(fontSize: 18)),
          const SizedBox(height: 4),
          Text(value, style: GoogleFonts.spaceGrotesk(fontSize: 18, fontWeight: FontWeight.w800, color: AppTheme.emerald)),
          Text(label, style: GoogleFonts.inter(fontSize: 10, color: textS), textAlign: TextAlign.center),
        ]),
      ),
    );
  }
}

class _SettingItem extends StatelessWidget {
  final IconData icon;
  final String label, subtitle;
  final Color color, cardBg, border, textH, textS;
  final bool isDark;
  final Widget trailing;
  final VoidCallback onTap;

  const _SettingItem({
    required this.icon, required this.label, required this.subtitle,
    required this.color, required this.cardBg, required this.border,
    required this.textH, required this.textS, required this.isDark,
    required this.trailing, required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: cardBg,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: border),
        ),
        child: Row(children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, color: color, size: 18),
          ),
          const SizedBox(width: 12),
          Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(label, style: GoogleFonts.spaceGrotesk(fontSize: 14, fontWeight: FontWeight.w600, color: textH)),
            Text(subtitle, style: GoogleFonts.inter(fontSize: 12, color: textS.withOpacity(0.7))),
          ])),
          trailing,
        ]),
      ),
    );
  }
}
