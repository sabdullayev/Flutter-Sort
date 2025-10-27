import 'package:flutter/material.dart';
import 'Classes.dart';
import 'buttons.dart';
import 'Header.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: TestScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class TestScreen extends StatelessWidget {
  const TestScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        title: const Text(
          TestAppStrings.appBar,
          style: TextStyle(color: TestAppColors.text),
        ),
        backgroundColor: TestAppColors.background,
        leading: const Icon(Icons.arrow_back, color: TestAppColors.accent),
        centerTitle: true,
      ),
      backgroundColor: TestAppColors.background,
      body: SingleChildScrollView(
        child: Column(
          children: const [
            SizedBox(height: 10),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.0),
              child: MainPersonalDataSection(
                imgPath: TestAppMocks.avatarPath,
                name: TestAppMocks.name,
                status: TestAppMocks.status,
              ),
            ),
            SizedBox(height: 20),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.0),
              child: ControlButtonsPanel(),
            ),
            SizedBox(height: 20),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.0),
              child: MainCategoriesPanel(),
            ),
            SizedBox(height: 20),
            CustomImageSlider(images: TestAppMocks.galleryImages),
            SizedBox(height: 20),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: FeedList(
                items: [
                  FeedItem(
                    avatarPath: TestAppMocks.avatarPath,
                    name: TestAppMocks.name,
                    when: TestAppMocks.feedWhen,
                    content: TestAppMocks.feedContent,
                    contentImgPath: TestAppMocks.feedExamplePath,
                  ),
                  FeedItem(
                    avatarPath: TestAppMocks.avatarPath,
                    name: TestAppMocks.name,
                    when: TestAppMocks.feedWhen,
                    content: TestAppMocks.feedContent,
                    contentImgPath: TestAppMocks.feedExamplePath,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: const CustomNavBar(
        background: TestAppColors.secondary,
      ),
    );
  }
}

class CustomNavBar extends StatelessWidget {
  final Color background;

  const CustomNavBar({required this.background, Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      decoration: BoxDecoration(
        color: background,
        boxShadow: [
          BoxShadow(
            color: TestAppColors.shadow,
            offset: const Offset(0, -2),
            blurRadius: 4,
          ),
        ],
      ),
      child: SafeArea(
        child: Row(
          children: [Icons.search, Icons.home, Icons.settings, Icons.logout]
              .map((e) => Expanded(child: Icon(e, color: TestAppColors.accent)))
              .toList(),
        ),
      ),
    );
  }
}

class CustomCircleAvatar extends StatelessWidget {
  final double radius;
  final bool showIcon;
  final String imgPath;

  const CustomCircleAvatar({
    required this.radius,
    required this.showIcon,
    required this.imgPath,
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SizedBox.square(
      dimension: radius * 2,
      child: Stack(
        children: [
          Container(
            width: radius * 2,
            height: radius * 2,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: TestAppColors.avatarBorder, width: 2.5),
              image: DecorationImage(
                image: NetworkImage(imgPath),
                fit: BoxFit.cover,
              ),
            ),
          ),
          if (showIcon)
            Positioned(
              right: 7,
              bottom: 7,
              child: Container(
                width: 25,
                height: 25,
                decoration: const BoxDecoration(
                  color: TestAppColors.accent,
                  shape: BoxShape.circle,
                ),
                alignment: Alignment.center,
                child: const Icon(
                  Icons.edit,
                  size: 17,
                  color: TestAppColors.text,
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class MainPersonalDataSection extends StatelessWidget {
  final String name;
  final String imgPath;
  final String status;

  const MainPersonalDataSection({
    required this.name,
    required this.imgPath,
    required this.status,
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        CustomCircleAvatar(radius: 70, showIcon: true, imgPath: imgPath),
        const SizedBox(width: 20),
        Expanded(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                name,
                style: const TextStyle(
                  fontSize: 20,
                  color: TestAppColors.text,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 7),
              Text(
                status,
                style: const TextStyle(
                  fontSize: 12,
                  color: TestAppColors.secondaryText,
                  fontWeight: FontWeight.w300,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class CustomImageSlider extends StatelessWidget {
  final List<String> images;

  const CustomImageSlider({required this.images, Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 20),
          child: const Header(TestAppStrings.headerPhotosLbl),
        ),
        const SizedBox(height: 15),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: [
              const SizedBox(width: 20),
              ...images.map(
                (e) => SizedBox(
                  height: 200,
                  width: 200,
                  child: Padding(
                    padding: const EdgeInsets.all(3.0),
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        image: DecorationImage(
                          image: NetworkImage(e),
                          fit: BoxFit.cover,
                        ),
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 30),
            ],
          ),
        ),
      ],
    );
  }
}

class FeedList extends StatelessWidget {
  final List<FeedItem> items;

  const FeedList({required this.items, Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Header(TestAppStrings.headerNewsLbl),
        const SizedBox(height: 15),
        ...items,
      ],
    );
  }
}

class FeedItem extends StatelessWidget {
  final String avatarPath;
  final String name;
  final String when;
  final String content;
  final String contentImgPath;

  const FeedItem({
    required this.avatarPath,
    required this.name,
    required this.when,
    required this.content,
    required this.contentImgPath,
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            CustomCircleAvatar(
              radius: 30,
              showIcon: false,
              imgPath: avatarPath,
            ),
            const SizedBox(width: 15),
            Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(name, style: const TextStyle(color: TestAppColors.accent)),
                const SizedBox(height: 1),
                Text(
                  when,
                  style: const TextStyle(color: TestAppColors.secondaryText),
                ),
              ],
            ),
          ],
        ),
        const SizedBox(height: 10),
        Text(content, style: const TextStyle(color: TestAppColors.text)),
        const SizedBox(height: 10),
        SizedBox(
          width: double.infinity,
          height: 200,
          child: ClipRRect(
            borderRadius: BorderRadius.circular(10), // ← Радиус углов
            child: Image.network(contentImgPath, fit: BoxFit.cover),
          ),
        ),
        const SizedBox(height: 15),
      ],
    );
  }
}
