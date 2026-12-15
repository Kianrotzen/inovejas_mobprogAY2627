import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../screens/detail_screen.dart';
import 'custom_text.dart';

class CustomInformation extends StatelessWidget {
  const CustomInformation({
    super.key,
    required this.name,
    required this.post,
    required this.description,
    this.icon = const Icon(Icons.person),
    this.profileImageUrl = '',
    this.atProfile = false,
    this.date = '',
    this.imageUrl = '',
    this.numOfLikes = 0,
  });

  final String name;
  final String post;
  final String description;
  final Widget icon;
  final String profileImageUrl;
  final String date;
  final int numOfLikes;
  final String imageUrl;
  final bool atProfile;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        if (atProfile) return;
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => DetailScreen(
              userName: name,
              postContent: description,
              date: date,
              numOfLikes: numOfLikes,
              imageUrl: imageUrl,
              profileImageUrl: profileImageUrl,
            ),
          ),
        );
      },
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: ScreenUtil().setWidth(20),
          vertical: ScreenUtil().setHeight(8),
        ),
        child: Row(
          children: [
            ProfileAvatar(
              image: profileImageUrl,
              radius: ScreenUtil().setSp(22),
              fallback: icon,
            ),
            SizedBox(width: ScreenUtil().setWidth(12)),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CustomText(
                    text: name,
                    fontSize: ScreenUtil().setSp(15),
                    color: Colors.grey,
                    fontWeight: FontWeight.bold,
                  ),
                  CustomText(
                    text: post,
                    fontSize: ScreenUtil().setSp(16),
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                  ),
                  CustomText(
                    text: description,
                    fontSize: ScreenUtil().setSp(13),
                    color: Colors.grey,
                  ),
                  if (date.isNotEmpty)
                    CustomText(
                      text: date,
                      fontSize: ScreenUtil().setSp(12),
                      color: Colors.grey,
                    ),
                ],
              ),
            ),
            const Icon(Icons.more_horiz),
          ],
        ),
      ),
    );
  }
}

class ProfileAvatar extends StatelessWidget {
  const ProfileAvatar({
    super.key,
    required this.image,
    required this.radius,
    this.fallback = const Icon(Icons.person),
  });

  final String image;
  final double radius;
  final Widget fallback;

  @override
  Widget build(BuildContext context) {
    if (image.isEmpty) return fallback;

    final ImageProvider provider = image.startsWith('http')
        ? NetworkImage(image)
        : AssetImage(image) as ImageProvider;

    return ClipOval(
      child: Image(
        image: provider,
        width: radius * 2,
        height: radius * 2,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) => fallback,
      ),
    );
  }
}