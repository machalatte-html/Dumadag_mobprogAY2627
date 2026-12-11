import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../constants.dart';
import '../screens/detail_screen.dart';
import 'custom_text.dart';

class NewsFeedCard extends StatelessWidget {
  final String userName;
  final String postContent;
  final String date;
  final int numOfLikes;
  final bool hasImage;
  final String profileImage;
  final String commentProfileImage;
  final String imageAsset;

  const NewsFeedCard({
    super.key,
    required this.userName,
    required this.postContent,
    this.numOfLikes = 0,
    this.hasImage = false,
    this.imageAsset = 'assets/images/owl.jpg',
    required this.date,
    required this.profileImage,
    required this.commentProfileImage,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.all(ScreenUtil().setSp(10)),
      child: InkWell(
        onTap: () {
          Navigator.of(context).push(
            MaterialPageRoute(
              builder: (_) => DetailScreen(
                userName: userName,
                postContent: postContent,
                numOfLikes: numOfLikes,
                date: date,
                imageUrl: hasImage ? imageAsset : '',
                profileImageUrl: profileImage,
              ),
            ),
          );
        },
        child: Padding(
          padding: EdgeInsets.all(ScreenUtil().setSp(10)),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  CircleAvatar(
                    radius: 20,
                    backgroundImage: _imageProvider(profileImage),
                  ),
                  const SizedBox(width: 10),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CustomText(
                        text: userName,
                        fontSize: ScreenUtil().setSp(15),
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          CustomText(
                            text: date,
                            fontSize: ScreenUtil().setSp(12),
                            color: Colors.grey,
                          ),
                          SizedBox(width: ScreenUtil().setWidth(3)),
                          Icon(
                            Icons.public,
                            color: Colors.grey,
                            size: ScreenUtil().setSp(15),
                          ),
                        ],
                      ),
                    ],
                  ),
                  Spacer(),
                  Icon(Icons.more_horiz),
                ],
              ),
              SizedBox(height: ScreenUtil().setHeight(5)),
              CustomText(
                text: postContent,
                fontSize: ScreenUtil().setSp(12),
                color: Colors.black,
              ),
              SizedBox(height: ScreenUtil().setHeight(5)),
              if (hasImage)
                imageAsset.startsWith('http')
                    ? Image.network(
                        imageAsset,
                        width: double.infinity,
                        height: ScreenUtil().setHeight(300),
                        fit: BoxFit.cover,
                      )
                    : Image.asset(
                        imageAsset,
                        width: double.infinity,
                        height: ScreenUtil().setHeight(300),
                        fit: BoxFit.cover,
                      ),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  InkWell(
                    borderRadius: BorderRadius.circular(20),
                    onTap: () {},
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 8,
                      ),
                      child: Row(
                        children: [
                          const Icon(
                            Icons.thumb_up_outlined,
                            color: FB_DARK_PRIMARY,
                          ),

                          SizedBox(width: ScreenUtil().setWidth(5)),
                          CustomText(
                            text: numOfLikes.toString(),
                            fontSize: ScreenUtil().setSp(12),
                            color: FB_DARK_PRIMARY,
                          ),
                        ],
                      ),
                    ),
                  ),
                  InkWell(
                    borderRadius: BorderRadius.circular(20),
                    onTap: () {},
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 8,
                      ),
                      child: Row(
                        children: [
                          const Icon(
                            Icons.comment_outlined,
                            color: FB_DARK_PRIMARY,
                          ),
                          SizedBox(width: ScreenUtil().setWidth(5)),
                          CustomText(
                            text: 'Comment',
                            fontSize: ScreenUtil().setSp(12),
                            color: FB_DARK_PRIMARY,
                          ),
                        ],
                      ),
                    ),
                  ),
                  TextButton.icon(
                    onPressed: () {},
                    icon: const Icon(Icons.redo, color: FB_DARK_PRIMARY),
                    label: CustomText(
                      text: 'Share',
                      fontSize: ScreenUtil().setSp(12),
                      color: FB_DARK_PRIMARY,
                    ),
                  ),
                ],
              ),
              Row(
                children: [
                  CircleAvatar(
                    radius: 18,
                    backgroundImage: _imageProvider(commentProfileImage),
                  ),
                  SizedBox(width: ScreenUtil().setWidth(6)),
                  Container(
                    padding: EdgeInsets.fromLTRB(
                      ScreenUtil().setSp(10),
                      0,
                      0,
                      0,
                    ),
                    alignment: Alignment.centerLeft,
                    height: ScreenUtil().setHeight(25),
                    width: ScreenUtil().setWidth(330),
                    decoration: BoxDecoration(
                      color: Colors.grey[200],
                      borderRadius: BorderRadius.all(
                        Radius.circular(ScreenUtil().setSp(10)),
                      ),
                    ),
                    child: CustomText(
                      text: 'Write a comment...',
                      fontSize: ScreenUtil().setSp(11),
                      color: Colors.grey,
                    ),
                  ),
                ],
              ),
              SizedBox(height: ScreenUtil().setHeight(10)),
              CustomText(
                text: 'View comments',
                fontSize: ScreenUtil().setSp(12),
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ],
          ),
        ),
      ),
    );
  }

  ImageProvider<Object> _imageProvider(String image) {
    return image.startsWith('http') ? NetworkImage(image) : AssetImage(image);
  }
}

class PostCard extends NewsFeedCard {
  const PostCard({
    super.key,
    required super.userName,
    required super.postContent,
    super.numOfLikes,
    required super.date,
    required String profileImageUrl,
    String? imageUrl,
  }) : super(
         profileImage: profileImageUrl,
         commentProfileImage: profileImageUrl,
         hasImage: imageUrl != null,
         imageAsset: imageUrl ?? 'assets/images/owl.jpg',
       );
}
