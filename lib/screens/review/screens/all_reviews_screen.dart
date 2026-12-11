import 'package:airbnb_cybersoft/models/comment_model.dart';
import 'package:airbnb_cybersoft/screens/review/widgets/comment_content.dart';
import 'package:flutter/material.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';

class AllReviews extends StatelessWidget {
  const AllReviews({super.key, required this.comments});
  final List<ModelBinhLuanTheoPhong> comments;

  @override
  Widget build(BuildContext context) {
    var currentWidth = MediaQuery.sizeOf(context).width;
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
      body: (currentWidth < 600) ? _compactView() : _largeView(),
    );
  }

  SafeArea _largeView() {
    return SafeArea(
      child: MasonryGridView.builder(
        gridDelegate: SliverSimpleGridDelegateWithMaxCrossAxisExtent(
          maxCrossAxisExtent: 500,
        ),
        itemCount: comments.length,
        itemBuilder: (context, index) {
          final comment = comments[index];
          return Padding(
            padding: const EdgeInsets.all(16),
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
    );
  }

  SafeArea _compactView() {
    return SafeArea(
      child: ListView.builder(
        itemCount: comments.length,
        padding: EdgeInsets.symmetric(vertical: 16),
        shrinkWrap: true,
        itemBuilder: (context, index) {
          final comment = comments[index];
          return Padding(
            padding: const EdgeInsets.all(16),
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
    );
  }
}
