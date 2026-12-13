import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../constants.dart';
import '../screens/detail_screen.dart';
import 'custom_text.dart';

class CustomInformation extends StatelessWidget {
  final String name;
  final String post;
  final String description;
  final Icon icon;
  final String profileImageUrl;
  final String date;
  final int numOfLikes;
  final String imageUrl;
  final bool atProfile;

  const CustomInformation({
    super.key,
    required this.name,
    required this.post,
    required this.description,
    this.icon = const Icon(Icons.person),
    this.profileImageUrl = '',
    this.atProfile = false,
    required this.date,
    this.imageUrl = '',
    required this.numOfLikes,
  });

  @override
  Widget build(BuildContext context) {
    final imageSource = profileImageUrl.trim();
    final hasProfileImage = imageSource.isNotEmpty;
    final isNetworkImage =
        imageSource.startsWith('http://') || imageSource.startsWith('https://');

    Widget buildProfileImage() {
      final fallback = Center(child: Icon(Icons.person, color: FB_PRIMARY));
      if (!hasProfileImage) {
        return fallback;
      }

      return ClipOval(
        child: isNetworkImage
            ? Image.network(
                imageSource,
                width: ScreenUtil().setSp(30),
                height: ScreenUtil().setSp(30),
                fit: BoxFit.cover,
                errorBuilder: (_, _, _) => fallback,
              )
            : Image.asset(
                imageSource,
                width: ScreenUtil().setSp(30),
                height: ScreenUtil().setSp(30),
                fit: BoxFit.cover,
                errorBuilder: (_, _, _) => fallback,
              ),
      );
    }

    return Container(
      padding: EdgeInsets.all(ScreenUtil().setSp(15)),
      child: InkWell(
        onTap: atProfile
            ? null
            : () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => DetailScreen(
                      userName: name,
                      postContent: post,
                      date: date,
                      numOfLikes: numOfLikes,
                      imageUrl: imageUrl,
                      profileImageUrl: profileImageUrl,
                    ),
                  ),
                );
              },
        child: Row(
          children: [
            CircleAvatar(
              radius: ScreenUtil().setSp(15),
              backgroundColor: FB_PLACEHOLDER,
              child: hasProfileImage ? buildProfileImage() : icon,
            ),
            SizedBox(width: ScreenUtil().setWidth(10)),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CustomText(
                    text: name,
                    fontSize: ScreenUtil().setSp(20),
                    color: Colors.black,
                    fontWeight: FontWeight.w800,
                  ),
                  CustomText(
                    text: 'Posted: $post',
                    fontSize: ScreenUtil().setSp(13),
                    color: Colors.black,
                  ),
                  CustomText(
                    text: description,
                    fontSize: ScreenUtil().setSp(12),
                    color: Colors.black,
                    fontStyle: FontStyle.italic,
                  ),
                  SizedBox(height: ScreenUtil().setHeight(5)),
                  CustomText(
                    text: date,
                    fontSize: ScreenUtil().setSp(12),
                    color: Colors.grey.shade400,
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

class Notification extends StatelessWidget {
  const Notification({
    super.key,
    required this.name,
    required this.post,
    required this.description,
    this.profileImageAsset,
    required this.imageUrl,
    this.date = 'October 11, 2026',
    this.numOfLikes = 2000,
  });

  final String name;
  final String post;
  final String description;
  final String? profileImageAsset;
  final String imageUrl;
  final String date;
  final int numOfLikes;

  @override
  Widget build(BuildContext context) {
    return CustomInformation(
      name: name,
      post: post,
      description: description,
      profileImageUrl: profileImageAsset ?? '',
      imageUrl: imageUrl,
      date: date,
      numOfLikes: numOfLikes,
    );
  }
}

class ProfileInformation extends StatelessWidget {
  final String name;
  final String post;
  final String description;
  final String? imageUrl;
  final Widget? icon;

  const ProfileInformation({
    super.key,
    required this.name,
    required this.post,
    required this.description,
    this.imageUrl,
    this.icon,
  });

  @override
  Widget build(BuildContext context) {
    final imageSource = imageUrl?.trim() ?? '';
    final hasImage = imageSource.isNotEmpty;
    final isNetworkImage =
        hasImage &&
        (imageSource.toLowerCase().startsWith('http://') ||
            imageSource.toLowerCase().startsWith('https://'));

    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: ScreenUtil().setWidth(15),
        vertical: ScreenUtil().setHeight(8),
      ),
      child: Row(
        children: [
          if (icon != null)
            SizedBox(
              width: ScreenUtil().setWidth(50),
              height: ScreenUtil().setWidth(50),
              child: Center(child: icon),
            )
          else
            CircleAvatar(
              radius: ScreenUtil().setWidth(25),
              backgroundColor: FB_PLACEHOLDER,
              child: !hasImage
                  ? Icon(Icons.info_outline, color: FB_PRIMARY)
                  : ClipOval(
                      child: isNetworkImage
                          ? Image.network(
                              imageSource,
                              width: ScreenUtil().setWidth(50),
                              height: ScreenUtil().setWidth(50),
                              fit: BoxFit.cover,
                              errorBuilder: (_, _, _) =>
                                  Icon(Icons.info_outline, color: FB_PRIMARY),
                            )
                          : Image.asset(
                              imageSource,
                              width: ScreenUtil().setWidth(50),
                              height: ScreenUtil().setWidth(50),
                              fit: BoxFit.cover,
                              errorBuilder: (_, _, _) =>
                                  Icon(Icons.info_outline, color: FB_PRIMARY),
                            ),
                    ),
            ),
          SizedBox(width: ScreenUtil().setWidth(12)),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: TextStyle(
                    fontSize: ScreenUtil().setSp(14),
                    fontWeight: FontWeight.bold,
                    color: FB_DARK_PRIMARY,
                  ),
                ),
                if (post.trim().isNotEmpty)
                  Text(
                    post,
                    style: TextStyle(
                      fontSize: ScreenUtil().setSp(13),
                      color: FB_DARK_PRIMARY,
                    ),
                  ),
                if (description.trim().isNotEmpty)
                  Text(
                    description,
                    style: TextStyle(
                      fontSize: ScreenUtil().setSp(12),
                      fontStyle: FontStyle.italic,
                      color: FB_MUTED,
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
