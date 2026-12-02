import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../constants.dart';
import '../widgets/custom_button.dart';
import '../widgets/custom_text.dart';
import '../widgets/post_card.dart';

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
        child: SingleChildScrollView(
          child: Column(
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
                          'assets/images/sana_natori_cover.jpg',
                        ),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  Positioned(
                    bottom: -50,
                    left: ScreenUtil().setWidth(20),
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        CircleAvatar(
                          radius: ScreenUtil().setWidth(50),
                          backgroundImage: const AssetImage(
                            'assets/images/sana_natori_profile.webp',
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
                      text: 'Sana Natori',
                      fontSize: ScreenUtil().setSp(15),
                      color: Colors.black,
                      fontWeight: FontWeight.bold,
                    ),
                    SizedBox(height: ScreenUtil().setHeight(10)),
                    Row(
                      children: [
                        CustomText(
                          text: '3K',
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
                          text: '500',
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
                        CustomButton(
                          buttonName: 'Follow',
                          onPressed: () {
                            // Handle follow button press
                          },
                        ),
                        SizedBox(width: ScreenUtil().setWidth(10)),
                        CustomButton(
                          buttonName: 'Message',
                          onPressed: () {
                            // Handle message button press
                          },
                          buttonType: 'outlined',
                        ),
                      ],
                    ),
                    SizedBox(height: ScreenUtil().setHeight(10)),
                    TabBar(
                      indicatorColor: fbDarkPrimary,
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
                    ),
                    SizedBox(
                      height: ScreenUtil().setHeight(2000),
                      child: TabBarView(
                        children: [
                          _posts(),
                          _about(),
                          _photos(),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _posts() {
    return Column(
      children: [
        PostCard(
          userName: 'Sana Natori',
          postContent: 'Happy birthday to me! Thank you all for the cake.',
          date: 'Today at 10:30 AM',
          numOfLikes: 1200,
          avatarImage: 'assets/images/sana_natori_profile.webp',
          hasImage: true,
          imagePath: 'assets/images/sana_figure_1.png',
        ),
        PostCard(
          userName: 'Sana Natori',
          postContent: 'Sensee, my school look is back. Who wants a bunny hug?',
          date: 'Yesterday at 3:45 PM',
          numOfLikes: 850,
          avatarImage: 'assets/images/sana_natori_profile.webp',
          hasImage: true,
          imagePath: 'assets/images/sana_figure_school.webp',
        ),
        PostCard(
          userName: 'Sana Natori',
          postContent: 'Checking in at the virtual sanatorium. Stay healthy!',
          date: '2 days ago at 1:15 PM',
          numOfLikes: 950,
          avatarImage: 'assets/images/sana_natori_profile.webp',
          hasImage: true,
          imagePath: 'assets/images/sana_figure_nurse.jpg',
        ),
      ],
    );
  }

  Widget _about() {
    return Padding(
      padding: EdgeInsets.all(ScreenUtil().setWidth(12)),
      child: CustomText(
        text:
            'Sana Natori is a nurse-themed VTuber. She introduces herself as '
            'living in a virtual sanatorium, and her fans are called Sensee. '
            'She made her YouTube debut on March 16, 2018, and has been an '
            'independent creator since.',
        fontSize: ScreenUtil().setSp(14),
        color: Colors.black,
      ),
    );
  }

  Widget _photos() {
    return GridView.count(
      primary: false,
      padding: const EdgeInsets.all(20),
      crossAxisSpacing: 10,
      mainAxisSpacing: 10,
      crossAxisCount: 2,
      children: <Widget>[
        Image.asset(
          'assets/images/sana_figure_1.png',
          fit: BoxFit.cover,
        ),
        Container(
          padding: const EdgeInsets.all(8),
          color: Colors.teal[100],
          child: Image.asset(
            'assets/images/sana_figure_school.webp',
            fit: BoxFit.cover,
          ),
        ),
        Container(
          padding: const EdgeInsets.all(8),
          color: Colors.teal[200],
          child: Image.asset(
            'assets/images/sana_figure_nurse.jpg',
            fit: BoxFit.cover,
          ),
        ),
      ],
    );
  }
}
