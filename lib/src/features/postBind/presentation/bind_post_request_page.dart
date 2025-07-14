import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:soulee/src/core/utility/app_button.dart';
import 'package:soulee/src/features/auth/presentation/components/app_app_bar.dart';
import 'package:soulee/src/features/feed/presentation/components/post_card.dart';
import 'package:soulee/src/features/notification/application/cubit/notification_cubit.dart';
import 'package:soulee/src/features/postBind/application/post_bind_cubit/post_bind_cubit.dart';
import 'package:soulee/src/features/postBind/infrastructure/post_bind_repository.dart';
import '../../feed/domain/models/post.dart';
import '../domain/post_bind_request_args.dart';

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
      floatingActionButton: post == null ? null : _buildActionButtons(context),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
    );
  }

  String statusText = '';
  updateStatueText(String val) {
    setState(() {
      statusText = val;
    });
  }

  bool isAcceptRejectLoading = false;
  updateIsAcceptRejectLoadig(bool val) {
    setState(() {
      isAcceptRejectLoading = val;
    });
  }

  Widget _buildActionButtons(BuildContext context) {
    return BlocConsumer<PostBindCubit, PostBindState>(
      listener: (context, state) {
        state.mapOrNull(
          loading: (_) {
            updateIsAcceptRejectLoadig(true);
          },
          accepetedRequest: (_) {
            updateStatueText('Accepted post bind request!');
            updateIsAcceptRejectLoadig(false);
          },
          rejectedRequest: (_) {
            updateStatueText('Rejected post bind request!');
            updateIsAcceptRejectLoadig(false);
          },
        );
      },
      builder: (context, state) {
        return isAcceptRejectLoading
            ? Center(child: CircularProgressIndicator())
            : statusText.isNotEmpty
            ? Text(statusText)
            : _actionButtons(context);
      },
    );
  }

  Row _actionButtons(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        AppButton(
          label: 'Reject',
          isOutlined: true,
          onTap: () {
            context.read<PostBindCubit>().rejectPostBindRequest(
              postId: widget.args.postId,
              bindedPostId: widget.args.bindedPostId,
            );
            context.read<NotificationCubit>().updateNotificationBody(
              widget.args.notificationId,
              'Rejected post bind request!',
            );
          },
        ),
        const SizedBox(width: 8),
        AppButton(
          label: 'Accept',
          onTap: () {
            if (post != null) {
              context.read<PostBindCubit>().acceptPostBindRequest(post: post!, bindedPostId: widget.args.bindedPostId);
            }
            context.read<NotificationCubit>().updateNotificationBody(
              widget.args.notificationId,
              'Accepted post bind request!',
            );
          },
        ),
      ],
    );
  }
}
