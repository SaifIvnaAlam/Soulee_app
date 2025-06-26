import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:soulee/src/core/router/app_router_imports.dart';
import 'package:soulee/src/core/utility/app_colors.dart';
import 'package:soulee/src/core/utility/app_text_style.dart';
import 'package:soulee/src/features/knot/application/knot_cubit.dart';

class KnotRequestSection extends StatefulWidget {
  const KnotRequestSection({super.key, required this.requestedUser});

  final Userx requestedUser;

  @override
  State<KnotRequestSection> createState() => _KnotRequestSectionState();
}

class _KnotRequestSectionState extends State<KnotRequestSection> {
  @override
  void initState() {
    context.read<KnotCubit>().checkKnotRequest(widget.requestedUser.uuid);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<KnotCubit, KnotState>(
      builder: (context, state) {
        return AnimatedSwitcher(
          duration: Durations.long1,
          transitionBuilder: (Widget child, Animation<double> animation) {
            return FadeTransition(opacity: animation, child: child);
          },
          child: state.when(
            initial: () => _sendCustomKnotBtn(),
            loading: () => _buildLoader(),
            success: () => _buildKnotAlreadySent(isIncomingKnotRequest: false),
            checkingKnot: () => SizedBox(),
            hasRequestedKnot: () => _buildKnotAlreadySent(isIncomingKnotRequest: false),
            hasIncomingKnot: () => _buildKnotAlreadySent(isIncomingKnotRequest: true),
            isKnotted: () => _buildAlreadyKnotted(),
            cancaledRequest: () => _sendCustomKnotBtn(),
            rejectedRequest: () => _sendCustomKnotBtn(),
            accepetedRequest: () => _buildAlreadyKnotted(),
            error: (_) => _sendCustomKnotBtn(),
          ),
        );
      },
    );
  }

  Widget _sendCustomKnotBtn() {
    return _knotBtn(
      onTap: () {
        context.read<KnotCubit>().sendKnotRequest(widget.requestedUser);
      },
    );
  }

  ElevatedButton _knotBtn({
    required VoidCallback onTap,
    String label = 'Send Custom Knot Request',
    bool isOutlined = false,
  }) {
    return ElevatedButton(
      onPressed: onTap,
      style: ElevatedButton.styleFrom(
        elevation: 0,
        backgroundColor: isOutlined ? Colors.white : AppColors.primaryColor,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(100),
          side: BorderSide(color: AppColors.primaryColor, width: 2),
        ),
      ),
      child: Text(
        label,
        style: AppTextStyles.buttonText.copyWith(color: isOutlined ? AppColors.primaryColor : Colors.white),
      ),
    );
  }

  Widget _buildKnotAlreadySent({required bool isIncomingKnotRequest}) {
    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        color: AppColors.primaryColor.withValues(alpha: 0.15),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
        child: Column(
          spacing: 8,
          children: [
            Text(
              isIncomingKnotRequest ? 'Incoming knot request' : 'Knot request sent already',
              style: AppTextStyles.primaryColorTitleStyle.copyWith(fontSize: 16),
              textAlign: TextAlign.center,
            ),
            Row(
              spacing: 12,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _knotBtn(
                  onTap: () {
                    if (isIncomingKnotRequest)
                      context.read<KnotCubit>().rejectKnotRequest(widget.requestedUser);
                    else
                      context.read<KnotCubit>().cancelKnotRequest(widget.requestedUser);
                  },
                  label: isIncomingKnotRequest ? 'Reject' : 'Cancel',
                  isOutlined: true,
                ),
                if (isIncomingKnotRequest)
                  _knotBtn(
                    onTap: () {
                      context.read<KnotCubit>().acceptKnotRequest(widget.requestedUser);
                    },
                    label: 'Accept',
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAlreadyKnotted() {
    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        color: AppColors.primaryColor.withValues(alpha: 0.15),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
        child: Column(
          spacing: 8,
          children: [
            Row(
              spacing: 12,
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.diversity_1_outlined, color: AppColors.primaryColor, size: 26),
                Text(
                  'Knotted',
                  style: AppTextStyles.primaryColorTitleStyle.copyWith(fontSize: 16),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  ElevatedButton _buildLoader() {
    return ElevatedButton(
      onPressed: null,
      style: ElevatedButton.styleFrom(
        elevation: 0,
        backgroundColor: AppColors.primaryColor,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(100)),
      ),
      child: SizedBox(
        width: 24,
        height: 24,
        child: CircularProgressIndicator(strokeWidth: 2, valueColor: AlwaysStoppedAnimation<Color>(Colors.white)),
      ),
    );
  }
}
