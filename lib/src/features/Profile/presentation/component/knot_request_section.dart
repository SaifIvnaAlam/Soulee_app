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
      builder: (context, ss) {
        return AnimatedSwitcher(
          duration: Durations.long1,
          transitionBuilder: (Widget child, Animation<double> animation) {
            return FadeTransition(opacity: animation, child: child);
          },
          child: ss.when(
            initial: () => _knotBtn(context),
            loading: () => _buildLoader(),
            success: () => _buildKnotAlreadySent('Knot request sent already'),
            checkingKnot: () => SizedBox(),
            hasRequestedKnot: () => _buildKnotAlreadySent('Knot request sent already'),
            hasIncomingKnot: () => _buildKnotAlreadySent('Incoming knot request'),
            error: (_) => _knotBtn(context),
          ),
        );
      },
    );
  }

  ElevatedButton _knotBtn(BuildContext context) {
    return ElevatedButton(
      onPressed: () {
        context.read<KnotCubit>().sendKnotRequest(widget.requestedUser);
      },
      style: ElevatedButton.styleFrom(
        elevation: 0,
        backgroundColor: AppColors.primaryColor,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(100)),
      ),
      child: Text('Send Custom Knot Request', style: AppTextStyles.buttonText),
    );
  }

  Widget _buildKnotAlreadySent(String text) {
    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        color: AppColors.primaryColor.withValues(alpha: 0.15),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
        child: Text(
          text,
          style: AppTextStyles.primaryColorTitleStyle.copyWith(fontSize: 16),
          textAlign: TextAlign.center,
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
