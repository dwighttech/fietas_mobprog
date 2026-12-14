import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../constants.dart';
import 'custom_font.dart';

class CustomInformation extends StatelessWidget {
  const CustomInformation({
    super.key,
    required this.name,
    required this.post,
    required this.description,
    this.profileImageUrl,
    this.icon,
  });

  final String name;
  final String post;
  final String description;
  final String? profileImageUrl;
  final Widget? icon;

  bool _isNetworkPath(String path) {
    return path.startsWith('http://') || path.startsWith('https://');
  }

  @override
  Widget build(BuildContext context) {
    final hasValidImage =
        profileImageUrl != null && profileImageUrl!.trim().isNotEmpty;

    ImageProvider? avatarProvider;
    if (hasValidImage) {
      avatarProvider = _isNetworkPath(profileImageUrl!)
          ? NetworkImage(profileImageUrl!)
          : AssetImage(profileImageUrl!) as ImageProvider;
    }

    return Container(
      padding: EdgeInsets.all(ScreenUtil().setSp(15)),
      child: Row(
        children: [
          if (icon != null)
            CircleAvatar(
              radius: ScreenUtil().setSp(25),
              backgroundColor: FB_LIGHT_PRIMARY.withValues(alpha: 0.35),
              child: icon,
            )
          else
            CircleAvatar(
              radius: ScreenUtil().setSp(25),
              backgroundColor: FB_LIGHT_PRIMARY,
              backgroundImage: avatarProvider,
              child: !hasValidImage
                  ? Icon(
                      Icons.person,
                      size: ScreenUtil().setSp(30),
                      color: FB_DARK_PRIMARY,
                    )
                  : null,
            ),
          SizedBox(width: ScreenUtil().setWidth(10)),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomFont(
                  text: name,
                  fontSize: ScreenUtil().setSp(16),
                  color: Colors.black,
                  fontWeight: FontWeight.w800,
                ),
                CustomFont(
                  text: post,
                  fontSize: ScreenUtil().setSp(13),
                  color: Colors.black87,
                ),
                CustomFont(
                  text: description,
                  fontSize: ScreenUtil().setSp(12),
                  color: Colors.grey[700]!,
                  fontStyle: FontStyle.italic,
                ),
              ],
            ),
          ),
          const Icon(Icons.more_horiz),
        ],
      ),
    );
  }
}