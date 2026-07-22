import 'package:alheekmahlib_quran/core/utils/constants/extensions/extensions.dart';
import 'package:alheekmahlib_quran/core/utils/constants/svg_constants.dart';
import 'package:alheekmahlib_quran/core/widgets/container_button.dart';
import 'package:alheekmahlib_quran/presentation/screens/quran_page/quran.dart';
import 'package:flexible_sheet/flexible_sheet.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

import 'settings_list.dart';

/// TopBarWidget — مبسّط لميكرو-فرنتند القرآن (بدون HomeScreen/Notifications/Settings).
/// يحافظ على البنية البصرية الأصلية: شريط علوي (شعار + centerChild + زر إعدادات)
/// مع لوحة قابلة للسحب تعرض نتائج البحث.
enum TopBarType { none, search, settings }

class TopBarWidget extends StatelessWidget {
  final bool isHomeChild;
  final Widget? centerChild;
  final bool? isQuranSetting;
  final bool isNotification;
  final void Function()? settingOnTap;
  final bool? isDraggable;
  final Widget? bodyChild;
  final bool? isBackButton;
  final Color? squareColor;
  final FlexibleSheetController tabBarController;
  TopBarWidget({
    super.key,
    required this.isHomeChild,
    this.centerChild,
    this.isQuranSetting,
    required this.isNotification,
    this.settingOnTap,
    this.isDraggable = true,
    this.bodyChild,
    this.isBackButton = false,
    this.squareColor,
    required this.tabBarController,
  });

  final quranCtrl = QuranController.instance;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        return FlexibleSheet(
          maxHeight: context.customOrientation(
            constraints.maxHeight - 150,
            constraints.maxHeight - 70,
          ),
          minHeight: 0,
          initialHeight: 0,
          isDraggable: isDraggable ?? true,
          alignment: context.customOrientation(
            Alignment.topCenter,
            AlignmentDirectional.topEnd,
          ),
          width: context.customOrientation(Get.width, Get.width * 0.5),
          direction: SheetDirection.topToBottom,
          snapBehavior: SheetSnapBehavior.snapToEdge,
          controller: tabBarController,
          onStateChanged: (state) {
            if (!tabBarController.isOpen) {
              quranCtrl.state.topBarType.value = TopBarType.none.name;
            } else {
              quranCtrl.state.isPlayExpanded.value = false;
            }
          },
          handleBuilder: (currentHeight) {
            final isExpanded = currentHeight >= 155;
            return Column(
              children: [
                Stack(
                  children: [
                    Align(
                      alignment: Alignment.topLeft,
                      child: Container(
                        height: 62,
                        width: 62,
                        decoration: BoxDecoration(
                          borderRadius: const BorderRadius.only(
                            bottomRight: Radius.circular(8),
                            bottomLeft: Radius.circular(8),
                          ),
                          color: squareColor ??
                              Theme.of(context).colorScheme.primary,
                        ),
                      ),
                    ),
                    Align(
                      alignment: Alignment.topRight,
                      child: Container(
                        height: 62,
                        width: 62,
                        decoration: BoxDecoration(
                          borderRadius: const BorderRadius.only(
                            bottomRight: Radius.circular(8),
                            bottomLeft: Radius.circular(8),
                          ),
                          color: squareColor ??
                              Theme.of(context).colorScheme.primary,
                        ),
                      ),
                    ),
                    Container(
                      height: 53,
                      width: Get.width,
                      margin: const EdgeInsets.symmetric(horizontal: 8.0),
                      decoration: BoxDecoration(
                        borderRadius: const BorderRadius.only(
                          bottomLeft: Radius.circular(8),
                          bottomRight: Radius.circular(8),
                        ),
                        color: Theme.of(context).colorScheme.primaryContainer,
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Gap(16),
                          Expanded(
                            flex: 12,
                            child: centerChild != null
                                ? centerChild!
                                : SizedBox(width: Get.width),
                          ),
                          Expanded(
                            flex: 2,
                            child: ContainerButton(
                              onPressed: settingOnTap ??
                                  () {
                                    quranCtrl.setTopBarType =
                                        TopBarType.settings;
                                    tabBarController.toggle();
                                    quranCtrl.state.isPlayExpanded.value =
                                        false;
                                  },
                              svgHeight: 35,
                              svgWidth: 35,
                              horizontalMargin: 4.0,
                              verticalMargin: 4.0,
                              backgroundColor: Colors.transparent,
                              svgColor: context.theme.colorScheme.primary,
                              svgWithColorPath: isExpanded
                                  ? SvgPath.svgHomeClose
                                  : SvgPath.svgHomeSetting,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                Container(
                  height: 8,
                  width: 350,
                  margin: const EdgeInsets.symmetric(horizontal: 62.0),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    color: squareColor ?? Theme.of(context).colorScheme.primary,
                  ),
                ),
              ],
            );
          },
          childBuilder: (currentHeight) {
            if (quranCtrl.getTopBarType(TopBarType.search)) {
              return Material(
                elevation: 8,
                color: Colors.transparent,
                child: bodyChild ?? QuranSearch(),
              );
            } else {
              return Material(
                elevation: 8,
                color: Colors.transparent,
                child: SettingsList(),
              );
            }
          },
        );
      },
    );
  }
}
