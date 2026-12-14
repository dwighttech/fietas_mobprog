import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../widgets/custom_info.dart';

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  static const _notifications = [
    {
      'name': 'Rylle Fermell',
      'post': 'Posted: Chasing golden hour sunsets.',
      'description': 'Liked your photo • 1m ago',
      'avatar': 'assets/images/Rylle.jpg',
    },
    {
      'name': 'Misty Hale',
      'post': 'Posted: Golden hour in the city.',
      'description': 'Commented: "The lighting here is unreal!" • 4m ago',
      'avatar': 'https://picsum.photos/id/1027/200/200', // Network image test
    },
    {
      'name': 'Drake West',
      'post': 'Posted: Chasing golden hour sunsets.',
      'description': 'Shared your post to their story • 9m ago',
      'avatar': 'assets/images/Drake.jpg',
    },
    {
      'name': 'Xavier Vex',
      'post': 'Posted: Sunset by the water.',
      'description': 'Reacted to your update • 15m ago',
      'avatar': 'assets/images/Xavier.jpg',
    },
    {
      'name': 'Ford Connor',
      'post': 'Posted: Exploring Flutter network images!',
      'description': 'Commented: "Super clean card layout!" • 22m ago',
      'avatar': '', // Empty string fallback test
    },
    {
      'name': 'Zen Lewis',
      'post': 'Posted: Road to the sea.',
      'description': 'Liked your post • 30m ago',
      'avatar': 'assets/images/Zen.jpg',
    },
    {
      'name': 'Nate Waltz',
      'post': 'Posted: Collecting simple moments over loud milestones.',
      'description': 'Mentioned you in a comment • 41m ago',
      'avatar': 'assets/images/Nate.jpg',
    },
    {
      'name': 'Red Wisley',
      'post': 'Posted: Seaside cat squad.',
      'description': 'Shared your post • 55m ago',
      'avatar': 'assets/images/Red.jpg',
    },
    {
      'name': 'Dwight Steven Fietas',
      'post': 'Posted: Golden hour in the city.',
      'description': 'Replied to Misty Hale\'s comment • 1h ago',
      'avatar': 'assets/images/avatar.jpg',
    },
    {
      'name': 'Rylle Fermell',
      'post': 'Posted: Small steps every single day still move you forward.',
      'description': 'Reacted to your comment • 1h ago',
      'avatar': 'assets/images/Rylle.jpg',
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
          return CustomInformation(
            name: item['name']!,
            post: item['post']!,
            description: item['description']!,
            profileImageUrl: item['avatar'],
          );
        },
      ),
    );
  }
}