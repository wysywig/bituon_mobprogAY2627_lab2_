import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';

import '../constants.dart';
import 'post_action_button.dart';
import 'post_image.dart';

/// Shared by the profile and newsfeed. Interactions are local to this demo.
class PostCard extends StatefulWidget {
  const PostCard({
    super.key,
    required this.userName,
    required this.postContent,
    required this.date,
    required this.noOfLikes,
    this.avatarImage = profileImagePath,
    this.imagePath,
  });

  final String userName;
  final String postContent;
  final String date;
  final int noOfLikes;
  final String avatarImage;
  final String? imagePath;

  @override
  State<PostCard> createState() => _PostCardState();
}

class _PostCardState extends State<PostCard> {
  final _commentController = TextEditingController();
  final _commentFocus = FocusNode();
  final _commentKey = GlobalKey();
  final List<String> _comments = [];
  bool _liked = false;
  bool _showComments = false;

  @override
  void dispose() {
    _commentController.dispose();
    _commentFocus.dispose();
    super.dispose();
  }

  void _addComment() {
    final comment = _commentController.text.trim();
    if (comment.isEmpty) return;
    setState(() {
      _comments.add(comment);
      _showComments = true;
    });
    _commentController.clear();
    _commentFocus.unfocus();
  }

  void _focusComment() {
    _commentFocus.requestFocus();
    final fieldContext = _commentKey.currentContext;
    if (fieldContext != null) {
      Scrollable.ensureVisible(
        fieldContext,
        alignment: 0.5,
        duration: const Duration(milliseconds: 200),
      );
    }
  }

  Future<void> _copyPost() async {
    try {
      await Clipboard.setData(
        ClipboardData(text: '${widget.userName}\n${widget.postContent}'),
      );
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Post copied. Paste it to share.')),
      );
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Clipboard is unavailable on this device.')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      color: lightColor,
      elevation: 0,
      margin: const EdgeInsets.fromLTRB(8, 8, 8, 0),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                CircleAvatar(
                  radius: 17,
                  backgroundImage: AssetImage(widget.avatarImage),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        widget.userName,
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w700,
                          color: primaryColor,
                        ),
                      ),
                      const SizedBox(height: 3),
                      Row(
                        children: [
                          Flexible(
                            child: Text(
                              widget.date,
                              style: const TextStyle(
                                fontSize: 11,
                                color: mutedColor,
                              ),
                            ),
                          ),
                          const SizedBox(width: 4),
                          const Icon(Icons.public, size: 12, color: mutedColor),
                        ],
                      ),
                    ],
                  ),
                ),
                PopupMenuButton<String>(
                  tooltip: 'Post options',
                  padding: EdgeInsets.zero,
                  icon: const Icon(Icons.more_horiz, size: 20),
                  onSelected: (value) {
                    if (value == 'copy') _copyPost();
                  },
                  itemBuilder: (context) => const [
                    PopupMenuItem(value: 'copy', child: Text('Copy post')),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 10),
            Text(
              widget.postContent,
              style: const TextStyle(fontSize: 13, color: secondaryColor),
            ),
            if (widget.imagePath != null) ...[
              const SizedBox(height: 12),
              PostImage(imagePath: widget.imagePath!),
            ],
            const SizedBox(height: 14),
            Row(
              children: [
                const Icon(Icons.thumb_up, color: accentColor, size: 14),
                const SizedBox(width: 5),
                Text(
                  '${widget.noOfLikes + (_liked ? 1 : 0)}',
                  style: const TextStyle(fontSize: 11, color: mutedColor),
                ),
                const Spacer(),
                if (_comments.isNotEmpty)
                  Text(
                    '${_comments.length} comments',
                    style: const TextStyle(fontSize: 11, color: mutedColor),
                  ),
              ],
            ),
            const Divider(height: 20),
            Row(
              children: [
                PostActionButton(
                  icon: _liked ? Icons.thumb_up : Icons.thumb_up_alt_outlined,
                  text: _liked ? 'Liked' : 'Like',
                  selected: _liked,
                  onPressed: () => setState(() => _liked = !_liked),
                ),
                PostActionButton(
                  icon: Icons.comment_outlined,
                  text: 'Comment',
                  onPressed: _focusComment,
                ),
                PostActionButton(
                  icon: Icons.share_outlined,
                  text: 'Share',
                  onPressed: _copyPost,
                ),
              ],
            ),
            const Divider(height: 16),
            Row(
              children: [
                const CircleAvatar(
                  radius: 13,
                  backgroundImage: AssetImage(profileImagePath),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: TextField(
                    key: _commentKey,
                    controller: _commentController,
                    focusNode: _commentFocus,
                    textInputAction: TextInputAction.send,
                    onSubmitted: (value) => _addComment(),
                    style: const TextStyle(fontSize: 12),
                    decoration: InputDecoration(
                      hintText: 'Write a comment...',
                      hintStyle: const TextStyle(color: mutedColor),
                      filled: true,
                      fillColor: dividerColor,
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 10,
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(20),
                        borderSide: BorderSide.none,
                      ),
                      isDense: true,
                      suffixIcon: IconButton(
                        tooltip: 'Post comment',
                        icon: const Icon(Icons.send, size: 16),
                        onPressed: _addComment,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            TextButton(
              style: TextButton.styleFrom(
                foregroundColor: secondaryColor,
                padding: EdgeInsets.zero,
                alignment: Alignment.centerLeft,
                textStyle: const TextStyle(fontSize: 12),
              ),
              onPressed: () => setState(() => _showComments = !_showComments),
              child: Text(_showComments ? 'Hide comments' : 'View comments'),
            ),
            if (_showComments)
              if (_comments.isEmpty)
                const Text(
                  'No comments yet.',
                  style: TextStyle(fontSize: 12, color: mutedColor),
                )
              else
                for (final comment in _comments)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: Text.rich(
                      TextSpan(
                        style: const TextStyle(fontSize: 12, color: primaryColor),
                        children: [
                          const TextSpan(
                            text: '$profileName  ',
                            style: TextStyle(fontWeight: FontWeight.w700),
                          ),
                          TextSpan(text: comment),
                        ],
                      ),
                    ),
                  ),
          ],
        ),
      ),
    );
  }
}
