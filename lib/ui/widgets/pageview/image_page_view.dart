import 'package:bf_azim/bloc/pageview/pageview_image_cubit.dart';
import 'package:bf_azim/ui/screens/fundraising/fundraising_full_image.dart';
import 'package:bf_azim/ui/widgets/adaptive_loading_indicator.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ImagePageView extends StatefulWidget {
  final List<String> imagePaths;
  final bool notList;

  const ImagePageView({super.key, required this.imagePaths, required this.notList});

  @override
  State<ImagePageView> createState() => ImagePageViewState();
}

class ImagePageViewState extends State<ImagePageView> {
  late PageController _pageController;

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: widget.notList == true
          ? () => Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => FundraisingFullImage(imagePaths: widget.imagePaths, notList: widget.notList),
              ),
            )
          : null,
      child: SizedBox(
        height: 269.h,
        width: double.infinity,
        child: PageView.builder(
          itemCount: widget.imagePaths.length,
          controller: _pageController,
          onPageChanged: (index) {
            context.read<PageviewImageCubit>().changePage(index);
          },
          itemBuilder: (context, index) {
            return Image.network(
              widget.imagePaths[index],
              fit: BoxFit.cover,
              loadingBuilder: (context, child, loadingProgress) {
                if (loadingProgress == null) return child;
                return Container(
                  color: Colors.grey[200],
                  child: Center(
                    child: AdaptiveLoadingIndicator(
                      value: loadingProgress.expectedTotalBytes != null
                          ? loadingProgress.cumulativeBytesLoaded / loadingProgress.expectedTotalBytes!
                          : null,
                    ),
                  ),
                );
              },
              errorBuilder: (context, error, stackTrace) => Container(
                color: Colors.grey[300],
                child: const Center(child: Icon(Icons.error)),
              ),
            );
          },
        ),
      ),
    );
  }
}
