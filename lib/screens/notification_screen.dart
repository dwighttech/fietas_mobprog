import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../widgets/notification.dart' as notif;

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  static const _notifications = [
    {
      'name': 'Rylle Fermell',
      'post': 'Chasing golden hour sunsets.',
      'description': 'Liked your photo • 1m ago',
      'avatar': 'assets/images/Rylle.jpg',
    },
    {
      'name': 'Misty Hale',
      'post': 'Golden hour in the city.',
      'description': 'Commented: "The lighting here is unreal!" • 4m ago',
      'avatar': 'assets/images/Misty.jpg',
    },
    {
      'name': 'Drake West',
      'post': 'Chasing golden hour sunsets.',
      'description': 'Shared your post to their story • 9m ago',
      'avatar': 'assets/images/Drake.jpg',
    },
    {
      'name': 'Xavier Vex',
      'post': 'Sunset by the water.',
      'description': 'Reacted to your update • 15m ago',
      'avatar': 'assets/images/Xavier.jpg',
    },
    {
      'name': 'Ford Connor',
      'post': 'Testing dynamic NewsFeedCard without an image.',
      'description': 'Commented: "Super clean card layout!" • 22m ago',
      'avatar': 'assets/images/Ford.jpg',
    },
    {
      'name': 'Zen Lewis',
      'post': 'Road to the sea.',
      'description': 'Liked your post • 30m ago',
      'avatar': 'assets/images/Zen.jpg',
    },
    {
      'name': 'Nate Waltz',
      'post': 'Collecting simple moments over loud milestones.',
      'description': 'Mentioned you in a comment • 41m ago',
      'avatar': 'assets/images/Nate.jpg',
    },
    {
      'name': 'Red Wisley',
      'post': 'Seaside cat squad.',
      'description': 'Shared your post • 55m ago',
      'avatar': 'assets/images/Red.jpg',
    },
    {
      'name': 'Dwight Steven Fietas',
      'post': 'Golden hour in the city.',
      'description': 'Replied to Misty Hale\'s comment • 1h ago',
      'avatar': 'assets/images/avatar.jpg',
    },
    {
      'name': 'Rylle Fermell',
      'post': 'Small steps every single day still move you forward.',
      'description': 'Reacted to your comment • 1h ago',
      'avatar': 'assets/images/Rylle.jpg',
    },
    {
      'name': 'Misty Hale',
      'post': 'Sunset by the water.',
      'description': 'Liked your photo • 2h ago',
      'avatar': 'assets/images/Misty.jpg',
    },
    {
      'name': 'Drake West',
      'post': 'Grateful for quiet mornings and good coffee.',
      'description': 'Commented: "Best way to start the day!" • 2h ago',
      'avatar': 'assets/images/Drake.jpg',
    },
    {
      'name': 'Xavier Vex',
      'post': 'Chasing golden hour sunsets.',
      'description': 'Commented: "Where was this taken?" • 3h ago',
      'avatar': 'assets/images/Xavier.jpg',
    },
    {
      'name': 'Ford Connor',
      'post': 'Rest, reset, and try again tomorrow.',
      'description': 'Shared your post • 4h ago',
      'avatar': 'assets/images/Ford.jpg',
    },
    {
      'name': 'Zen Lewis',
      'post': 'Seaside cat squad.',
      'description': 'Reacted to your photo • 5h ago',
      'avatar': 'assets/images/Zen.jpg',
    },
    {
      'name': 'Nate Waltz',
      'post': 'Road to the sea.',
      'description': 'Commented: "Need a beach trip soon!" • 6h ago',
      'avatar': 'assets/images/Nate.jpg',
    },
    {
      'name': 'Red Wisley',
      'post': 'Golden hour in the city.',
      'description': 'Liked your post • 8h ago',
      'avatar': 'assets/images/Red.jpg',
    },
    {
      'name': 'Dwight Steven Fietas',
      'post': 'Seaside cat squad.',
      'description': 'Replied to Red Wisley\'s post • 10h ago',
      'avatar': 'assets/images/avatar.jpg',
    },
    {
      'name': 'Rylle Fermell',
      'post': 'Collecting simple moments over loud milestones.',
      'description': 'Shared your post • 12h ago',
      'avatar': 'assets/images/Rylle.jpg',
    },
    {
      'name': 'Misty Hale',
      'post': 'Grateful for quiet mornings and good coffee.',
      'description': 'Liked your comment • 1d ago',
      'avatar': 'assets/images/Misty.jpg',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      width: ScreenUtil().screenWidth,
      child: ListView.separated(
        itemCount: _notifications.length,
        separatorBuilder: (context, index) => const Divider(height: 1),
        itemBuilder: (context, index) {
          final item = _notifications[index];
          return notif.Notification(
            name: item['name']!,
            post: item['post']!,
            description: item['description']!,
            profileImagePath: item['avatar'],
          );
        },
      ),
    );
  }
}