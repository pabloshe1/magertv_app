class Validators {
  static String? email(String? v) {
    final s = (v ?? '').trim();
    if (s.isEmpty) return 'Email wajib diisi';
    if (!RegExp(r'^[\w.+-]+@[\w-]+\.[\w.-]+$').hasMatch(s)) {
      return 'Format email tidak valid';
    }
    return null;
  }

  static String? password(String? v) {
    final s = v ?? '';
    if (s.isEmpty) return 'Sandi wajib diisi';
    if (s.length < 6) return 'Sandi minimal 6 karakter';
    return null;
  }

  static String? confirm(String? v, String? original) {
    if ((v ?? '').isEmpty) return 'Ulangi sandi';
    if (v != original) return 'Sandi tidak sama';
    return null;
  }
}
