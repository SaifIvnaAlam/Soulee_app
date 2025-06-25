import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:soulee/src/core/helpers/helpers.dart';
import 'package:soulee/src/core/router/app_router_imports.dart';
import 'package:soulee/src/features/Profile/application/profile_search_cubit/profile_search_cubit.dart';
import 'package:soulee/src/features/feed/application/posts_cubit.dart';
import 'package:soulee/src/features/feed/infrastructure/feed_repository.dart';
import 'package:soulee/src/features/feed/presentation/components/app_image_viewer.dart';

class PostedByInfo extends StatefulWidget {
  const PostedByInfo({super.key, required this.post, this.size = 44});

  final Post post;
  final double size;

  @override
  State<PostedByInfo> createState() => _PostedByInfoState();
}

class _PostedByInfoState extends State<PostedByInfo> {
  bool _isLoadingUser = false;
  _setLoadingUser(bool val) => setState(() => _isLoadingUser = val);

  _getUser() async {
    _setLoadingUser(true);
    await context.read<ProfileSearchCubit>().getSearchUserInfo(widget.post.postedBy.id);
    _setLoadingUser(false);
  }

  _updatePostedByInfo({required String name, required String imageUrl}) {
    final postedByInfo = widget.post.postedBy;
    if (name != postedByInfo.name || imageUrl != postedByInfo.imageUrl) {
      FeedRepository().updatePostedByInfo(postId: widget.post.id, newName: name, newImageUrl: imageUrl);
    }
    context.read<PostsCubit>().updatePost(
      widget.post.copyWith(postedBy: widget.post.postedBy.copyWith(name: name, imageUrl: imageUrl)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<ProfileSearchCubit, ProfileSearchState>(
      listenWhen: (previous, current) {
        // Only listen if the state is 'loaded' and the user ID in the state
        // matches the user ID of the post in this specific widget.
        return current.mapOrNull(loaded: (loadedState) => loadedState.user.uuid == widget.post.postedBy.id) ??
            false; // For other states (loading, error), don't trigger a rebuild just for this check.
      },
      listener: (context, state) {
        state.map(
          loading: (_) => _setLoadingUser(true),
          error: (_) => _setLoadingUser(false),
          loaded: (value) {
            _setLoadingUser(false);
            switch (value.user.userType) {
              case UserType.individual:
                context.pushNamed(
                  IndividualProfilePage.route,
                  extra: (
                    user: value.user,
                    individual: value.individualProfile,
                    business: value.businessProfile,
                    professional: value.professionalProfile,
                    contentCreator: value.contentCreatorProfile,
                  ),
                );
                break;
              case UserType.business:
                context.pushNamed(
                  BusinessProfilePage.route,
                  extra: (user: value.user, business: value.businessProfile),
                );
                break;
              case UserType.contentCreator:
                context.pushNamed(
                  ContentCreatorProfilePage.route,
                  extra: (user: value.user, contentCreator: value.contentCreatorProfile),
                );
                break;
              case UserType.professional:
                context.pushNamed(
                  ProfessionalProfilePage.route,
                  extra: (user: value.user, professional: value.professionalProfile),
                );
                break;
            }
            _updatePostedByInfo(name: value.user.name, imageUrl: value.user.imageUrl);
          },
        );
      },
      child: Row(
        spacing: 15,
        children: [
          GestureDetector(
            onTap: _getUser,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(99),
              child: AppImageViewer(
                widget.post.postedBy.imageUrl,
                height: widget.size,
                width: widget.size,
                placeholderWidget: Image.asset('assets/icons/boy_placeholder.png'),
                errorWidget: Image.asset('assets/icons/boy_placeholder.png'),
              ),
            ),
          ),
          // ? CircleAvatar(backgroundImage: CachedNetworkImageProvider(post.postedBy.imageUrl), minRadius: 30)
          // : CircleAvatar(minRadius: 30, child: Icon(Icons.person, size: 30)),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 5,
            children: [
              Row(
                spacing: 6,
                children: [
                  GestureDetector(
                    onTap: _getUser,
                    child: Text(widget.post.postedBy.name, style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
                  ),
                  if (_isLoadingUser) SizedBox.square(dimension: 14, child: CircularProgressIndicator(strokeWidth: 2)),
                ],
              ),
              Row(
                spacing: 4,
                children: [
                  SvgPicture.asset('assets/icons/clock.svg'),
                  Text(Helpers.getTimeAgo(widget.post.postedAt)),
                  SizedBox(width: 4),
                  //TODO post audience dynamic
                  Icon(Icons.public, color: Colors.black54, size: 18),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}
