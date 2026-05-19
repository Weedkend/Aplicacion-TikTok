import 'package:flutter/material.dart';
import 'package:tectok/domain/entites/video_post.dart';
import 'package:tectok/infraestructure/models/local_video__model.dart';
import 'package:tectok/shared/data/local_video_post.dart';


class DiscoverProvider extends ChangeNotifier {
  bool initialLoading = true;
  List<VideoPost> videos = [];


  Future<void> loadNextPage() async {
    // await Future.delayed( const Duration(seconds: 2) );
    final List<VideoPost> newVideos = videoPosts.map((video) => LocalVideoModel.fromJson(video).toVideoPostEntity())
        .toList();
    videos.addAll(newVideos);
    initialLoading = false;
    notifyListeners();
  }
}