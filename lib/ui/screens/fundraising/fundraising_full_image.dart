import 'package:bf_azim/ui/widgets/bars/top_bar.dart';
import 'package:bf_azim/ui/widgets/pageview/image_page_view.dart';
import 'package:bf_azim/utils/colors.dart';
import 'package:flutter/material.dart';

class FundraisingFullImage extends StatelessWidget {
  final List<String> imagePaths;
  final bool notList;
  const FundraisingFullImage({super.key, required this.imagePaths, required this.notList});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.blackColor,

      body: SafeArea(
        child: Column(
          children: [
            TopBar(label: 'Фото'),
            Expanded(
              child: Center(
                child: ImagePageView(imagePaths: imagePaths, notList: notList),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
