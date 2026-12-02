import 'package:material_ui/material_ui.dart';

import '../constants.dart';
import 'post_card.dart';

/// Keep the original newsfeed API while sharing the profile's post component.
class NewsFeedCard extends StatelessWidget {
  const NewsFeedCard({
    super.key,
    required this.userName,
    required this.postContent,
    required this.date,
    this.numOfLikes,
    this.hasImage,
  });

  final String userName;
  final String postContent;
  final String date;
  final int? numOfLikes;
  final bool? hasImage;

  @override
  Widget build(BuildContext context) {
    return PostCard(
      userName: userName,
      postContent: postContent,
      date: date,
      noOfLikes: numOfLikes ?? 0,
      imagePath: hasImage == true ? coverImagePath : null,
    );
  }
}
