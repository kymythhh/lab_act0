import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../widgets/custom_button.dart';
import '../widgets/custom_info.dart';
import '../widgets/custom_text.dart';
import '../widgets/post_card.dart';
 
class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});
 
  static const List<String> _photoUrls = [
    'https://picsum.photos/id/237/400/400',
    'https://picsum.photos/id/1025/400/400',
    'https://picsum.photos/id/1074/400/400',
    'https://flutter.github.io/assets-for-api-docs/assets/widgets/owl.jpg',
  ];
 
  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _header(),
            SizedBox(height: ScreenUtil().setHeight(55)),
            _info(),
            DefaultTabController(
              length: 3,
              child: Column(
                children: [
                  const TabBar(
                    labelColor: Colors.black,
                    tabs: [
                      Tab(text: 'Posts'),
                      Tab(text: 'About'),
                      Tab(text: 'Photos'),
                    ],
                  ),
                  SizedBox(
                    height: 600,
                    child: TabBarView(
                      children: [
                        SingleChildScrollView(child: _posts()),
                        SingleChildScrollView(child: _about()),
                        _photos(),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
 
  Widget _header() {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        const SafeImage('assets/images/coffee.jpg', height: 200),
        Positioned(
          bottom: -40,
          left: ScreenUtil().setWidth(15),
          child: Stack(
            children: [
              const AssetAvatar(path: 'assets/images/my_avatar.jpg', radius: 45),
              Positioned(
                bottom: 0,
                right: 0,
                child: CircleAvatar(
                  radius: 15,
                  backgroundColor: Colors.grey[200],
                  child: const Icon(Icons.camera_alt, size: 16, color: Colors.black),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
 
  Widget _stat(String value, String label) {
    return Row(
      children: [
        CustomText(
          text: value,
          fontSize: ScreenUtil().setSp(15),
          fontWeight: FontWeight.bold,
          color: Colors.black,
        ),
        SizedBox(width: ScreenUtil().setWidth(4)),
        CustomText(
          text: label,
          fontSize: ScreenUtil().setSp(15),
          color: Colors.grey,
        ),
      ],
    );
  }
 
  Widget _info() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: ScreenUtil().setWidth(15)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CustomText(
            text: 'Kyle E. Bautista',
            fontSize: ScreenUtil().setSp(20),
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
          SizedBox(height: ScreenUtil().setHeight(5)),
          Row(
            children: [
              _stat('67k', 'followers'),
              SizedBox(width: ScreenUtil().setWidth(6)),
              Icon(Icons.circle, size: ScreenUtil().setSp(5), color: Colors.grey),
              SizedBox(width: ScreenUtil().setWidth(6)),
              _stat('67', 'following'),
            ],
          ),
          SizedBox(height: ScreenUtil().setHeight(12)),
          Row(
            children: [
              CustomButton(buttonName: 'Follow', onPressed: () {}),
              SizedBox(width: ScreenUtil().setWidth(10)),
              CustomButton(
                buttonType: 'outlined',
                buttonName: 'Message',
                outlineColor: Colors.grey,
                onPressed: () {},
              ),
            ],
          ),
        ],
      ),
    );
  }
 
  Widget _posts() {
    return const Column(
      children: [
        NewsFeedCard(
          userName: 'Kyle E. Bautista',
          postContent: 'Kamusta',
          numOfLikes: 100,
          date: 'October 11',
          avatarPath: 'assets/images/my_avatar.jpg',
          imagePath: 'assets/images/gta6.jpg',
        ),
        NewsFeedCard(
          userName: 'Kyle E. Bautista',
          postContent: 'Coffee and code.',
          numOfLikes: 45,
          date: 'October 12',
          avatarPath: 'assets/images/my_avatar.jpg',
          imagePath: 'assets/images/coffee.jpg',
        ),
        // asset does not exist -> shows the image placeholder
        NewsFeedCard(
          userName: 'Kyle E. Bautista',
          postContent: 'Testing the image placeholder.',
          numOfLikes: 10,
          date: 'October 13',
          avatarPath: 'assets/images/my_avatar.jpg',
          imagePath: 'assets/images/owl.jpg',
        ),
      ],
    );
  }
 
  Widget _about() {
    return const Column(
      children: [
        CustomInformation(
          name: 'Works',
          post: 'Krusty Crab',
          description: 'Description',
          avatarPath: 'assets/images/report.jpg',
          atProfile: true,
        ),
        CustomInformation(
          name: 'Studied at',
          post: 'National University',
          description: 'BSIT MWA',
          avatarPath: 'assets/images/my_avatar.jpg',
          atProfile: true,
        ),
        CustomInformation(
          name: 'In a relationship',
          post: 'Manila',
          description: 'since 2001',
          icon: Icons.favorite,
          atProfile: true,
        ),
      ],
    );
  }
 
  Widget _photos() {
    return GridView.count(
      primary: false,
      padding: const EdgeInsets.all(20),
      crossAxisSpacing: 10,
      mainAxisSpacing: 10,
      crossAxisCount: 2,
      children: [for (final url in _photoUrls) SafeImage(url)],
    );
  }
}