const List<String> _arabicIndicDigits = [
  '٠',
  '١',
  '٢',
  '٣',
  '٤',
  '٥',
  '٦',
  '٧',
  '٨',
  '٩',
];

/// يحوّل الأرقام الإنجليزية إلى أرقام عربية-هندية للعرض داخل الواجهة.
String toArabicDigits(Object value) {
  return value.toString().replaceAllMapped(
    RegExp(r'[0-9]'),
    (match) => _arabicIndicDigits[int.parse(match[0]!)],
  );
}
