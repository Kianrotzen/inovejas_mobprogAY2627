import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../constants.dart';
import '../screens/detail_screen.dart';
import 'custom_text.dart';

class PostCard extends StatelessWidget {
  final String userName;
  final String postContent;
  final String date;
  final int numOfLikes;
  final bool hasImage;
  final String? avatarImage;
  final String? postImage;
  final String? profileImageUrl;
  final String? imageUrl;

  const PostCard({
    super.key,
    required this.userName,
    required this.postContent,
    this.numOfLikes = 0,
    this.hasImage = false,
    this.avatarImage,
    this.postImage,
    required this.date,
    this.profileImageUrl,
    this.imageUrl,
  });

  String? get _effectiveAvatar => profileImageUrl ?? avatarImage;
  String? get _effectivePostImage => imageUrl ?? postImage;

  bool get _hasEffectiveImage =>
      hasImage || (_effectivePostImage?.trim().isNotEmpty ?? false);

  Widget _buildPostImage(String source) {
    if (source.startsWith('http://') || source.startsWith('https://')) {
      return Image.network(
        source,
        fit: BoxFit.cover,
        width: double.infinity,
        height: double.infinity,
        errorBuilder: (context, error, stackTrace) => const Placeholder(),
      );
    }
    return Image.asset(
      source,
      fit: BoxFit.cover,
      width: double.infinity,
      height: double.infinity,
      errorBuilder: (context, error, stackTrace) => const Placeholder(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final avatar = _effectiveAvatar;
    final postImage = _effectivePostImage;
    final isNetworkAvatar =
        avatar != null &&
        (avatar.startsWith('http://') || avatar.startsWith('https://'));

    return Card(
      margin: EdgeInsets.all(ScreenUtil().setSp(10)),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => DetailScreen(
                userName: userName,
                postContent: postContent,
                date: date,
                numOfLikes: numOfLikes,
                imageUrl: postImage ?? '',
                profileImageUrl: avatar ?? '',
              ),
            ),
          );
        },
        child: Padding(
          padding: EdgeInsets.all(ScreenUtil().setSp(10)),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      CircleAvatar(
                        radius: ScreenUtil().setSp(18),
                        backgroundImage: avatar != null
                            ? (isNetworkAvatar
                                  ? NetworkImage(avatar)
                                  : AssetImage(avatar) as ImageProvider)
                            : null,
                        child: avatar == null ? const Icon(Icons.person) : null,
                      ),
                      SizedBox(width: ScreenUtil().setWidth(10)),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          CustomText(
                            text: userName,
                            fontSize: ScreenUtil().setSp(15),
                            color: Colors.black,
                            fontWeight: FontWeight.bold,
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              CustomText(
                                text: date,
                                fontSize: ScreenUtil().setSp(12),
                                color: Colors.grey,
                              ),
                              SizedBox(width: ScreenUtil().setWidth(3)),
                              Icon(
                                Icons.public,
                                color: Colors.grey,
                                size: ScreenUtil().setSp(15),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ],
                  ),
                  const Spacer(),
                  const Icon(Icons.more_horiz),
                ],
              ),
              SizedBox(height: ScreenUtil().setHeight(5)),
              CustomText(
                text: postContent,
                fontSize: ScreenUtil().setSp(12),
                color: Colors.black,
              ),
              SizedBox(height: ScreenUtil().setHeight(5)),
              _hasEffectiveImage
                  ? ClipRRect(
                      borderRadius: BorderRadius.circular(ScreenUtil().setSp(8)),
                      child: AspectRatio(
                        aspectRatio: 16 / 9,
                        child: postImage != null
                            ? _buildPostImage(postImage)
                            : const Placeholder(),
                      ),
                    )
                  : SizedBox(height: ScreenUtil().setHeight(1)),
              SizedBox(height: ScreenUtil().setHeight(8)),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Icon(
                        Icons.thumb_up,
                        color: APP_DARK_PRIMARY,
                        size: ScreenUtil().setSp(18),
                      ),
                      SizedBox(width: ScreenUtil().setWidth(4)),
                      CustomText(
                        text: numOfLikes.toString(),
                        fontSize: ScreenUtil().setSp(12),
                        color: APP_DARK_PRIMARY,
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      Icon(
                        Icons.mode_comment_outlined,
                        color: APP_DARK_PRIMARY,
                        size: ScreenUtil().setSp(18),
                      ),
                      SizedBox(width: ScreenUtil().setWidth(4)),
                      CustomText(
                        text: 'Comment',
                        fontSize: ScreenUtil().setSp(12),
                        color: APP_DARK_PRIMARY,
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      Icon(
                        Icons.redo,
                        color: APP_DARK_PRIMARY,
                        size: ScreenUtil().setSp(18),
                      ),
                      SizedBox(width: ScreenUtil().setWidth(4)),
                      CustomText(
                        text: 'Share',
                        fontSize: ScreenUtil().setSp(12),
                        color: APP_DARK_PRIMARY,
                      ),
                    ],
                  ),
                ],
              ),
              Row(
                children: [
                  CircleAvatar(
                    radius: ScreenUtil().setSp(12),
                    backgroundImage: const AssetImage(
                      'assets/images/BlindSided.jpg',
                    ),
                  ),
                  SizedBox(width: ScreenUtil().setWidth(10)),
                  Expanded(
                    child: Container(
                      padding: EdgeInsets.fromLTRB(
                        ScreenUtil().setSp(10),
                        0,
                        0,
                        0,
                      ),
                      alignment: Alignment.centerLeft,
                      height: ScreenUtil().setHeight(25),
                      decoration: BoxDecoration(
                        color: Colors.grey[200],
                        borderRadius: BorderRadius.all(
                          Radius.circular(ScreenUtil().setSp(10)),
                        ),
                      ),
                      child: CustomText(
                        text: 'Write a comment...',
                        fontSize: ScreenUtil().setSp(11),
                        color: Colors.grey,
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: ScreenUtil().setHeight(10)),
              CustomText(
                text: 'View comments',
                fontSize: ScreenUtil().setSp(12),
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
