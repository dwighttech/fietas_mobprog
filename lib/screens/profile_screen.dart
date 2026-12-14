import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../constants.dart';
import '../widgets/custom_button.dart';
import '../widgets/custom_font.dart';
import '../widgets/custom_info.dart';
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
              // Cover Photo & Overlapping Profile Avatar
              Stack(
                clipBehavior: Clip.none,
                children: [
                  Container(
                    height: ScreenUtil().setHeight(180),
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: FB_LIGHT_PRIMARY,
                      image: const DecorationImage(
                        image: AssetImage('assets/images/post.jpg'),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  Positioned(
                    bottom: -ScreenUtil().setHeight(45),
                    left: ScreenUtil().setWidth(20),
                    child: Stack(
                      children: [
                        Container(
                          padding: EdgeInsets.all(ScreenUtil().setSp(3)),
                          decoration: const BoxDecoration(
                            color: Colors.white,
                            shape: BoxShape.circle,
                          ),
                          child: CircleAvatar(
                            radius: ScreenUtil().setSp(45),
                            backgroundColor: FB_LIGHT_PRIMARY,
                            backgroundImage: const AssetImage(
                              'assets/images/avatar.jpg',
                            ),
                          ),
                        ),
                        Positioned(
                          bottom: 2,
                          right: 2,
                          child: Container(
                            padding: EdgeInsets.all(ScreenUtil().setSp(5)),
                            decoration: BoxDecoration(
                              color: Colors.grey[200],
                              shape: BoxShape.circle,
                            ),
                            child: Icon(
                              Icons.camera_alt,
                              size: ScreenUtil().setSp(16),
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

              // Enhancement 1 & 2: Customized Profile Name, Followers & Following
              Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: ScreenUtil().setWidth(20),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomFont(
                      text: 'Dwight Steven Fietas',
                      fontSize: ScreenUtil().setSp(22),
                      color: Colors.black,
                      fontWeight: FontWeight.bold,
                    ),
                    SizedBox(height: ScreenUtil().setHeight(4)),
                    Row(
                      children: [
                        CustomFont(
                          text: '1.2K',
                          fontSize: ScreenUtil().setSp(14),
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                        ),
                        SizedBox(width: ScreenUtil().setWidth(4)),
                        CustomFont(
                          text: 'followers',
                          fontSize: ScreenUtil().setSp(14),
                          color: Colors.grey,
                        ),
                        SizedBox(width: ScreenUtil().setWidth(8)),
                        Icon(
                          Icons.circle,
                          size: ScreenUtil().setSp(5),
                          color: Colors.grey,
                        ),
                        SizedBox(width: ScreenUtil().setWidth(8)),
                        CustomFont(
                          text: '348',
                          fontSize: ScreenUtil().setSp(14),
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                        ),
                        SizedBox(width: ScreenUtil().setWidth(4)),
                        CustomFont(
                          text: 'following',
                          fontSize: ScreenUtil().setSp(14),
                          color: Colors.grey,
                        ),
                      ],
                    ),
                    SizedBox(height: ScreenUtil().setHeight(14)),

                    // Action Buttons (CustomButton)
                    Row(
                      children: [
                        Expanded(
                          child: CustomButton(
                            buttonName: 'Follow',
                            fontColor: Colors.white,
                            onPressed: () =>
                                debugPrint('Followed Dwight Steven Fietas'),
                          ),
                        ),
                        SizedBox(width: ScreenUtil().setWidth(10)),
                        Expanded(
                          child: CustomButton(
                            buttonType: 'outlined',
                            buttonName: 'Message',
                            fontColor: FB_DARK_PRIMARY,
                            outlineColor: FB_DARK_PRIMARY,
                            onPressed: () =>
                                debugPrint('Messaged Dwight Steven Fietas'),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              SizedBox(height: ScreenUtil().setHeight(12)),

              // TabBar (Posts, About, Photos)
              TabBar(
                labelColor: FB_PRIMARY,
                unselectedLabelColor: Colors.grey,
                indicatorColor: FB_PRIMARY,
                tabs: const [
                  Tab(text: 'Posts'),
                  Tab(text: 'About'),
                  Tab(text: 'Photos'),
                ],
              ),

              // TabBarView Content
              SizedBox(
                height: ScreenUtil().setHeight(520),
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
      ),
    );
  }

  // Enhancement 3: Reusing PostCard to display user wall posts
  Widget _posts() {
    return ListView(
      padding: EdgeInsets.only(top: ScreenUtil().setHeight(6)),
      children: const [
        PostCard(
          userName: 'Dwight Steven Fietas',
          postContent: 'Building modular Flutter UIs for Mobile Programming!',
          numOfLikes: 142,
          numOfComments: 18,
          numOfShares: 4,
          date: 'December 14',
          hasImage: false,
          profileImageUrl: 'assets/images/avatar.jpg',
        ),
        PostCard(
          userName: 'Dwight Steven Fietas',
          postContent: 'Chasing golden hour sunsets. #GoldenHour #SunsetVibes',
          numOfLikes: 245,
          numOfComments: 38,
          numOfShares: 12,
          date: 'December 4',
          hasImage: true,
          imageUrl: 'assets/images/post.jpg',
          profileImageUrl: 'assets/images/avatar.jpg',
        ),
        PostCard(
          userName: 'Dwight Steven Fietas',
          postContent: 'Weekend coastal road view.',
          numOfLikes: 198,
          numOfComments: 24,
          numOfShares: 6,
          date: 'November 27',
          hasImage: true,
          imageUrl: 'assets/images/img3.jpg',
          profileImageUrl: 'assets/images/avatar.jpg',
        ),
      ],
    );
  }

  // Enhancement 4: Personalized About Tab using CustomInformation
  Widget _about() {
    return ListView(
      padding: EdgeInsets.only(top: ScreenUtil().setHeight(6)),
      children: [
        CustomInformation(
          name: 'Studied at',
          post: 'National University',
          description: 'BS Information Technology - Mobile and Web Applications',
          icon: Icon(
            Icons.school,
            size: ScreenUtil().setSp(26),
            color: FB_DARK_PRIMARY,
          ),
        ),
        const Divider(height: 1),
        CustomInformation(
          name: 'Works as',
          post: 'Mobile & Web Developer',
          description: 'Flutter, Dart, React & Full-Stack Development',
          icon: Icon(
            Icons.work,
            size: ScreenUtil().setSp(26),
            color: FB_DARK_PRIMARY,
          ),
        ),
        const Divider(height: 1),
        CustomInformation(
          name: 'Lives in',
          post: 'Metro Manila, Philippines',
          description: 'Hometown • Philippines',
          icon: Icon(
            Icons.home,
            size: ScreenUtil().setSp(26),
            color: FB_DARK_PRIMARY,
          ),
        ),
        const Divider(height: 1),
        CustomInformation(
          name: 'Interests',
          post: 'Graphic Design & UI/UX',
          description: 'Brand Identity, Multimedia & Mobile Apps',
          icon: Icon(
            Icons.palette,
            size: ScreenUtil().setSp(26),
            color: FB_DARK_PRIMARY,
          ),
        ),
      ],
    );
  }

  // Enhancement 5: Photos Tab using GridView.count
  Widget _photos() {
    return GridView.count(
      primary: false,
      padding: EdgeInsets.all(ScreenUtil().setSp(16)),
      crossAxisSpacing: ScreenUtil().setSp(10),
      mainAxisSpacing: ScreenUtil().setSp(10),
      crossAxisCount: 2,
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(ScreenUtil().setSp(8)),
          child: Image.asset('assets/images/post.jpg', fit: BoxFit.cover),
        ),
        ClipRRect(
          borderRadius: BorderRadius.circular(ScreenUtil().setSp(8)),
          child: Image.asset('assets/images/img1.jpg', fit: BoxFit.cover),
        ),
        ClipRRect(
          borderRadius: BorderRadius.circular(ScreenUtil().setSp(8)),
          child: Image.asset('assets/images/img2.jpg', fit: BoxFit.cover),
        ),
        ClipRRect(
          borderRadius: BorderRadius.circular(ScreenUtil().setSp(8)),
          child: Image.asset('assets/images/img3.jpg', fit: BoxFit.cover),
        ),
        ClipRRect(
          borderRadius: BorderRadius.circular(ScreenUtil().setSp(8)),
          child: Image.asset('assets/images/img4.jpg', fit: BoxFit.cover),
        ),
        ClipRRect(
          borderRadius: BorderRadius.circular(ScreenUtil().setSp(8)),
          child: Image.network(
            'https://picsum.photos/id/237/400/400',
            fit: BoxFit.cover,
          ),
        ),
      ],
    );
  }
}