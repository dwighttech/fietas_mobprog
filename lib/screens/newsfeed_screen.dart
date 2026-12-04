import 'package:flutter/material.dart';
import '../widgets/newsfeed_card.dart';

class NewsFeedScreen extends StatelessWidget {
  const NewsFeedScreen({super.key});

  static final _posts = [
    {
      'userName': 'Dwight Steven Fietas',
      'postContent': 'Chasing golden hour sunsets. #GoldenHour #SunsetVibes',
      'numOfLikes': 245,
      'numOfComments': 38,
      'numOfShares': 12,
      'date': 'December 4',
      'hasImage': true,
      'imagePath': 'assets/images/post.jpg',
      'profileImagePath': 'assets/images/avatar.jpg',
    },
    {
      'userName': 'Dwight Steven Fietas',
      'postContent': 'Testing dynamic NewsFeedCard without an image.',
      'numOfLikes': 102,
      'numOfComments': 14,
      'numOfShares': 3,
      'date': 'December 3',
      'hasImage': false,
      'imagePath': null,
      'profileImagePath': 'assets/images/avatar.jpg',
    },
    {
      'userName': 'Rylle Fermell',
      'postContent': 'Small steps every single day still move you forward. Trust your own pace.',
      'numOfLikes': 180,
      'numOfComments': 27,
      'numOfShares': 6,
      'date': 'December 2',
      'hasImage': false,
      'imagePath': null,
      'profileImagePath': 'assets/images/Rylle.jpg',
    },
    {
      'userName': 'Misty Hale',
      'postContent': 'Golden hour in the city.',
      'numOfLikes': 310,
      'numOfComments': 54,
      'numOfShares': 19,
      'date': 'December 1',
      'hasImage': true,
      'imagePath': 'assets/images/img1.jpg',
      'profileImagePath': 'assets/images/Misty.jpg',
    },
    {
      'userName': 'Drake West',
      'postContent': 'Grateful for quiet mornings, good coffee, and people who make ordinary days feel lighter.',
      'numOfLikes': 145,
      'numOfComments': 19,
      'numOfShares': 4,
      'date': 'November 30',
      'hasImage': false,
      'imagePath': null,
      'profileImagePath': 'assets/images/Drake.jpg',
    },
    {
      'userName': 'Xavier Vex',
      'postContent': 'Sunset by the water.',
      'numOfLikes': 215,
      'numOfComments': 31,
      'numOfShares': 9,
      'date': 'November 29',
      'hasImage': true,
      'imagePath': 'assets/images/img2.jpg',
      'profileImagePath': 'assets/images/Xavier.jpg',
    },
    {
      'userName': 'Ford Connor',
      'postContent': 'Not everything has to be figured out tonight. Rest, reset, and try again tomorrow.',
      'numOfLikes': 98,
      'numOfComments': 11,
      'numOfShares': 2,
      'date': 'November 28',
      'hasImage': false,
      'imagePath': null,
      'profileImagePath': 'assets/images/Ford.jpg',
    },
    {
      'userName': 'Zen Lewis',
      'postContent': 'Road to the sea.',
      'numOfLikes': 276,
      'numOfComments': 44,
      'numOfShares': 15,
      'date': 'November 27',
      'hasImage': true,
      'imagePath': 'assets/images/img3.jpg',
      'profileImagePath': 'assets/images/Zen.jpg',
    },
    {
      'userName': 'Nate Waltz',
      'postContent': 'Collecting simple moments over loud milestones. Life feels better when you stay present.',
      'numOfLikes': 134,
      'numOfComments': 16,
      'numOfShares': 5,
      'date': 'November 26',
      'hasImage': false,
      'imagePath': null,
      'profileImagePath': 'assets/images/Nate.jpg',
    },
    {
      'userName': 'Red Wisley',
      'postContent': 'Seaside cat squad.',
      'numOfLikes': 420,
      'numOfComments': 63,
      'numOfShares': 24,
      'date': 'November 25',
      'hasImage': true,
      'imagePath': 'assets/images/img4.jpg',
      'profileImagePath': 'assets/images/Red.jpg',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: _posts.length,
      itemBuilder: (context, index) {
        final post = _posts[index];
        return NewsFeedCard(
          userName: post['userName'] as String,
          postContent: post['postContent'] as String,
          numOfLikes: post['numOfLikes'] as int,
          numOfComments: post['numOfComments'] as int,
          numOfShares: post['numOfShares'] as int,
          date: post['date'] as String,
          hasImage: post['hasImage'] as bool,
          imagePath: post['imagePath'] as String?,
          profileImagePath: post['profileImagePath'] as String?,
        );
      },
    );
  }
}