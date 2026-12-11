import 'package:flutter/material.dart';
import '../widgets/custom_info.dart';
 
class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});
 
  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      child: ListView.separated(
        itemCount: 20,
        separatorBuilder: (_, __) => const Divider(height: 1),
        itemBuilder: (context, i) => CustomInformation(
          name: 'User ${i + 1}',
          post: 'Post ${i + 1}',
          description: 'Reacted to your post',
          date: 'December ${i + 1}',
          numOfLikes: (i + 1) * 10,
          // every 3rd notification has no avatar to show the person-icon fallback
          avatarPath: i % 3 == 2 ? null : 'assets/images/avatar${i % 9 + 1}.jpg',
          imagePath: i.isEven ? 'assets/images/coffee.jpg' : null,
        ),
      ),
    );
  }
}