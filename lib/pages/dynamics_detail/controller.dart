import 'package:PiliPlus/http/dynamics.dart';
import 'package:PiliPlus/http/loading_state.dart';
import 'package:PiliPlus/models/dynamics/result.dart';
import 'package:PiliPlus/models_new/dynamic/dyn_mention/item.dart';
import 'package:PiliPlus/pages/common/dyn/common_dyn_controller.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:get/get.dart';

class DynamicDetailController extends CommonDynController {
  DynamicDetailController({this.count = -1});

  final int count;
  late DynamicItemModel dynItem;

  @override
  void onInit() {
    super.onInit();
    dynItem = Get.arguments['item'] as DynamicItemModel;
  }

  @override
  MentionItem? get mentionItem => dynItem.modules.moduleAuthor?.mentionItem;

  Future<LoadingState> onSetPubSetting(bool isPrivate, Object dynId) async {
    final res = await DynamicsHttp.dynPrivatePubSetting(
      dynId: dynId,
      action: isPrivate ? 'public_pub' : 'private_pub',
    );
    if (res.isSuccess) {
      dynItem.modules.moduleAuthor?.badgeText = isPrivate ? null : '仅自己可见';
      SmartDialog.showToast('设置成功');
    } else {
      res.toast();
    }
    return res;
  }
}
