import 'package:material_ui/material_ui.dart';

import '../constants.dart';
import '../widgets/custom_button.dart';
import '../widgets/custom_info.dart';
import '../widgets/custom_text.dart';
import '../widgets/post_card.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  int _selectedTab = 0;
  bool _following = false;

  void _viewPhoto(String imagePath) {
    showDialog<void>(
      context: context,
      builder: (context) => Dialog(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Flexible(child: Image.asset(imagePath, fit: BoxFit.contain)),
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Close'),
            ),
          ],
        ),
      ),
    );
  }

  void _message() {
    showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Message'),
        content: const Text(
          'This is a local Flutter UI demo. Messaging is not connected '
          'to an account or server.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: SingleChildScrollView(
        key: const PageStorageKey<String>('profile-scroll'),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Overlap the avatar with the cover, aligned to the left edge.
            LayoutBuilder(
              builder: (context, constraints) {
                final coverHeight = constraints.maxWidth / 1.9;
                return SizedBox(
                  height: coverHeight + 48,
                  child: Stack(
                    children: [
                      Positioned(
                        top: 0,
                        left: 0,
                        right: 0,
                        height: coverHeight,
                        child: Image.asset(
                          coverImagePath,
                          fit: BoxFit.cover,
                          alignment: const Alignment(0, -0.55),
                        ),
                      ),
                      Positioned(
                        left: 16,
                        bottom: 0,
                        child: SizedBox(
                          width: 100,
                          height: 100,
                          child: Stack(
                            children: [
                              const CircleAvatar(
                                radius: 50,
                                backgroundColor: backgroundColor,
                                child: CircleAvatar(
                                  radius: 46,
                                  backgroundImage: AssetImage(profileImagePath),
                                ),
                              ),
                              Positioned(
                                right: 0,
                                bottom: 0,
                                child: Material(
                                  color: dividerColor,
                                  shape: const CircleBorder(),
                                  child: IconButton(
                                    tooltip: 'View profile photo',
                                    visualDensity: VisualDensity.compact,
                                    iconSize: 18,
                                    onPressed: () => _viewPhoto(profileImagePath),
                                    icon: const Icon(Icons.camera_alt),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 10, 16, 8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const CustomText(
                    text: profileName,
                    fontSize: 20,
                    color: primaryColor,
                    fontWeight: FontWeight.w700,
                  ),
                  const SizedBox(height: 6),
                  const Text.rich(
                    TextSpan(
                      style: TextStyle(fontSize: 13, color: mutedColor),
                      children: [
                        TextSpan(
                          text: '1M',
                          style: TextStyle(
                            color: primaryColor,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        TextSpan(text: ' followers · '),
                        TextSpan(
                          text: '1',
                          style: TextStyle(
                            color: primaryColor,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        TextSpan(text: ' following'),
                      ],
                    ),
                  ),
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 10,
                    runSpacing: 4,
                    children: [
                      CustomButton(
                        buttonName: _following ? 'Following' : 'Follow',
                        buttonType: 'filled',
                        fontColor: _following ? accentColor : secondaryColor,
                        onPressed: () => setState(() => _following = !_following),
                      ),
                      CustomButton(buttonName: 'Message', onPressed: _message),
                    ],
                  ),
                ],
              ),
            ),
            TabBar(
              onTap: (index) {
                FocusScope.of(context).unfocus();
                setState(() => _selectedTab = index);
              },
              labelColor: primaryColor,
              unselectedLabelColor: mutedColor,
              indicatorColor: primaryColor,
              indicatorSize: TabBarIndicatorSize.label,
              labelStyle: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
              ),
              tabs: const [
                Tab(text: 'Posts'),
                Tab(text: 'About'),
                Tab(text: 'Photos'),
              ],
            ),
            const Divider(height: 1),
            // Preserve comments and likes when switching profile tabs.
            Offstage(
              offstage: _selectedTab != 0,
              child: const PostCard(
                userName: profileName,
                postContent: 'Working on my Flutter laboratory activities.',
                date: 'Today',
                noOfLikes: 120,
                avatarImage: profileImagePath,
              ),
            ),
            Offstage(
              offstage: _selectedTab != 1,
              child: const Padding(
                padding: EdgeInsets.all(16),
                child: Column(
                  children: [
                    CustomInfo(
                      name: 'Education',
                      post: 'National University',
                      description: 'BS Information Technology Student',
                      icon: Icons.school_outlined,
                    ),
                    Divider(),
                    CustomInfo(
                      name: 'Skills',
                      post: 'Flutter Development',
                      description: 'Developing mobile apps using Flutter.',
                      icon: Icons.code,
                    ),
                  ],
                ),
              ),
            ),
            Offstage(
              offstage: _selectedTab != 2,
              child: GridView.count(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                padding: const EdgeInsets.all(12),
                crossAxisCount: 2,
                crossAxisSpacing: 8,
                mainAxisSpacing: 8,
                children: [
                  for (final path in [profileImagePath, coverImagePath])
                    Semantics(
                      label: path == profileImagePath
                          ? 'Profile photo'
                          : 'Cover photo',
                      button: true,
                      child: InkWell(
                        onTap: () => _viewPhoto(path),
                        child: Image.asset(path, fit: BoxFit.cover),
                      ),
                    ),
                ],
              ),
            ),
            const SizedBox(height: 12),
          ],
        ),
      ),
    );
  }
}
