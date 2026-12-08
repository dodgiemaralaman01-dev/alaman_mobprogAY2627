import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../constants.dart';

class Notification extends StatelessWidget {
  final String name;
  final String post;
  final String description;
  final String? profileImageAsset;

  const Notification({
    super.key,
    required this.name,
    required this.post,
    required this.description,
    this.profileImageAsset,
  });

  @override
  Widget build(BuildContext context) {
    final imageSource = profileImageAsset?.trim() ?? '';
    final hasImage = imageSource.isNotEmpty;
    final isNetworkImage =
        hasImage &&
        (imageSource.toLowerCase().startsWith('http://') ||
            imageSource.toLowerCase().startsWith('https://'));

    return Padding(
      padding: EdgeInsets.all(ScreenUtil().setSp(15)),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CircleAvatar(
            radius: ScreenUtil().setWidth(22),
            backgroundColor: FB_PLACEHOLDER,
            child: !hasImage
                ? Icon(
                    Icons.person,
                    size: ScreenUtil().setSp(30),
                    color: FB_PRIMARY,
                  )
                : ClipOval(
                    child: isNetworkImage
                        ? Image.network(
                            imageSource,
                            width: ScreenUtil().setWidth(44),
                            height: ScreenUtil().setWidth(44),
                            fit: BoxFit.cover,
                            errorBuilder: (_, _, _) => Icon(
                              Icons.person,
                              size: ScreenUtil().setSp(30),
                              color: FB_PRIMARY,
                            ),
                          )
                        : Image.asset(
                            imageSource,
                            width: ScreenUtil().setWidth(44),
                            height: ScreenUtil().setWidth(44),
                            fit: BoxFit.cover,
                            errorBuilder: (_, _, _) => Icon(
                              Icons.person,
                              size: ScreenUtil().setSp(30),
                              color: FB_PRIMARY,
                            ),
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
                    fontSize: ScreenUtil().setSp(13),
                    fontWeight: FontWeight.bold,
                    color: FB_DARK_PRIMARY,
                  ),
                ),

                Text(
                  'Posted: $post',
                  style: TextStyle(
                    fontSize: ScreenUtil().setSp(11),
                    color: FB_DARK_PRIMARY,
                  ),
                ),

                Text(
                  description,
                  style: TextStyle(
                    fontSize: ScreenUtil().setSp(11),
                    fontStyle: FontStyle.italic,
                    color: FB_MUTED,
                  ),
                ),
              ],
            ),
          ),

          Icon(Icons.more_horiz, size: ScreenUtil().setSp(20)),
        ],
      ),
    );
  }
}

class CustomInformation extends StatelessWidget {
  final String name;
  final String post;
  final String description;
  final String? imageUrl;
  final Widget? icon;

  const CustomInformation({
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
