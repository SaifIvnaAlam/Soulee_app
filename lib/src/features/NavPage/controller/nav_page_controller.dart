import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_callkit_incoming/entities/call_event.dart';
import 'package:flutter_callkit_incoming/flutter_callkit_incoming.dart';
import 'package:get/get.dart';
import 'package:soulee/src/core/router/app_router_imports.dart';
import 'package:soulee/src/core/router/router_config.dart';

class NavPageController extends GetxController {
  RxInt pageIndex = 0.obs;
  //TODO: Implement NavPageController

  final count = 0.obs;
  @override
  void onInit() {
    super.onInit();
    log("Nav init=======");
    _setupCallKitEvents();
  }

  @override
  void onReady() {
    super.onReady();
  }

  @override
  void onClose() {
    super.onClose();
  }

  void increment() => count.value++;

  void _setupCallKitEvents() {
    FlutterCallkitIncoming.onEvent.listen((event) {
      final eventName = event?.event;

      if (eventName == Event.actionCallAccept) {
        final body = event?.body;

        final callId = body['id'] as String;
        final callerName = body['extra']?['callerName'] as String? ?? '';
        final callerImage = body['extra']?['callerImage'] as String? ?? '';
        final isCaller = (body['extra']?['isCaller'] ?? 'true').toLowerCase() == 'true';
        final isVideoCall = (body['extra']?['isVideoCall'] ?? false) == true;
        final localId = body['extra']?['callerId'] as String? ?? '';
        final remoteId = body['extra']?['receiverId'] as String? ?? '';

        final callRecord = (
          name: callerName,
          imageUrl: callerImage,
          callId: callId,
          isCaller: isCaller,
          isVideoCall: isVideoCall,
          localId: localId,
          remoteId: remoteId,
        );

        // You can pass any relevant data in extra, for example, the entire event.body:

        WidgetsBinding.instance.addPostFrameCallback((_) {
          NavigationService.instance.pushNamedIfNotCurrent(CallScreen.route, extra: callRecord);
        });
      }
      // handle other events if needed...
    });
  }
}
