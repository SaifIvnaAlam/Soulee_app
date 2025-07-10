import 'dart:io';
import 'package:soulee/src/core/router/app_router_imports.dart';
import 'package:soulee/src/features/feed/domain/models/posted_by.dart';

abstract class IMemoriesRepository {
  Future<List<Post>> fetchMemories();
  Future<Post?> createMemory({
    required PostedBy postedBy,
    String? caption,
    required List<File> attachments,
    List<String>? tags,
    required PostPrivacy privacy,
    required int timePeriodInHour,
  });
}
