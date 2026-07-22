part of '../quran.dart';

class QuranPages extends StatelessWidget {
  QuranPages({super.key});
  final quranCtrl = QuranController.instance;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: GetBuilder<QuranController>(
        id: 'backgroundColor',
        builder: (quranCtrl) {
          return Container(
            height: Get.height,
            color: quranCtrl.backgroundColor,
            child: TextBuild(),
          );
        },
      ),
    );
  }
}
