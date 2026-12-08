/// Writes an Egyptian mobile number in groups: 01012345678 -> 010 1234 5678.
/// Any other text is returned as it is.
String formatPhone(String phone) {
  final String digits = phone.replaceAll(' ', '');
  if (digits.length != 11) return phone;

  return '${digits.substring(0, 3)} '
      '${digits.substring(3, 7)} '
      '${digits.substring(7)}';
}
