import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:soulee/src/core/utility/app_button.dart';
import 'package:soulee/src/core/utility/app_colors.dart';
import 'package:soulee/src/features/auth/presentation/components/app_app_bar.dart';
import 'package:soulee/src/features/knot/application/knots_list_cubit/knots_list_cubit.dart';
import 'package:soulee/src/features/knot/domain/knot_model.dart';

class KnotsListPage extends StatefulWidget {
  static const String route = 'knots_list_page';
  const KnotsListPage({super.key});

  @override
  State<KnotsListPage> createState() => _KnotsListPageState();
}

class _KnotsListPageState extends State<KnotsListPage> {
  List<KnotModel> knots = [];
  List<KnotModel> requestedKnots = [];
  List<KnotModel> incomingKnots = [];

  List<KnotModel> activeKnotsOnUI = [];
  updateknotsListUI(List<KnotModel> list) {
    setState(() {
      activeKnotsOnUI = list;
      isLoading = false;
    });
  }

  bool isLoading = true;

  @override
  void initState() {
    context.read<KnotsListCubit>().fetchKnots();
    context.read<KnotsListCubit>().fetchRequestedKnots();
    context.read<KnotsListCubit>().fetchIncomingKnots();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppAppBar(title: 'Knots List'),
      body: BlocConsumer<KnotsListCubit, KnotsListState>(
        listener: (context, state) {
          state.mapOrNull(
            knotsLoaded: (val) {
              knots = val.knots;
              updateknotsListUI(knots);
            },
            requestedKnotsLoaded: (val) {
              requestedKnots = val.knots;
            },
            incomingKnotsLoaded: (val) {
              incomingKnots = val.knots;
            },
          );
        },
        builder: (context, state) {
          if (isLoading) {
            return Center(child: CircularProgressIndicator());
          }

          return Column(
            spacing: 12,
            children: [
              Row(
                spacing: 12,
                children: [
                  AppButton(
                    onTap: () => updateknotsListUI(knots),
                    label: 'Knots',
                    isOutlined: activeKnotsOnUI != knots,
                  ),
                  AppButton(
                    onTap: () => updateknotsListUI(requestedKnots),
                    label: 'Requested',
                    isOutlined: activeKnotsOnUI != requestedKnots,
                  ),
                  AppButton(
                    onTap: () => updateknotsListUI(incomingKnots),
                    label: 'Incoming',
                    isOutlined: activeKnotsOnUI != incomingKnots,
                  ),
                ],
              ),
              Visibility(
                visible: activeKnotsOnUI.isNotEmpty,
                replacement: _emptyWarning(),
                child: Expanded(
                  child: ListView.builder(
                    itemCount: activeKnotsOnUI.length,
                    itemBuilder: (context, i) {
                      var knot = activeKnotsOnUI[i];
                      return Text(knot.name);
                    },
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Column _emptyWarning() {
    return Column(
      children: [
        Icon(Icons.info_outline, size: 42, color: AppColors.primaryColor.withValues(alpha: 0.33)),
        Text('Empty!'),
      ],
    );
  }
}
