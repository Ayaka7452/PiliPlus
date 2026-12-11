import 'package:PiliPlus/common/widgets/custom_icon.dart';
import 'package:PiliPlus/models/common/enum_with_label.dart';
import 'package:PiliPlus/pages/common/dyn/common_dyn_controller.dart';
import 'package:PiliPlus/pages/common/fab_mixin.dart';
import 'package:PiliPlus/utils/storage.dart';
import 'package:PiliPlus/utils/storage_key.dart';
import 'package:PiliPlus/utils/extension/num_ext.dart';
import 'package:PiliPlus/utils/extension/size_ext.dart';
import 'package:get/get.dart';
import 'package:material_ui/material_ui.dart';

enum DynType implements EnumWithLabel {
  repost('转发'),
  like('赞');

  @override
  final String label;
  const DynType(this.label);
}

abstract class CommonDynPageState<T extends StatefulWidget> extends State<T>
    with
        SingleTickerProviderStateMixin<T>,
        BaseFabMixin<T>,
        FabMixin<T>,
        CommonDynPageMixin<T> {}

abstract class CommonDynPageMultiState<T extends StatefulWidget>
    extends State<T>
    with
        TickerProviderStateMixin<T>,
        BaseFabMixin<T>,
        FabMixin<T>,
        CommonDynPageMixin<T> {}

mixin CommonDynPageMixin<T extends StatefulWidget>
    on State<T>, TickerProvider, BaseFabMixin<T>, FabMixin<T> {
  @override
  CommonDynController get controller;

  late ThemeData theme;
  @override
  ColorScheme get colorScheme => theme.colorScheme;
  late bool isPortrait;
  late double maxWidth;
  late double maxHeight;
  late EdgeInsets padding;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final size = MediaQuery.sizeOf(context);
    theme = Theme.of(context);
    maxWidth = size.width;
    maxHeight = size.height;
    isPortrait = size.isPortrait;
    padding = MediaQuery.viewPaddingOf(context);
  }

  @override
  bool onNotification(UserScrollNotification notification) {
    if (notification.metrics.axisDirection == .down) {
      return super.onNotification(notification);
    }
    return false;
  }

  Widget ratioWidget(double maxWidth) => IconButton(
    tooltip: '页面比例调节',
    onPressed: () => showDialog(
      context: context,
      builder: (context) => Align(
        alignment: Alignment.topRight,
        child: Container(
          margin: const EdgeInsets.only(top: 56, right: 16),
          width: maxWidth / 4,
          height: 32,
          child: Builder(
            builder: (context) => Slider(
              min: 1,
              max: 100,
              value: controller.ratio.first,
              onChanged: (value) {
                if (value >= 10 && value <= 90) {
                  value = value.toPrecision(2);
                  controller.ratio
                    ..[0] = value
                    ..[1] = 100 - value;

                  (context as Element).markNeedsBuild();
                  setState(() {});
                }
              },
              onChangeEnd: (_) => GStorage.setting.put(
                SettingBoxKey.dynamicDetailRatio,
                controller.ratio,
              ),
            ),
          ),
        ),
      ),
    ),
    icon: const Icon(CustomIcons.splitscreen_rotate_90, size: 19),
  );

  FloatingActionButtonLocation get floatingActionButtonLocation =>
      controller.showDynActionBar
      ? const ActionBarLocation()
      : const NoBottomPaddingFabLocation();
}
