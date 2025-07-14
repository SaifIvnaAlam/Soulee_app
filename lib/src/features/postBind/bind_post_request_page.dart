import 'package:flutter/material.dart';
import 'package:soulee/src/core/utility/app_button.dart';
import 'package:soulee/src/features/auth/presentation/components/app_app_bar.dart';
import 'package:soulee/src/features/feed/presentation/components/post_card.dart';
import 'package:soulee/src/features/postBind/post_bind_repository.dart';
import '../feed/domain/models/post.dart';
import '../notification/presentation/models/post_bind_request_args.dart';

class BindPostRequestPage extends StatefulWidget {
  static String route = "bind_post_request_page";
  const BindPostRequestPage({super.key, required this.args});

  final PostBindRequestPageArgs args;

  @override
  State<BindPostRequestPage> createState() => _BindPostRequestPageState();
}

class _BindPostRequestPageState extends State<BindPostRequestPage> {
  Post? post;
  _getPost() async {
    post = await PostBindRepository().fetchRequestedBindPost(
      postId: widget.args.postId,
      bindedPostId: widget.args.bindedPostId,
    );
    setState(() {
      isLoading = false;
    });
  }

  bool isLoading = true;

  @override
  void initState() {
    _getPost();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppAppBar(title: 'Bind Post Request'),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsetsGeometry.all(16),
          child:
              isLoading
                  ? Center(child: CircularProgressIndicator())
                  : post == null
                  ? Text('Post not found')
                  : PostCard(post: post!),
        ),
      ),
      floatingActionButton: _buildActionButtons(context),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
    );
  }

  Widget _buildActionButtons(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min, // Take up minimum space
      children: [
        AppButton(
          label: 'Reject',
          isOutlined: true,
          onTap: () {
            //
          },
        ),
        const SizedBox(width: 8),
        AppButton(
          label: 'Accept',
          onTap: () {
            //
          },
        ),
      ],
    );
  }
}
