import 'package:flutter/material.dart';
import '../widgets/post_card.dart';
 
class Post {
  const Post({
    required this.userName,
    required this.content,
    required this.date,
    this.likes = 0,
    this.imagePath,
    this.avatarPath,
  });
 
  final String userName;
  final String content;
  final String date;
  final int likes;
  final String? imagePath;
  final String? avatarPath;
}
 
class NewsFeedScreen extends StatelessWidget {
  const NewsFeedScreen({super.key});
 
  static const List<Post> _posts = [
    Post(userName: 'Ma. Katie Fu. Kiko', content: 'Kamusta!', date: 'October 11', likes: 100, avatarPath: 'assets/images/avatar9.jpg'),
    Post(userName: 'Wakem', content: 'GTA6!!', date: 'December 2', likes: 665, imagePath: 'assets/images/gta6.jpg', avatarPath: 'assets/images/avatar2.jpg'),
    Post(userName: 'Neyomi', content: 'Certified Project Manager', date: 'November 3', likes: 24, avatarPath: 'assets/images/avatar.jpg'),
    Post(userName: 'Alek', content: 'Report nyo acc ko', date: 'November 5', likes: 310, imagePath: 'assets/images/report.jpg', avatarPath: 'assets/images/avatar1.jpg'),
    Post(userName: 'Daddy', content: 'Hi Crush', date: 'November 8', likes: 12, avatarPath: 'assets/images/avatar3.jpg'),
    Post(userName: 'KennyYahhhh', content: 'Oppaaaa', date: 'November 10', likes: 87, imagePath: 'assets/images/oppa.jpg', avatarPath: 'assets/images/avatar4.jpg'),
    Post(userName: 'Bago Ong', content: 'Life Update: Nagwawalis', date: 'November 12', likes: 150, avatarPath: 'assets/images/avatar5.jpg'),
    Post(userName: 'Kang K. Ong', content: 'Coffee and code.', date: 'November 15', likes: 45, imagePath: 'assets/images/coffee.jpg', avatarPath: 'assets/images/avatar6.jpg'),
    Post(userName: 'GehleeYahhhh', content: 'Jeooooo', date: 'November 20', likes: 9, avatarPath: 'assets/images/avatar7.jpg'),
    Post(userName: 'Manager Kim', content: '#TeamLeader', date: 'November 25', likes: 33, avatarPath: 'assets/images/avatar8.jpg'),
  ];
 
  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: _posts.length,
      itemBuilder: (context, index) {
        final p = _posts[index];
        return NewsFeedCard(
          userName: p.userName,
          postContent: p.content,
          date: p.date,
          numOfLikes: p.likes,
          imagePath: p.imagePath,
          avatarPath: p.avatarPath,
        );
      },
    );
  }
}