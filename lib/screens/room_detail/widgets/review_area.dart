import 'package:airbnb_cybersoft/models/comment_model.dart';
import 'package:airbnb_cybersoft/providers/auth_provider.dart';
import 'package:airbnb_cybersoft/screens/review/widgets/comment_content.dart';
import 'package:airbnb_cybersoft/screens/review/screens/all_reviews_screen.dart';
import 'package:airbnb_cybersoft/screens/review/screens/write_comment_screen.dart';
import 'package:airbnb_cybersoft/services/comment_service.dart';
import 'package:airbnb_cybersoft/utils/constant.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class ReviewArea extends StatefulWidget {
  const ReviewArea({super.key, required this.maPhong});
  final int maPhong;

  @override
  State<ReviewArea> createState() => _ReviewArea();
}

class _ReviewArea extends State<ReviewArea> {
  List<ModelBinhLuanTheoPhong> comments = [];
  final int maxCount = 10;

  @override
  void initState() {
    _fetchData();
    super.initState();
  }

  void _fetchData() {
    CommentService.getCommentByRoomID(maPhong: widget.maPhong)
        .then((result) {
          setState(() {
            comments = result;
          });
        })
        .catchError((onError) {});
  }

  double _avgStar(List<ModelBinhLuanTheoPhong> comments) {
    double total = 0;
    for (var cmt in comments) {
      total += cmt.saoBinhLuan;
    }
    return total / comments.length;
  }

  @override
  Widget build(BuildContext context) {
    var revComments = comments.reversed.toList();
    return Column(
      crossAxisAlignment: .start,
      children: [
        _header(revComments),
        const SizedBox(height: 16),
        _body(revComments),
        const SizedBox(height: 16),
        _rateButton(context),
      ],
    );
  }

  GestureDetector _rateButton(BuildContext context) {
    final isLogin = context.watch<AuthProvider>().isLogin;
    return GestureDetector(
      onTap: (!isLogin)
          ? () => ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                duration: Duration(seconds: 3),
                content: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Text(
                    'Please sign in your account to continue!',
                    style: TextStyle(fontWeight: .bold),
                  ),
                ),
              ),
            )
          : () async {
              await Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (context) =>
                      WriteCommentScreen(maPhong: widget.maPhong),
                ),
              );
              _fetchData();
            },
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(vertical: 16),
        decoration: BoxDecoration(
          color: secondaryColor,
          border: Border.all(color: Colors.grey),
          borderRadius: BorderRadius.circular(16),
        ),
        child: const Center(
          child: Text('Rate this room', style: TextStyle(fontWeight: .bold)),
        ),
      ),
    );
  }

  SizedBox _body(List<ModelBinhLuanTheoPhong> revComments) {
    return SizedBox(
      height: 260,
      child: (comments.isEmpty)
          ? const Center(
              child: Text('Empty!', style: TextStyle(color: Colors.grey)),
            )
          : ListView.builder(
              padding: EdgeInsets.zero,
              scrollDirection: Axis.horizontal,
              itemCount: (revComments.length > 10) ? 10 : revComments.length,
              itemBuilder: (context, index) {
                var comment = revComments[index];
                return Padding(
                  padding: const EdgeInsets.only(right: 16),
                  child: Container(
                    width: 340,
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.grey),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: CommentContent(comment: comment, allowScroll: true),
                  ),
                );
              },
            ),
    );
  }

  Widget _header(List<ModelBinhLuanTheoPhong> revComments) {
    return (revComments.isEmpty)
        ? const Text(
            'This place has no reviews yet!',
            style: TextStyle(fontSize: titleFontSize, fontWeight: .bold),
          )
        : Row(
            children: [
              const Icon(Icons.star_rate_rounded, size: titleFontSize),
              const SizedBox(width: 4),
              Text(
                _avgStar(comments).toStringAsFixed(1),
                style: const TextStyle(
                  fontSize: titleFontSize,
                  fontWeight: .bold,
                ),
              ),
              const SizedBox(width: 16),
              const Text(
                '-',
                style: TextStyle(fontSize: titleFontSize, fontWeight: .bold),
              ),
              const SizedBox(width: 16),
              Text(
                '${comments.length.toString()} reviews',
                style: const TextStyle(
                  fontSize: titleFontSize,
                  fontWeight: .bold,
                ),
              ),
              const Expanded(child: SizedBox()),
              if (comments.length > maxCount)
                TextButton(
                  style: TextButton.styleFrom(padding: .zero),
                  onPressed: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (context) => AllReviews(comments: revComments),
                      ),
                    );
                  },
                  child: const Text(
                    'View all',
                    style: TextStyle(
                      color: Colors.black,
                      decoration: .underline,
                    ),
                  ),
                ),
            ],
          );
  }
}
