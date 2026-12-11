import 'package:PiliPlus/common/widgets/flutter/refresh_indicator.dart';
import 'package:PiliPlus/common/widgets/scaffold/simple_scaffold.dart';
import 'package:PiliPlus/common/widgets/view_safe_area.dart';
import 'package:PiliPlus/http/loading_state.dart';
import 'package:PiliPlus/models_new/match/match_info/contest.dart';
import 'package:PiliPlus/pages/match_info/controller.dart';
import 'package:PiliPlus/pages/match_info/widgets/match_info_item.dart';
import 'package:PiliPlus/utils/extension/get_ext.dart';
import 'package:PiliPlus/utils/extension/widget_ext.dart';
import 'package:get/get.dart';
import 'package:material_ui/material_ui.dart';

class MatchInfoPage extends StatefulWidget {
  const MatchInfoPage({super.key});

  @override
  State<MatchInfoPage> createState() => _MatchInfoPageState();
}

class _MatchInfoPageState extends State<MatchInfoPage> {
  final MatchInfoController controller = Get.putOrFind(
    MatchInfoController.new,
    tag: Get.parameters['cid']!,
  );

  @override
  Widget build(BuildContext context) {
    return SimpleScaffold(
      appBar: AppBar(title: const Text('比赛详情')),
      body: ViewSafeArea(
        child: refreshIndicator(
          onRefresh: controller.onRefresh,
          child: CustomScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            slivers: [
              Obx(() => _buildInfo(controller.infoState.value)),
            ],
          ),
        ),
      ).constraintWidth(),
    );
  }

  Widget _buildInfo(LoadingState<MatchContest?> infoState) {
    if (infoState case Success(:final response?)) {
      try {
        return SliverToBoxAdapter(
          child: Padding(
            padding: const .symmetric(vertical: 10),
            child: MatchInfoItem(contest: response),
          ),
        );
      } catch (_) {
        return const SliverToBoxAdapter();
      }
    }
    return const SliverToBoxAdapter();
  }
}
