import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../constants.dart';
import '../screens/detail_screen.dart';
import 'custom_text.dart';
import 'custom_button.dart';

class NewsFeedCard extends StatelessWidget {
  final String userName;
  final String postContent;
  final String date;
  final int numOfLikes;
  final bool hasImage;
  final String? profileImageAsset;
  final String? postImageAsset;
  final VoidCallback? onTap;

  const NewsFeedCard({
    super.key,
    required this.userName,
    required this.postContent,
    this.numOfLikes = 0,
    this.hasImage = false,
    this.profileImageAsset,
    this.postImageAsset,
    required this.date,
    this.onTap,
  });

  Widget _buildAvatar({required double radius, String? imagePath}) {
    final imageSource = (imagePath ?? profileImageAsset)?.trim();
    if (imageSource == null || imageSource.isEmpty) {
      return CircleAvatar(
        radius: radius,
        backgroundColor: FB_PLACEHOLDER,
        child: const Icon(Icons.person, color: FB_PRIMARY),
      );
    }

    final normalizedSource = imageSource.toLowerCase();
    final isNetworkImage =
        normalizedSource.startsWith('http://') ||
        normalizedSource.startsWith('https://');
    return CircleAvatar(
      radius: radius,
      backgroundColor: FB_PLACEHOLDER,
      child: ClipOval(
        child: isNetworkImage
            ? Image.network(
                imageSource,
                width: radius * 2,
                height: radius * 2,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) =>
                    const Icon(Icons.person, color: FB_PRIMARY),
              )
            : Image.asset(
                imageSource,
                width: radius * 2,
                height: radius * 2,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) =>
                    const Icon(Icons.person, color: FB_PRIMARY),
              ),
      ),
    );
  }

  Widget _buildPostImage() {
    final imageSource = postImageAsset?.trim();
    final placeholder = ColoredBox(
      color: FB_PLACEHOLDER,
      child: SizedBox(
        width: double.infinity,
        height: ScreenUtil().setHeight(220),
        child: const Center(
          child: Icon(
            Icons.image_not_supported_outlined,
            size: 48,
            color: FB_SECONDARY,
          ),
        ),
      ),
    );

    if (imageSource == null || imageSource.isEmpty) {
      return placeholder;
    }

    final normalizedSource = imageSource.toLowerCase();
    final isNetworkImage =
        normalizedSource.startsWith('http://') ||
        normalizedSource.startsWith('https://');

    return ClipRRect(
      borderRadius: BorderRadius.circular(ScreenUtil().setSp(4)),
      child: SizedBox(
        width: double.infinity,
        height: ScreenUtil().setHeight(220),
        child: isNetworkImage
            ? Image.network(
                imageSource,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) => placeholder,
              )
            : Image.asset(
                imageSource,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) => placeholder,
              ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    void openDetail() {
      if (onTap != null) {
        onTap!();
        return;
      }

      Navigator.of(context).push(
        MaterialPageRoute(
          builder: (_) => DetailScreen(
            userName: userName,
            postContent: postContent,
            numOfLikes: numOfLikes,
            date: date,
            imageUrl: postImageAsset ?? '',
            profileImageUrl: profileImageAsset ?? '',
          ),
        ),
      );
    }

    return Card(
      margin: EdgeInsets.all(ScreenUtil().setSp(10)),
      color: FB_SURFACE,
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: openDetail,
        child: Padding(
          padding: EdgeInsets.all(ScreenUtil().setSp(10)),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  _buildAvatar(radius: ScreenUtil().setWidth(20)),
                  SizedBox(width: ScreenUtil().setWidth(10)),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CustomText(
                        text: userName,
                        fontSize: ScreenUtil().setSp(15),
                        color: FB_DARK_PRIMARY,
                        fontWeight: FontWeight.bold,
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          CustomText(
                            text: date,
                            fontSize: ScreenUtil().setSp(12),
                            color: FB_MUTED,
                          ),
                          SizedBox(width: ScreenUtil().setWidth(3)),
                          Icon(
                            Icons.public,
                            color: FB_MUTED,
                            size: ScreenUtil().setSp(15),
                          ),
                        ],
                      ),
                    ],
                  ),
                  Spacer(),
                  Icon(Icons.more_horiz),
                ],
              ),

              SizedBox(height: ScreenUtil().setHeight(5)),

              // Post Content
              CustomText(
                text: postContent,
                fontSize: ScreenUtil().setSp(12),
                color: FB_DARK_PRIMARY,
              ),

              SizedBox(height: ScreenUtil().setHeight(5)),

              if (hasImage) ...[
                SizedBox(height: ScreenUtil().setHeight(8)),
                _buildPostImage(),
              ],

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  PostActionButton(
                    icon: Icons.thumb_up_outlined,
                    label: '$numOfLikes',
                    onPressed: () {},
                  ),
                  PostActionButton(
                    icon: Icons.mode_comment_outlined,
                    label: 'Comment',
                    onPressed: () {},
                  ),
                  PostActionButton(
                    icon: Icons.redo,
                    label: 'Share',
                    onPressed: () {},
                  ),
                ],
              ),

              Row(
                children: [
                  _buildAvatar(
                    radius: ScreenUtil().setWidth(16),
                    imagePath: 'assets/images/Dodgie Mar Alaman Profile.jpg',
                  ),
                  SizedBox(width: ScreenUtil().setWidth(10)),
                  Expanded(
                    child: Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: ScreenUtil().setSp(10),
                      ),
                      alignment: Alignment.centerLeft,
                      height: ScreenUtil().setHeight(32),
                      decoration: BoxDecoration(
                        color: FB_TEXT_COLOR_WHITE,
                        borderRadius: BorderRadius.all(
                          Radius.circular(ScreenUtil().setSp(16)),
                        ),
                      ),
                      child: CustomText(
                        text: 'Write a comment...',
                        fontSize: ScreenUtil().setSp(11),
                        color: FB_MUTED,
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
                color: FB_DARK_PRIMARY,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class PostCard extends StatelessWidget {
  final String userName;
  final String postContent;
  final int numOfLikes;
  final String date;
  final String? profileImageUrl;
  final String? imageUrl;
  final VoidCallback? onTap;

  const PostCard({
    super.key,
    required this.userName,
    required this.postContent,
    this.numOfLikes = 0,
    required this.date,
    this.profileImageUrl,
    this.imageUrl,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return NewsFeedCard(
      userName: userName,
      postContent: postContent,
      numOfLikes: numOfLikes,
      date: date,
      hasImage: imageUrl != null,
      profileImageAsset: profileImageUrl,
      postImageAsset: imageUrl,
      onTap: onTap,
    );
  }
}
