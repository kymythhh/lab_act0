import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../constant.dart';
import 'custom_text.dart';
 
class ActionButton extends StatelessWidget {
  const ActionButton({
    super.key,
    required this.icon,
    required this.label,
    required this.onPressed,
    this.color = FB_DARK_PRIMARY,
  });
 
  final IconData icon;
  final String label;
  final VoidCallback onPressed;
  final Color color;
 
  @override
  Widget build(BuildContext context) {
    return TextButton.icon(
      onPressed: onPressed,
      icon: Icon(icon, color: color),
      label: CustomText(
        text: label,
        fontSize: ScreenUtil().setSp(12),
        color: color,
      ),
    );
  }
}

class LikeButton extends StatefulWidget {
  const LikeButton({super.key, required this.initialLikes});
  final int initialLikes;
 
  @override
  State<LikeButton> createState() => _LikeButtonState();
}
 
class _LikeButtonState extends State<LikeButton> {
  bool _liked = false;
 
  @override
  Widget build(BuildContext context) {
    final count = widget.initialLikes + (_liked ? 1 : 0);
    return ActionButton(
      icon: _liked ? Icons.thumb_up : Icons.thumb_up_outlined,
      label: count.toString(),
      color: _liked ? FB_PRIMARY : Colors.grey,
      onPressed: () => setState(() => _liked = !_liked),
    );
  }
}