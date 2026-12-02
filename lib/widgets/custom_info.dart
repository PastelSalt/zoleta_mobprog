import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../constants.dart';
import 'custom_text.dart';

class CustomInfo extends StatelessWidget {
  const CustomInfo({
    super.key,
    this.name,
    this.post,
    this.description,
    this.avatarImage,
    this.text,
    this.timestamp,
  });

  final String? name;
  final String? post;
  final String? description;
  final String? avatarImage;
  final String? text;
  final String? timestamp;

  ImageProvider? _getAvatarProvider() {
    if (avatarImage == null || avatarImage!.isEmpty) return null;
    if (avatarImage!.startsWith('http://') || avatarImage!.startsWith('https://')) {
      return NetworkImage(avatarImage!);
    }
    return AssetImage(avatarImage!);
  }

  @override
  Widget build(BuildContext context) {
    final avatarProvider = _getAvatarProvider();
    final titleText = text ?? ((name != null && post != null) ? '$name: $post' : (name ?? ''));
    final subtitleText = description ?? timestamp ?? '';

    return Card(
      margin: const EdgeInsets.symmetric(vertical: 6, horizontal: 4),
      elevation: 1,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: fbLightPrimary,
          backgroundImage: avatarProvider,
          child: avatarProvider == null
              ? const Icon(Icons.person, color: fbDarkPrimary)
              : null,
        ),
        title: CustomText(
          text: titleText,
          fontSize: ScreenUtil().setSp(14),
          color: Colors.black87,
          fontFamily: 'FredokaBold',
          fontWeight: FontWeight.bold,
        ),
        subtitle: subtitleText.isNotEmpty
            ? CustomText(
                text: subtitleText,
                fontSize: ScreenUtil().setSp(12),
                color: Colors.grey,
                fontFamily: 'FredokaSemiCondensed',
              )
            : null,
        trailing: text != null
            ? IconButton(
                icon: const Icon(Icons.more_horiz, size: 20),
                onPressed: () {},
              )
            : null,
      ),
    );
  }
}
