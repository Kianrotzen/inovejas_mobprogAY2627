import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../widgets/custom_button.dart';
import '../widgets/custom_info.dart';
import '../widgets/post_card.dart';
import '../widgets/custom_text.dart';

import '../constants.dart';

const String kProfileName = 'Kian Inovejas';
const String kFollowers = '12,730';
const String kFollowing = '926';
const String kCoverImage = 'https://picsum.photos/id/1018/800/400';
const String kProfileImage =
    'https://flutter.github.io/assets-for-api-docs/assets/widgets/owl-2.jpg';

const List<String> kPhotos = [
  'https://picsum.photos/id/237/400/400',
  'https://picsum.photos/id/1025/400/400',
  'https://picsum.photos/id/1074/400/400',
  'https://flutter.github.io/assets-for-api-docs/assets/widgets/owl.jpg',
  'https://picsum.photos/id/1062/400/400',
  'assets/images/Zesty.jpg',
];

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Container(
        color: Colors.white,
        child: NestedScrollView(
          headerSliverBuilder: (context, innerBoxIsScrolled) => [
            SliverToBoxAdapter(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Stack(
                    clipBehavior: Clip.none,
                    children: [
                      SizedBox(
                        height: 200,
                        width: double.infinity,
                        child: ProfileImage(source: kCoverImage),
                      ),
                      Positioned(
                        bottom: -50,
                        left: ScreenUtil().setWidth(20),
                        child: Stack(
                          alignment: Alignment.center,
                          children: [
                            CircleAvatar(
                              radius: 50,
                              backgroundColor: Colors.grey[300],
                              child: ClipOval(
                                child: SizedBox(
                                  width: 100,
                                  height: 100,
                                  child: ProfileImage(
                                    source: kProfileImage,
                                    fallbackIcon: Icons.person,
                                  ),
                                ),
                              ),
                            ),
                            Positioned(
                              bottom: 0,
                              right: 0,
                              child: CircleAvatar(
                                radius: 15,
                                backgroundColor: Colors.grey[300],
                                child: const Icon(
                                  Icons.camera_alt,
                                  size: 16,
                                  color: Colors.black,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: ScreenUtil().setHeight(55)),
                  Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: ScreenUtil().setWidth(20),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CustomText(
                          text: kProfileName,
                          fontWeight: FontWeight.bold,
                          fontSize: ScreenUtil().setSp(20),
                          color: Colors.black,
                        ),
                        SizedBox(height: ScreenUtil().setHeight(5)),
                        Row(
                          children: [
                            CustomText(
                              text: kFollowers,
                              fontSize: ScreenUtil().setSp(15),
                              color: Colors.black,
                              fontWeight: FontWeight.bold,
                            ),
                            SizedBox(width: ScreenUtil().setWidth(10)),
                            CustomText(
                              text: 'followers',
                              fontSize: ScreenUtil().setSp(15),
                              color: Colors.grey,
                              fontWeight: FontWeight.w100,
                            ),
                            SizedBox(width: ScreenUtil().setWidth(5)),
                            Icon(
                              Icons.circle,
                              size: ScreenUtil().setSp(5),
                              color: Colors.grey,
                            ),
                            SizedBox(width: ScreenUtil().setWidth(5)),
                            CustomText(
                              text: kFollowing,
                              fontSize: ScreenUtil().setSp(15),
                              color: Colors.black,
                              fontWeight: FontWeight.bold,
                            ),
                            SizedBox(width: ScreenUtil().setWidth(10)),
                            CustomText(
                              text: 'following',
                              fontSize: ScreenUtil().setSp(15),
                              color: Colors.grey,
                              fontWeight: FontWeight.w100,
                            ),
                          ],
                        ),
                        SizedBox(height: ScreenUtil().setHeight(10)),
                        Row(
                          children: [
                            CustomButton(
                              buttonName: 'Follow',
                              onPressed: () {},
                            ),
                            SizedBox(width: ScreenUtil().setWidth(10)),
                            CustomButton(
                              buttonName: 'Message',
                              onPressed: () {},
                              buttonType: 'outlined',
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: ScreenUtil().setHeight(10)),
                ],
              ),
            ),
          ],
          body: Column(
            children: [
              TabBar(
                indicatorColor: APP_DARK_PRIMARY,
                tabs: const [
                  Tab(text: 'Posts'),
                  Tab(text: 'About'),
                  Tab(text: 'Photos'),
                ],
              ),
              Expanded(
                child: TabBarView(children: [_posts(), _about(), _photos()]),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _posts() {
    return ListView(
      padding: EdgeInsets.zero,
      children: [
        PostCard(
          userName: kProfileName,
          postContent: 'Malamig ang kalasada kumpadre',
          numOfLikes: 570,
          date: 'November 29',
          imageUrl:
              'https://scontent.fmnl17-3.fna.fbcdn.net/v/t39.30808-6/856934930_122125754450691932_3562401709010135449_n.jpg?stp=dst-jpg_tt6&cstp=mx1024x1280&ctp=s1024x1280&_nc_cat=104&_nc_map=urlgen_bucketless&ccb=1-7&_nc_sid=127cfc&_nc_eui2=AeGCCVnK7FjiZsMrdzSHtNAzb8UItSSW1c5vxQi1JJbVzk92mSebnjhjeXEklUDOQILmlZplL4CaI5YxFQW2qbpv&_nc_ohc=Rz2gKStvGKUQ7kNvwGbV5ca&_nc_oc=Adq0-ZT86Xv9zBffCfW0cfDfot8WbLyTtHKRX_VIQ0AAOLhubqaxsVfiArpWb5DY-Ts&_nc_zt=23&_nc_ht=scontent.fmnl17-3.fna&_nc_gid=UwT_s8usc6hlYLnKFZZLcg&_nc_ss=7b3a8&oh=00_AQUNU8_BHm3XuuIZX8NjtJXCag15eJ601vD-3dCh7DLytw&oe=6B1D85F6',
          profileImageUrl: kProfileImage,
        ),
        PostCard(
          userName: kProfileName,
          postContent: 'Pabango na lang sa pasko',
          numOfLikes: 231,
          date: 'December 4',
          imageUrl:
              'https://ads-perfumes.com/cdn/shop/articles/Niche-perfumes.jpg?v=1772534496&width=1920',
          profileImageUrl: kProfileImage,
        ),
        PostCard(
          userName: kProfileName,
          postContent: 'Keeping it Zestieeee.',
          numOfLikes: 96,
          date: 'November 20',
          imageUrl: 'assets/images/Zesty.jpg',
          profileImageUrl: kProfileImage,
        ),
      ],
    );
  }

  Widget _about() {
    return ListView(
      padding: EdgeInsets.zero,
      children: [
        CustomInformation(
          name: 'Studies',
          post: 'BS Information Technology',
          description: 'Mobile Programming',
          icon: Icon(Icons.school, size: ScreenUtil().setSp(35)),
        ),
        CustomInformation(
          name: 'Interests',
          post: 'Perfumes, Bikes, Mafia boss fashion',
          description: 'Expensive things in life',
          icon: Icon(Icons.phone_android, size: ScreenUtil().setSp(35)),
        ),
        CustomInformation(
          name: 'Currently learning',
          post: 'Layout widgets',
          description: 'Lab Activity 3A',
          icon: Icon(Icons.menu_book, size: ScreenUtil().setSp(35)),
        ),
      ],
    );
  }

  Widget _photos() {
    return GridView.builder(
      primary: false,
      padding: const EdgeInsets.all(20),
      itemCount: kPhotos.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 10,
        mainAxisSpacing: 10,
      ),
      itemBuilder: (context, index) {
        return ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: ProfileImage(source: kPhotos[index]),
        );
      },
    );
  }
}

class ProfileImage extends StatelessWidget {
  final String? source;
  final BoxFit fit;
  final IconData fallbackIcon;

  const ProfileImage({
    super.key,
    required this.source,
    this.fit = BoxFit.cover,
    this.fallbackIcon = Icons.image,
  });

  Widget _fallback() {
    return Container(
      color: Colors.grey[300],
      alignment: Alignment.center,
      child: Icon(fallbackIcon, color: Colors.grey[600], size: 32),
    );
  }

  @override
  Widget build(BuildContext context) {
    final String src = (source ?? '').trim();
    if (src.isEmpty) return _fallback();

    final bool isNetwork =
        src.startsWith('http://') || src.startsWith('https://');

    if (isNetwork) {
      return Image.network(
        src,
        fit: fit,
        width: double.infinity,
        height: double.infinity,
        loadingBuilder: (context, child, progress) =>
            progress == null ? child : _fallback(),
        errorBuilder: (context, error, stackTrace) => _fallback(),
      );
    }
    return Image.asset(
      src,
      fit: fit,
      width: double.infinity,
      height: double.infinity,
      errorBuilder: (context, error, stackTrace) => _fallback(),
    );
  }
}
