import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

import '../constants.dart';
import '../screens/detail_screen.dart';
import 'custom_text.dart';

class CustomInfo extends StatelessWidget {
  const CustomInfo({
    super.key,
    this.name = '',
    this.post = '',
    this.description = '',
    this.avatarImage,
    this.icon = const Icon(Icons.person),
    this.date = '',
    this.numOfLikes = 0,
    this.atprofiles = false,
    this.imageUrl = '',
    this.text,
    this.timestamp,
  });

  final String? avatarImage;
  final String name;
  final String post;
  final String description;
  final Icon icon;
  final String date;
  final int numOfLikes;
  final bool atprofiles;
  final String imageUrl;
  final String? text;
  final String? timestamp;

  ImageProvider? _getAvatarProvider() {
    if (avatarImage == null || avatarImage!.isEmpty) return null;
    if (avatarImage!.startsWith('http://') ||
        avatarImage!.startsWith('https://')) {
      return NetworkImage(avatarImage!);
    }
    return AssetImage(avatarImage!);
  }

  @override
  Widget build(BuildContext context) {
    final avatarProvider = _getAvatarProvider();
    final displayName = name.isNotEmpty ? name : (text ?? '');
    final displayPost = post;
    final displayDesc = description;
    final displayDate = date.isNotEmpty ? date : (timestamp ?? '');

    return Container(
      padding: EdgeInsets.symmetric(
        vertical: ScreenUtil().setHeight(10),
        horizontal: ScreenUtil().setWidth(10),
      ),
      child: InkWell(
        onTap: () {
          if (atprofiles) {
            debugPrint('Navigating to profile of $displayName');
          } else {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => DetailScreen(
                  userName: displayName,
                  postContent: displayPost.isNotEmpty
                      ? displayPost
                      : displayName,
                  date: displayDate.isNotEmpty ? displayDate : 'Just now',
                  numOfLikes: numOfLikes,
                  imageUrl: imageUrl,
                  profileImageUrl: avatarImage ?? '',
                ),
              ),
            );
          }
        },
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CircleAvatar(
              radius: ScreenUtil().setWidth(22),
              backgroundColor: fbLightPrimary,
              backgroundImage: avatarProvider,
              child: avatarProvider == null
                  ? Icon(
                      Icons.person,
                      color: fbDarkPrimary,
                      size: ScreenUtil().setSp(22),
                    )
                  : null,
            ),
            SizedBox(width: ScreenUtil().setWidth(10)),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CustomText(
                    text: displayName,
                    fontSize: ScreenUtil().setSp(15),
                    color: fbDarkPrimary,
                    fontWeight: FontWeight.bold,
                  ),
                  if (displayPost.isNotEmpty) ...[
                    SizedBox(height: ScreenUtil().setHeight(2)),
                    Row(
                      children: [
                        Icon(
                          Icons.person,
                          size: ScreenUtil().setSp(14),
                          color: Colors.grey[700],
                        ),
                        SizedBox(width: ScreenUtil().setWidth(4)),
                        Expanded(
                          child: CustomText(
                            text: 'Posted: $displayPost',
                            fontSize: ScreenUtil().setSp(13),
                            color: fbDarkPrimary,
                          ),
                        ),
                      ],
                    ),
                  ],
                  if (displayDesc.isNotEmpty) ...[
                    SizedBox(height: ScreenUtil().setHeight(2)),
                    CustomText(
                      text: displayDesc,
                      fontSize: ScreenUtil().setSp(12),
                      color: Colors.grey[800]!,
                      fontStyle: FontStyle.italic,
                    ),
                  ],
                  if (displayDate.isNotEmpty) ...[
                    SizedBox(height: ScreenUtil().setHeight(2)),
                    CustomText(
                      text: displayDate,
                      fontSize: ScreenUtil().setSp(11),
                      color: Colors.grey[600]!,
                    ),
                  ],
                ],
              ),
            ),
            Icon(
              Icons.more_horiz,
              color: fbDarkPrimary,
              size: ScreenUtil().setSp(20),
            ),
          ],
        ),
      ),
    );
  }
}
