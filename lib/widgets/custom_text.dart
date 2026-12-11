import 'package:flutter/material.dart';
 
class CustomText extends StatelessWidget {
  const CustomText({
    super.key,
    required this.text,
    required this.fontSize,
    required this.color,
    this.fontFamily = 'Frutiger',
    this.fontWeight = FontWeight.normal,
    this.textAlign = TextAlign.left,
    this.letterSpacing = 0,
    this.fontStyle = FontStyle.normal,
  });
 
  final String text;
  final double fontSize, letterSpacing;
  final Color color;
  final FontWeight fontWeight;
  final TextAlign textAlign;
  final String fontFamily;
  final FontStyle fontStyle;
 
  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      textAlign: textAlign,
      style: TextStyle(
        fontFamily: fontFamily,
        fontStyle: fontStyle,
        fontSize: fontSize,
        color: color,
        fontWeight: fontWeight,
        letterSpacing: letterSpacing,
      ),
    );
  }
}
 
/// Shows an asset or network image, falling back to a placeholder when the
/// path is empty, missing, still loading, or fails to load.
class SafeImage extends StatelessWidget {
  const SafeImage(
    this.path, {
    super.key,
    this.width = double.infinity,
    this.height,
    this.fit = BoxFit.cover,
    this.placeholderIcon = Icons.image_outlined,
  });
 
  final String? path;
  final double width;
  final double? height;
  final BoxFit fit;
  final IconData placeholderIcon;
 
  Widget _placeholder() => Container(
        width: width,
        height: height,
        color: Colors.grey[300],
        alignment: Alignment.center,
        child: FittedBox(
          fit: BoxFit.scaleDown,
          child: Padding(
            padding: const EdgeInsets.all(4),
            child: Icon(placeholderIcon, color: Colors.grey, size: 40),
          ),
        ),
      );
 
  @override
  Widget build(BuildContext context) {
    final p = path;
    if (p == null || p.isEmpty) return _placeholder();
 
    if (p.startsWith('http')) {
      return Image.network(
        p,
        width: width,
        height: height,
        fit: fit,
        loadingBuilder: (_, child, progress) =>
            progress == null ? child : _placeholder(),
        errorBuilder: (_, __, ___) => _placeholder(),
      );
    }
    return Image.asset(
      p,
      width: width,
      height: height,
      fit: fit,
      errorBuilder: (_, __, ___) => _placeholder(),
    );
  }
}
 
/// Circular avatar that shows [icon] when there is no image.
class AssetAvatar extends StatelessWidget {
  const AssetAvatar({
    super.key,
    this.path,
    required this.radius,
    this.icon = Icons.person,
  });
 
  final String? path;
  final double radius;
  final IconData icon;
 
  @override
  Widget build(BuildContext context) {
    return SizedBox.square(
      dimension: radius * 2,
      child: ClipOval(
        child: SafeImage(
          path,
          width: radius * 2,
          height: radius * 2,
          placeholderIcon: icon,
        ),
      ),
    );
  }
}