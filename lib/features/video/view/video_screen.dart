import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:trogon_learning/core/constants/app_constants.dart';
import 'package:trogon_learning/core/extension/common.dart';
import 'package:trogon_learning/core/theme/app_color_scheme.dart';
import 'package:trogon_learning/features/video/view/widgets/course_video_player.dart';

import '../controller/video_controller.dart';
import '../model/video_item.dart';
import 'widgets/vertical_stepper_item.dart';

class VideoScreen extends GetView<VideoController> {
  const VideoScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(leading: Icon(Icons.arrow_back_ios_new_outlined)),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        if (controller.errorMsg.isNotEmpty) {
          return Center(child: Text(controller.errorMsg.value));
        }

        final data = controller.videoData.value;
        if (data == null) {
          return const Center(child: Text('No videos'));
        }

        return Container(
          decoration: BoxDecoration(
            gradient: AppColorScheme.videoPlayerGradient,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CourseVideoPlayer(videoUrl: data.videos.first.videoUrl),
              ColoredBox(
                color: context.onPrimary,
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppConsts.pSide,
                    vertical: 15,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        spacing: 5,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            data.videos.first.title,
                            style: context.bodyLarge?.copyWith(
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          Text(
                            data.videos.first.description,
                            style: context.bodySmall?.copyWith(
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ],
                      ),
                      Container(
                        height: 50,
                        width: 50,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(50),
                          border: Border.all(
                            width: 3,
                            color: Color(0xffEAEBF4),
                          ),
                        ),
                        child: Center(
                          child: Icon(
                            Icons.download,
                            color: context.secondary,
                            grade: -25,
                            weight: 100,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              Padding(
                padding: const EdgeInsets.only(
                  top: AppConsts.pSide,
                  left: AppConsts.pSide,
                  right: AppConsts.pSide,
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.max,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      data.title,
                      style: context.titleSmall?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 20),
                    ListView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: data.videos.length,
                      itemBuilder: (context, index) {
                        final video = data.videos[index];

                        return Padding(
                          padding: const EdgeInsets.only(bottom: 16),
                          child: VerticalStepperItem(
                            isFirst: index == 0,
                            isLast: index == data.videos.length - 1,
                            isCompleted: video.status == 'completed',
                            child: _VideoStepperContent(video: video),
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      }),
    );
  }
}

class _VideoStepperContent extends StatelessWidget {
  final VideoItem video;

  const _VideoStepperContent({required this.video});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                video.title,
                style: Theme.of(
                  context,
                ).textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 4),
              Text(
                video.description,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: Theme.of(context).textTheme.bodySmall,
              ),
            ],
          ),
        ),

        if (!video.isLocked)
          const Icon(Icons.play_circle_fill, size: 24)
        else
          const Icon(Icons.lock, size: 20),
      ],
    );
  }
}
