import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

import '../constants.dart';
import '../screens/detail_screen.dart';
import 'custom_text.dart';

class PostCard extends StatelessWidget {
  const PostCard({
    super.key,
    required this.userName,
    required this.postContent,
    required this.date,
    required this.numOfLikes,
    this.avatarImage,
    this.hasImage = false,
    this.imagePath,
    this.profileImagePath,
  });

  final String userName;
  final String postContent;
  final String date;
  final int numOfLikes;
  final String? avatarImage;
  final bool hasImage;
  final String? imagePath;
  final String? profileImagePath;

  ImageProvider? _getAvatarProvider() {
    final img = avatarImage ?? profileImagePath;
    if (img == null || img.isEmpty) return null;
    if (img.startsWith('http://') || img.startsWith('https://')) {
      return NetworkImage(img);
    }
    return AssetImage(img);
  }

  @override
  Widget build(BuildContext context) {
    final avatarProvider = _getAvatarProvider();
    final effectiveProfileImg = avatarImage ?? profileImagePath ?? '';

    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 4),
      elevation: 1,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      child: InkWell(
        borderRadius: BorderRadius.circular(10),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => DetailScreen(
                userName: userName,
                postContent: postContent,
                date: date,
                numOfLikes: numOfLikes,
                imageUrl: (hasImage && imagePath != null) ? imagePath! : '',
                profileImageUrl: effectiveProfileImg,
              ),
            ),
          );
        },
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  CircleAvatar(
                    backgroundColor: fbLightPrimary,
                    backgroundImage: avatarProvider,
                    child: avatarProvider == null
                        ? const Icon(Icons.person, color: fbDarkPrimary)
                        : null,
                  ),
                  const SizedBox(width: 10),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CustomText(
                        text: userName,
                        fontSize: ScreenUtil().setSp(14),
                        color: Colors.black87,
                        fontFamily: 'FredokaBold',
                        fontWeight: FontWeight.bold,
                      ),
                      CustomText(
                        text: date,
                        fontSize: ScreenUtil().setSp(11),
                        color: Colors.grey,
                        fontFamily: 'FredokaSemiCondensed',
                      ),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 10),
              CustomText(
                text: postContent,
                fontSize: ScreenUtil().setSp(13),
                color: Colors.black,
                fontFamily: 'FredokaSemiCondensed',
              ),
              if (hasImage && imagePath != null) ...[
                const SizedBox(height: 10),
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Image.asset(
                    imagePath!,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                ),
              ],
              const SizedBox(height: 12),
              const Divider(height: 1),
              const SizedBox(height: 8),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.thumb_up, size: 18, color: fbPrimary),
                      const SizedBox(width: 6),
                      CustomText(
                        text: '$numOfLikes',
                        fontSize: ScreenUtil().setSp(13),
                        color: fbDarkPrimary,
                        fontFamily: 'FredokaSemiCondensed',
                        fontWeight: FontWeight.bold,
                      ),
                    ],
                  ),
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(
                        Icons.chat_bubble_outline,
                        size: 18,
                        color: fbDarkPrimary,
                      ),
                      const SizedBox(width: 6),
                      CustomText(
                        text: 'Comment',
                        fontSize: ScreenUtil().setSp(13),
                        color: fbDarkPrimary,
                        fontFamily: 'FredokaSemiCondensed',
                        fontWeight: FontWeight.bold,
                      ),
                    ],
                  ),
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.reply, size: 18, color: fbDarkPrimary),
                      const SizedBox(width: 6),
                      CustomText(
                        text: 'Share',
                        fontSize: ScreenUtil().setSp(13),
                        color: fbDarkPrimary,
                        fontFamily: 'FredokaSemiCondensed',
                        fontWeight: FontWeight.bold,
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
