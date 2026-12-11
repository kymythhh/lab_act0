import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../widgets/action_button.dart';
import '../widgets/custom_text.dart';
 
class DetailScreen extends StatefulWidget {
  const DetailScreen({
    super.key,
    required this.userName,
    required this.postContent,
    required this.date,
    this.numOfLikes = 0,
    this.imagePath,
    this.avatarPath,
  });
 
  final String userName;
  final String postContent;
  final String date;
  final int numOfLikes;
  final String? imagePath;
  final String? avatarPath;
 
  @override
  State<DetailScreen> createState() => _DetailScreenState();
}
 
class _DetailScreenState extends State<DetailScreen> {
  late int _likes = widget.numOfLikes;
 
  @override
  Widget build(BuildContext context) {
    final sidePadding =
        EdgeInsets.symmetric(horizontal: ScreenUtil().setWidth(20));
 
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: CustomText(
          text: widget.userName,
          fontSize: ScreenUtil().setSp(20),
          color: Colors.black,
        ),
      ),
      body: Container(
        color: Colors.white,
        width: double.infinity,
        child: SingleChildScrollView(
          child: Column(
            children: [
              if (widget.imagePath != null)
                SafeImage(
                  widget.imagePath,
                  height: ScreenUtil().setHeight(250),
                ),
              SizedBox(height: ScreenUtil().setHeight(20)),
              Padding(
                padding: sidePadding,
                child: Row(
                  children: [
                    AssetAvatar(
                      path: widget.avatarPath,
                      radius: ScreenUtil().setSp(25),
                    ),
                    SizedBox(width: ScreenUtil().setWidth(10)),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CustomText(
                          text: widget.userName,
                          fontSize: ScreenUtil().setSp(20),
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                        ),
                        Row(
                          children: [
                            CustomText(
                              text: widget.date,
                              fontSize: ScreenUtil().setSp(15),
                              color: Colors.grey,
                            ),
                            SizedBox(width: ScreenUtil().setWidth(3)),
                            Icon(
                              Icons.public,
                              color: Colors.grey,
                              size: ScreenUtil().setSp(18),
                            ),
                          ],
                        ),
                      ],
                    ),
                    const Spacer(),
                    const Icon(Icons.more_horiz),
                  ],
                ),
              ),
              SizedBox(height: ScreenUtil().setHeight(15)),
              Container(
                padding: sidePadding,
                alignment: Alignment.centerLeft,
                child: CustomText(
                  text: widget.postContent,
                  fontSize: ScreenUtil().setSp(18),
                  color: Colors.black,
                ),
              ),
              SizedBox(height: ScreenUtil().setHeight(30)),
              const Divider(),
              Padding(
                padding: sidePadding,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    ActionButton(
                      icon: Icons.thumb_up,
                      label: _likes == 0 ? 'Like' : '$_likes',
                      onPressed: () => setState(() => _likes++),
                    ),
                    ActionButton(
                      icon: Icons.comment,
                      label: 'Comment',
                      onPressed: () {},
                    ),
                    ActionButton(
                      icon: Icons.redo,
                      label: 'Share',
                      onPressed: () {},
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}