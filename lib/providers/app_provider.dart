import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/user.dart';
import '../models/term.dart';
import '../data/terms_data.dart';

class AppProvider extends ChangeNotifier {
  AppUser? _currentUser;
  List<AppUser> _users = [];
  AppUser? get currentUser => _currentUser;
  bool get isLoggedIn => _currentUser != null;

  ThemeMode _themeMode = ThemeMode.light;
  ThemeMode get themeMode => _themeMode;

  List<int> _bookmarks = [];
  List<int> get bookmarks => _bookmarks;

  String _searchQuery = '';
  String _selectedCategory = 'Semua';
  String _selectedAlpha = '';
  String _sortMode = 'az';
  bool _showBookmarksOnly = false;

  String get searchQuery => _searchQuery;
  String get selectedCategory => _selectedCategory;
  String get selectedAlpha => _selectedAlpha;
  String get sortMode => _sortMode;
  bool get showBookmarksOnly => _showBookmarksOnly;

  AppProvider() { _load(); }

  Future<void> _load() async {
    final prefs = await SharedPreferences.getInstance();
    _themeMode = (prefs.getBool('dark') ?? false) ? ThemeMode.dark : ThemeMode.light;
    _bookmarks = (prefs.getStringList('bookmarks') ?? []).map(int.parse).toList();
    final usersJson = prefs.getStringList('users') ?? [];
    _users = usersJson.map((s) => AppUser.fromMap(jsonDecode(s))).toList();
    notifyListeners();
  }

  Future<void> _save() async {
    final prefs = await SharedPreferences.getInstance();
    prefs.setBool('dark', _themeMode == ThemeMode.dark);
    prefs.setStringList('bookmarks', _bookmarks.map((e) => e.toString()).toList());
    prefs.setStringList('users', _users.map((u) => jsonEncode(u.toMap())).toList());
  }

  // AUTH
  String? login(String email, String password) {
    if (email.isEmpty) return 'Masukkan email kamu.';
    if (!email.contains('@')) return 'Format email tidak valid.';
    if (password.length < 8) return 'Password minimal 8 karakter.';
    final stored = _users.where((u) => u.email == email).firstOrNull;
    if (stored != null && stored.password != password) return 'Password salah.';
    final name = stored?.name ?? email.split('@').first;
    _currentUser = AppUser(name: name, email: email, password: password);
    notifyListeners();
    return null;
  }

  String? register(String name, String email, String password) {
    if (name.isEmpty) return 'Masukkan nama kamu.';
    if (!email.contains('@')) return 'Format email tidak valid.';
    if (password.length < 8) return 'Password minimal 8 karakter.';
    if (_users.any((u) => u.email == email)) return 'Email sudah terdaftar.';
    final user = AppUser(name: name, email: email, password: password);
    _users.add(user);
    _currentUser = user;
    _save();
    notifyListeners();
    return null;
  }

  void logout() {
    _currentUser = null;
    _searchQuery = '';
    _selectedCategory = 'Semua';
    _selectedAlpha = '';
    _showBookmarksOnly = false;
    notifyListeners();
  }

  void toggleTheme() {
    _themeMode = _themeMode == ThemeMode.light ? ThemeMode.dark : ThemeMode.light;
    _save();
    notifyListeners();
  }

  bool isBookmarked(int id) => _bookmarks.contains(id);
  void toggleBookmark(int id) {
    if (_bookmarks.contains(id)) _bookmarks.remove(id);
    else _bookmarks.add(id);
    _save();
    notifyListeners();
  }

  List<Term> get bookmarkedTerms => kTerms.where((t) => _bookmarks.contains(t.id)).toList();

  void setSearch(String q) { _searchQuery = q; notifyListeners(); }
  void setCategory(String c) { _selectedCategory = c; _selectedAlpha = ''; notifyListeners(); }
  void setAlpha(String a) { _selectedAlpha = a; notifyListeners(); }
  void setSort(String s) { _sortMode = s; notifyListeners(); }
  void setShowBookmarks(bool v) { _showBookmarksOnly = v; notifyListeners(); }

  List<Term> get filteredTerms {
    List<Term> data = [...kTerms];
    if (_showBookmarksOnly) data = data.where((t) => _bookmarks.contains(t.id)).toList();
    if (_selectedCategory != 'Semua') data = data.where((t) => t.cat == _selectedCategory).toList();
    if (_selectedAlpha.isNotEmpty) data = data.where((t) => t.term.toUpperCase().startsWith(_selectedAlpha)).toList();
    if (_searchQuery.isNotEmpty) {
      final q = _searchQuery.toLowerCase();
      data = data.where((t) =>
        t.term.toLowerCase().contains(q) ||
        t.eng.toLowerCase().contains(q) ||
        t.def.toLowerCase().contains(q)).toList();
    }
    switch (_sortMode) {
      case 'za': data.sort((a, b) => b.term.compareTo(a.term)); break;
      case 'cat': data.sort((a, b) => a.cat.compareTo(b.cat)); break;
      default: data.sort((a, b) => a.term.compareTo(b.term));
    }
    return data;
  }

  int countByCategory(String cat) =>
      cat == 'Semua' ? kTerms.length : kTerms.where((t) => t.cat == cat).length;
}
