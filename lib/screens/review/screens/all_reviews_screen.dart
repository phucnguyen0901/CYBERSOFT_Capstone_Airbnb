import 'package:airbnb_cybersoft/models/comment_model.dart';
import 'package:airbnb_cybersoft/screens/review/widgets/comment_content.dart';
import 'package:flutter/material.dart';

class AllReviews extends StatelessWidget {
  const AllReviews({super.key, required this.comments});
  final List<ModelBinhLuanTheoPhong> comments;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 80,
        leading: BackButton(),
        title: Column(
          crossAxisAlignment: .start,
          children: [
            Text('${comments.length} reviews'),
            const Text(
              'Sorted by newest',
              style: TextStyle(color: Colors.grey, fontSize: 14),
            ),
          ],
        ),
      ),
      body: SafeArea(
        child: ListView.builder(
          itemCount: comments.length,
          padding: EdgeInsets.symmetric(vertical: 16),
          shrinkWrap: true,
          itemBuilder: (context, index) {
            final comment = comments[index];
            return Padding(
              padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
              child: Column(
                children: [
                  CommentContent(comment: comment, allowScroll: false),
                  const SizedBox(height: 32),
                  const Divider(),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
