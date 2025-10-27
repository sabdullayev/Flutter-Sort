import 'package:flutter/material.dart';
import 'Classes.dart';

class ControlButtonsPanel extends StatelessWidget {
  const ControlButtonsPanel({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Row(
      children: const [
        Expanded(
          child: CustomButton(
            title: TestAppStrings.editBtnLbl,
            background: TestAppColors.accent,
          ),
        ),
        SizedBox(width: 10),
        Expanded(
          child: CustomButton(
            title: TestAppStrings.logoutBtnLbl,
            background: TestAppColors.secondary,
          ),
        ),
      ],
    );
  }
}

class CustomButton extends StatelessWidget {
  final Color? background;
  final String title;

  const CustomButton({required this.title, this.background, Key? key})
    : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(20),
      ),
      alignment: Alignment.center,
      child: Text(title, style: const TextStyle(color: TestAppColors.text)),
    );
  }
}


class MainCategoriesPanel extends StatelessWidget {
  const MainCategoriesPanel({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          children: const [
            Expanded(
              child: CustomCard(
                title: TestAppStrings.categoryFriendsLbl,
                icon: Icons.people,
                iconColor: TestAppColors.friends,
                background: TestAppColors.secondary,
                count: 24,
              ),
            ),
            SizedBox(width: 10),
            Expanded(
              child: CustomCard(
                title: TestAppStrings.categoryMusicLbl,
                iconColor: TestAppColors.music,
                icon: Icons.music_note,
                background: TestAppColors.secondary,
                count: 777,
              ),
            ),
          ],
        ),
        const SizedBox(height: 10),
        Row(
          children: const [
            Expanded(
              child: CustomCard(
                title: TestAppStrings.categoryVideoLbl,
                iconColor: TestAppColors.video,
                icon: Icons.video_library,
                background: TestAppColors.secondary,
                count: 4,
              ),
            ),
            SizedBox(width: 10),
            Expanded(
              child: CustomCard(
                title: TestAppStrings.categoryChatLbl,
                icon: Icons.message,
                iconColor: TestAppColors.chat,
                background: TestAppColors.secondary,
                count: 45,
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class CustomCard extends StatelessWidget {
  final Color? background;
  final String title;
  final IconData icon;
  final Color iconColor;
  final int count;

  const CustomCard({
    required this.title,
    required this.icon,
    required this.count,
    required this.iconColor,
    this.background,
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(20),
      ),
      alignment: Alignment.centerLeft,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: iconColor),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              '$title($count)',
              softWrap: false,
              overflow: TextOverflow.fade,
              style: const TextStyle(
                color: TestAppColors.secondaryText,
                fontSize: 15,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
