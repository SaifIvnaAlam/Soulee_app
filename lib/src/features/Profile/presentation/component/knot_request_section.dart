import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:soulee/src/core/router/app_router_imports.dart';
import 'package:soulee/src/core/utility/app_colors.dart';
import 'package:soulee/src/core/utility/app_text_style.dart';
import 'package:soulee/src/features/knot/application/knot_cubit.dart';
import 'package:soulee/src/features/knot/infrustructure/knot_repository.dart';

class KnotRequestSection extends StatefulWidget {
  const KnotRequestSection({super.key, required this.requestedUser});

  final Userx requestedUser;

  @override
  State<KnotRequestSection> createState() => _KnotRequestSectionState();
}

class _KnotRequestSectionState extends State<KnotRequestSection> {
  bool _isLoading = false;
  _setLoading(bool val) => setState(() => _isLoading = val);

  bool _isSentKnot = false;
  _setIsSentKnot(bool val) => setState(() => _isSentKnot = val);

  bool _isRequested = false;
  bool _isIncoming = false;

  bool isLoadingKnot = true;

  _checkPendingKnotRequest() async {
    _isRequested = await KnotRepository().hasRequestedKnots(widget.requestedUser.uuid);
    _isIncoming = await KnotRepository().hasIncomingKnots(widget.requestedUser.uuid);
    isLoadingKnot = false;
    setState(() {});
  }

  @override
  void initState() {
    _checkPendingKnotRequest();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => KnotCubit(),
      child: BlocConsumer<KnotCubit, KnotState>(
        listener: (context, state) {
          state.map(
            initial: (_) {},
            loading: (_) {
              _setLoading(true);
            },
            success: (_) {
              _setLoading(false);
              _setIsSentKnot(true);
            },
            error: (_) {
              _setLoading(false);
            },
          );
        },
        builder: (context, state) {
          return Padding(
            padding: const EdgeInsets.symmetric(vertical: 16),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              spacing: 10,
              children: [
                // tabButton('Increase Compatibility', isActive: true, onTap: () {}),
                SizedBox(
                  width: 280,
                  child:
                      isLoadingKnot
                          ? ElevatedButton(
                            onPressed: null,
                            style: ElevatedButton.styleFrom(
                              elevation: 0,
                              backgroundColor: const Color(0xFFFF675C),
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(100)),
                            ),
                            child: _buildLoader(),
                          )
                          : (_isSentKnot || _isRequested || _isIncoming)
                          ? _buildKnotAlreadySent()
                          : ElevatedButton(
                            onPressed:
                                _isLoading
                                    ? null
                                    : () {
                                      context.read<KnotCubit>().sendKnotRequest(widget.requestedUser);
                                    },
                            style: ElevatedButton.styleFrom(
                              elevation: 0,
                              backgroundColor: const Color(0xFFFF675C),
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(100)),
                            ),
                            child:
                                _isLoading
                                    ? _buildLoader()
                                    : Text('Send Custom Knot Request', style: AppTextStyles.buttonText),
                          ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildKnotAlreadySent() {
    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        color: AppColors.primaryColor.withValues(alpha: 0.15),
      ),
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Text(
          'Knot request sent already',
          style: AppTextStyles.primaryColorTitleStyle.copyWith(fontSize: 16),
          textAlign: TextAlign.center,
        ),
      ),
    );
  }

  SizedBox _buildLoader() {
    return const SizedBox(
      width: 24,
      height: 24,
      child: CircularProgressIndicator(strokeWidth: 2, valueColor: AlwaysStoppedAnimation<Color>(Colors.white)),
    );
  }
}
