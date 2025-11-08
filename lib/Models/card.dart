// ignore_for_file: camel_case_types

class card {
  final String image;
  final String text;
  final Function() onTap;
  const card({required this.image, required this.text, required this.onTap});
}
