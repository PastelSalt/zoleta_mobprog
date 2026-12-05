import 'package:material_ui/material_ui.dart';
import 'package:zoleta_mobprog/widgets/custom_info.dart';

class NotificationModel {
  final String name;
  final String post;
  final String description;
  final String? avatarImage;
  final String date;
  final int numOfLikes;
  final String imageUrl;
  final String? text;
  final String? timestamp;

  const NotificationModel({
    this.name = '',
    this.post = '',
    this.description = '',
    this.avatarImage,
    this.date = '',
    this.numOfLikes = 0,
    this.imageUrl = '',
    this.text,
    this.timestamp,
  });
}

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  final List<NotificationModel> notifications = const [
    NotificationModel(
      name: 'Yunayu',
      post: 'Spent the afternoon exploring a new café. The atmosphere was incredibly cozy! ☕',
      description: 'Sent you a friend request and shared a post.',
      avatarImage: 'assets/images/sana_natori_profile.webp',
      date: 'December 2024',
      numOfLikes: 615,
      imageUrl: 'assets/images/sana_natori_1st_live.png',
    ),
    NotificationModel(
      name: 'Sara Hoshikawa',
      post: 'Streaming live today at 8 PM! Come hang out with us! 🌟',
      description: 'Sara Hoshikawa liked your post.',
      avatarImage: 'assets/images/sara_hoshikawa_profile.jpeg',
      date: 'Just now',
      numOfLikes: 1250,
      imageUrl: 'assets/images/sana_figure_1.png',
    ),
    NotificationModel(
      name: 'Sana Natori',
      post: 'Checking in at the virtual sanatorium. Stay healthy, Sensee! 🏥',
      description: 'Sana Natori commented on your update.',
      avatarImage: 'assets/images/sana_natori_profile.webp',
      date: '5 minutes ago',
      numOfLikes: 950,
      imageUrl: 'assets/images/sana_figure_nurse.jpg',
    ),
    NotificationModel(
      name: 'Cyrus Robles',
      post: 'Kamusta',
      description: 'Posted a new photo',
      avatarImage: '',
      date: 'October 11',
      numOfLikes: 2000,
      imageUrl: 'assets/images/sana_figure_school.webp',
    ),
    NotificationModel(
      name: 'Roben Juanatas',
      post: 'Kicking off the holiday season with ICpEP-NCR!',
      description: 'Shared an event update',
      avatarImage: '',
      date: 'December 2',
      numOfLikes: 340,
      imageUrl: '',
    ),
    NotificationModel(
      name: 'Minato Aqua',
      post: 'This looks amazing!! 💙',
      description: 'Commented on your post.',
      avatarImage: 'assets/images/sana_natori_profile.webp',
      date: '15 minutes ago',
      numOfLikes: 1200,
      imageUrl: 'assets/images/sana_natori_1st_live.png',
    ),
    NotificationModel(
      name: 'Natsuiro Matsuri',
      post: 'LET\'S GOOOO!! ☀️',
      description: 'Reacted ❤️ to your photo.',
      avatarImage: '',
      date: '30 minutes ago',
      numOfLikes: 89,
    ),
    NotificationModel(
      text: 'Hina Hinahata liked your profile picture.',
      timestamp: '1 hour ago',
    ),
    NotificationModel(
      text: 'Momona Matsumoto commented: "Where did you get this?"',
      timestamp: '2 hours ago',
    ),
    NotificationModel(
      text: 'Kaguya Luna mentioned you in a comment.',
      timestamp: '3 hours ago',
    ),
    NotificationModel(
      text: 'Yuuki Sakuna started following your updates.',
      timestamp: 'Yesterday',
    ),
    NotificationModel(
      text: 'Pmaru uploaded a new video.',
      timestamp: '2 days ago',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: notifications.length,
      itemBuilder: (context, index) {
        final notif = notifications[index];
        return CustomInfo(
          name: notif.name,
          post: notif.post,
          description: notif.description,
          avatarImage: notif.avatarImage,
          date: notif.date,
          numOfLikes: notif.numOfLikes,
          imageUrl: notif.imageUrl,
          text: notif.text,
          timestamp: notif.timestamp,
        );
      },
    );
  }
}
