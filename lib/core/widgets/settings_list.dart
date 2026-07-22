import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

import '/core/widgets/title_widget.dart';
import '/presentation/controllers/theme_controller.dart';
import '../../presentation/controllers/general/general_controller.dart';
import '../../presentation/screens/quran_page/quran.dart';
import '../utils/helpers/app_text_styles.dart';
import 'mushaf_settings.dart';

class SettingsList extends StatelessWidget {
  SettingsList({
    super.key,
  });
  final generalCtrl = GeneralController.instance;
  final quranCtrl = QuranController.instance;

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);

    return GetBuilder<ThemeController>(
      builder: (_) {
        return Container(
          height: size.height,
          width: size.width,
          margin: const EdgeInsets.symmetric(horizontal: 8.0),
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.primaryContainer,
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(8),
              topRight: Radius.circular(8),
            ),
          ),
          child: ListView(
            children: [
              const Gap(16),
              TitleWidget(
                title: 'الإعدادات',
                textStyle: AppTextStyles.titleLarge(),
                containerColor: context.theme.primaryColorLight,
              ),
              const Gap(24),
              MushafSettings(),
              const Gap(24),
              Divider(
                thickness: 1.0,
                height: 1.0,
                endIndent: 32.0,
                indent: 32.0,
                color: Theme.of(
                  context,
                ).primaryColorLight.withValues(alpha: .5),
              ),
            ],
          ),
        );
      },
    );
  }
}
