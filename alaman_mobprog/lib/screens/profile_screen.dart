import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../widgets/custom_button.dart';
import '../widgets/custom_info.dart';
import '../widgets/post_card.dart';
import '../widgets/custom_text.dart';

import '../constants.dart';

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
            SliverToBoxAdapter(child: _profileHeader()),
            SliverPersistentHeader(
              pinned: true,
              delegate: _ProfileTabBarDelegate(_profileTabBar()),
            ),
          ],
          body: TabBarView(children: [_posts(), _about(), _photos()]),
        ),
      ),
    );
  }

  Widget _profileHeader() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Stack(
          clipBehavior: Clip.none,
          children: [
            Container(
              height: 200,
              decoration: BoxDecoration(
                color: Colors.grey[300],
                image: const DecorationImage(
                  image: AssetImage(
                    'assets/images/Dodgie Mar Alaman Cover Photo.jpg',
                  ),
                  fit: BoxFit.cover,
                  alignment: Alignment.topCenter,
                ),
              ),
            ),
            Positioned(
              bottom: -50,
              left: ScreenUtil().setWidth(20),
              child: Stack(
                alignment: Alignment.center,
                children: [
                  const CircleAvatar(
                    radius: 50,
                    backgroundImage: AssetImage(
                      'assets/images/Dodgie Mar Alaman Profile.jpg',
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
          padding: EdgeInsets.symmetric(horizontal: ScreenUtil().setWidth(28)),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CustomText(
                text: 'Dodgie Mar Alaman',
                fontWeight: FontWeight.bold,
                fontSize: ScreenUtil().setSp(20),
                color: Colors.black,
              ),
              SizedBox(height: ScreenUtil().setHeight(5)),
              Row(
                children: [
                  CustomText(
                    text: '97k',
                    fontSize: ScreenUtil().setSp(15),
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                  ),
                  SizedBox(width: ScreenUtil().setWidth(10)),
                  CustomText(
                    text: 'Followers',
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
                    text: '79',
                    fontSize: ScreenUtil().setSp(15),
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                  ),
                  SizedBox(width: ScreenUtil().setWidth(10)),
                  CustomText(
                    text: 'Following',
                    fontSize: ScreenUtil().setSp(15),
                    color: Colors.grey,
                    fontWeight: FontWeight.w100,
                  ),
                ],
              ),
              SizedBox(height: ScreenUtil().setHeight(10)),
              Row(
                children: [
                  CustomButton(buttonName: 'Follow', onPressed: () {}),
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
    );
  }

  TabBar _profileTabBar() {
    return TabBar(
      indicatorColor: FB_DARK_PRIMARY,
      tabs: [
        Tab(
          child: CustomText(
            text: 'Posts',
            fontSize: ScreenUtil().setSp(15),
            color: Colors.black,
          ),
        ),
        Tab(
          child: CustomText(
            text: 'About',
            fontSize: ScreenUtil().setSp(15),
            color: Colors.black,
          ),
        ),
        Tab(
          child: CustomText(
            text: 'Photos',
            fontSize: ScreenUtil().setSp(15),
            color: Colors.black,
          ),
        ),
      ],
    );
  }
}

class _ProfileTabBarDelegate extends SliverPersistentHeaderDelegate {
  const _ProfileTabBarDelegate(this.tabBar);

  final TabBar tabBar;

  @override
  double get minExtent => tabBar.preferredSize.height;

  @override
  double get maxExtent => tabBar.preferredSize.height;

  @override
  Widget build(
    BuildContext context,
    double shrinkOffset,
    bool overlapsContent,
  ) {
    return Material(color: Colors.white, child: tabBar);
  }

  @override
  bool shouldRebuild(covariant _ProfileTabBarDelegate oldDelegate) => false;
}

Widget _posts() {
  return ListView(
    key: const PageStorageKey('profile-posts'),
    children: [
      NewsFeedCard(
        userName: 'Dodgie Mar Alaman',
        postContent: 'Kamusta',
        numOfLikes: 100,
        date: 'October 11',
        profileImageAsset: 'assets/images/Dodgie Mar Alaman Profile.jpg',
      ),
      NewsFeedCard(
        userName: 'Dodgie Mar Alaman',
        postContent: 'Exploring Flutter network images and custom widgets!',
        numOfLikes: 100,
        date: 'October 11',
        hasImage: true,
        postImageAsset: 'assets/images/Dodgie Mar Alaman 1st Post.jpg',
        profileImageAsset: 'assets/images/Dodgie Mar Alaman Profile.jpg',
      ),
      NewsFeedCard(
        userName: 'Dodgie Mar Alaman',
        postContent: 'Testing local asset image in a profile post.',
        numOfLikes: 100,
        date: 'October 11',
        hasImage: true,
        postImageAsset: 'assets/images/Dodgie Mar Alaman 2nd Post.jpg',
        profileImageAsset: 'assets/images/Dodgie Mar Alaman Profile.jpg',
      ),
    ],
  );
}

Widget _about() {
  return ListView(
    key: const PageStorageKey('profile-about'),
    children: [
      ProfileInformation(
        name: 'About me',
        post:
            'My hobbies include full-stack development for mobile and web, '
            'basketball, football, running, motor riding, adventure, fishing, '
            'gardening, meditating, and Mobile Legends: Bang Bang. I pet a cat with my '
            'left hand, drink matcha with my right hand, and read books in '
            'front of me. I also make very delicious mango graham with love.',
        description: '',
        icon: Icon(Icons.person_outline, size: ScreenUtil().setSp(35)),
      ),
      ProfileInformation(
        name: 'Education',
        post: 'Currently a 3rd Year BSIT MWA student',
        description: 'National University - Manila',
        icon: Icon(Icons.school_outlined, size: ScreenUtil().setSp(35)),
      ),
      ProfileInformation(
        name: 'Lives in',
        post: 'Sitio Malapapaya, Sampaloc, Tanay, Rizal',
        description: '',
        icon: Icon(Icons.location_on_outlined, size: ScreenUtil().setSp(35)),
      ),
      ProfileInformation(
        name: 'Relationship status',
        post: 'Single',
        description: '',
        icon: Icon(Icons.favorite_border, size: ScreenUtil().setSp(35)),
      ),
    ],
  );
}

Widget _photos() {
  const photoAssets = <String>[
    'assets/images/Dodgie Mar Alaman Profile.jpg',
    'assets/images/Dodgie Mar Alaman Cover Photo.jpg',
    'assets/images/Dodgie Mar Alaman 1st Post.jpg',
    'assets/images/Dodgie Mar Alaman 2nd Post.jpg',
  ];

  return GridView.builder(
    key: const PageStorageKey('profile-photos'),
    padding: const EdgeInsets.all(20),
    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
      crossAxisCount: 2,
      crossAxisSpacing: 10,
      mainAxisSpacing: 10,
      childAspectRatio: 1,
    ),
    itemCount: photoAssets.length,
    itemBuilder: (context, index) {
      return ClipRRect(
        borderRadius: BorderRadius.circular(8),
        child: Image.asset(
          photoAssets[index],
          fit: BoxFit.cover,
          errorBuilder: (context, error, stackTrace) => const ColoredBox(
            color: FB_PLACEHOLDER,
            child: Center(
              child: Icon(
                Icons.image_not_supported_outlined,
                color: FB_SECONDARY,
              ),
            ),
          ),
        ),
      );
    },
  );
}
