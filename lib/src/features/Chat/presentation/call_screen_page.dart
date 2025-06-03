import 'dart:async';
import 'dart:developer';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_webrtc/flutter_webrtc.dart';
import 'package:soulee/src/core/router/app_router_imports.dart';
import 'package:soulee/src/core/utility/app_colors.dart';
import 'package:soulee/src/features/Chat/application/call_cubit.dart';
import 'package:soulee/src/features/auth/infrastructure/auth_repository.dart';
import 'package:soulee/src/sandbox/webroomrtc.dart';

class CallScreen extends StatefulWidget {
  final String? name;
  final String? imageUrl;
  final String callId;
  final bool isCaller;
  final bool isVideoCall;
  final String localId;
  final String remoteId;

  const CallScreen({
    super.key,
    this.name,
    this.imageUrl,
    required this.callId,
    required this.isCaller,
    required this.isVideoCall,
    required this.localId,
    required this.remoteId,
  });

  static const String route = 'call_screen_page';
  @override
  State<CallScreen> createState() => _CallScreenState();
}

class _CallScreenState extends State<CallScreen> {
  final _webrtcService = WebRTCRoomService();
  RTCVideoRenderer _localRenderer = RTCVideoRenderer();
  RTCVideoRenderer _remoteRenderer = RTCVideoRenderer();

  String? _activeCallId;

  StreamSubscription? _callStatusSubscription;

  Userx? user;

  @override
  void initState() {
    super.initState();
    _getCurrentUser();
    _initializeRenderers();
    _startOrAnswerCall();
    _listenToCallStatus();
  }

  _getCurrentUser() async {
    user = await AuthRepository().getCurrentUserData();
  }

  void _listenToCallStatus() {
    log('listening to call status');
    final roomRef = FirebaseFirestore.instance.collection('call_test').doc(widget.callId);

    _callStatusSubscription = roomRef.snapshots().listen((snapshot) {
      final data = snapshot.data();
      if (data == null) return;

      final status = data['status'];
      if (status == CallStatus.ended.name) {
        _handleCallEndedUI();
      }
    });
  }

  void _handleCallEndedUI() {
    log('Call ended');
    // context.pop();
    context.read<CallCubit>().callEnded();
  }

  Future<void> _initializeRenderers() async {
    await _localRenderer.initialize();
    await _remoteRenderer.initialize();
  }

  Future<void> _startOrAnswerCall() async {
    var user = await AuthRepository().getCurrentUserData();
    if (widget.isCaller) {
      _activeCallId = await _webrtcService.createRoom(receiverId: widget.remoteId);
    } else {
      await _webrtcService.joinRoom(widget.callId, video: widget.isVideoCall);
    }

    final localRenderer = _webrtcService.getLocalRenderer(widget.callId);
    final remoteRenderer = _webrtcService.getLocalRenderer(widget.callId);

    if (localRenderer != null) {
      _localRenderer = localRenderer;
    }

    // Watch for changes to the remote stream
    Future.delayed(const Duration(seconds: 1), () {
      setState(() {
        if (remoteRenderer != null) {
          _remoteRenderer = remoteRenderer;
        }
      });
    });
  }

  @override
  void dispose() {
    _webrtcService.dispose(widget.callId);
    _localRenderer.dispose();
    _remoteRenderer.dispose();
    _callStatusSubscription?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final localRenderer = _activeCallId != null ? _webrtcService.getLocalRenderer(_activeCallId!) : null;
    final remoteRenderer = _activeCallId != null ? _webrtcService.getRemoteRenderer(_activeCallId!) : null;

    return Scaffold(
      backgroundColor: Colors.black,
      body: Container(
        decoration: BoxDecoration(
          image: DecorationImage(
            image: NetworkImage(
              widget.imageUrl ??
                  'https://t3.ftcdn.net/jpg/09/48/09/30/360_F_948093078_6kRWXnAWFNEaakRMX5OM9CRNNj2gdIfw.jpg',
            ),
            fit: BoxFit.cover,
            opacity: 0.25,
            colorFilter: ColorFilter.mode(Colors.black38, BlendMode.colorBurn),
          ),
        ),
        child: BlocConsumer<CallCubit, CallStatus>(
          listener: (_, state) async {
            if (state == CallStatus.ended) {
              await WebRTCRoomService().endCall(widget.callId);
              log('Call declined/ended. Going back.');
              context.pop();
            }
          },
          builder: (context, state) {
            return Stack(
              children: [
                // Remote video
                // if (widget.isVideoCall)
                //   Positioned.fill(
                //     child: RTCVideoView(_remoteRenderer, objectFit: RTCVideoViewObjectFit.RTCVideoViewObjectFitCover),
                //   )
                // if (!widget.isVideoCall) const Center(child: Icon(Icons.mic, size: 100, color: Colors.white70)),
                if (!widget.isVideoCall)
                  Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      spacing: 12,
                      children: [
                        Container(
                          width: 111,
                          height: 111,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(width: 2, color: AppColors.primaryColor),
                            image: DecorationImage(
                              image: NetworkImage(
                                widget.imageUrl ??
                                    'https://t3.ftcdn.net/jpg/09/48/09/30/360_F_948093078_6kRWXnAWFNEaakRMX5OM9CRNNj2gdIfw.jpg',
                              ),
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                        Text(
                          widget.name.toString(),
                          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white),
                        ),
                      ],
                    ),
                  ),

                // Local video (small overlay)
                if (widget.isVideoCall)
                  Row(
                    children: [
                      Expanded(
                        child: Container(
                          decoration: BoxDecoration(
                            color: Colors.black,
                            image: DecorationImage(
                              image: NetworkImage(
                                widget.imageUrl ??
                                    'https://t3.ftcdn.net/jpg/09/48/09/30/360_F_948093078_6kRWXnAWFNEaakRMX5OM9CRNNj2gdIfw.jpg',
                              ),
                              fit: BoxFit.cover,
                              opacity: 1,
                              colorFilter: ColorFilter.mode(Colors.black54, BlendMode.colorBurn),
                            ),
                          ),
                          child:
                              localRenderer != null
                                  ? RTCVideoView(localRenderer, mirror: true)
                                  : Center(
                                    child: Container(
                                      width: 75,
                                      height: 75,
                                      decoration: BoxDecoration(
                                        shape: BoxShape.circle,
                                        border: Border.all(width: 2, color: AppColors.primaryColor),
                                        image: DecorationImage(
                                          image: NetworkImage(
                                            widget.imageUrl ??
                                                'https://t3.ftcdn.net/jpg/09/48/09/30/360_F_948093078_6kRWXnAWFNEaakRMX5OM9CRNNj2gdIfw.jpg',
                                          ),
                                          fit: BoxFit.cover,
                                        ),
                                      ),
                                    ),
                                  ),
                        ),
                      ),
                      Expanded(
                        child: Container(
                          decoration: BoxDecoration(
                            color: Colors.grey,
                            image: DecorationImage(
                              image: NetworkImage(
                                user?.imageUrl ??
                                    'https://t3.ftcdn.net/jpg/09/48/09/30/360_F_948093078_6kRWXnAWFNEaakRMX5OM9CRNNj2gdIfw.jpg',
                              ),
                              fit: BoxFit.cover,
                              opacity: 1,
                              colorFilter: ColorFilter.mode(Colors.black54, BlendMode.colorBurn),
                            ),
                          ),
                          child:
                              remoteRenderer != null
                                  ? RTCVideoView(remoteRenderer)
                                  : Center(
                                    child: Container(
                                      width: 75,
                                      height: 75,
                                      decoration: BoxDecoration(
                                        shape: BoxShape.circle,
                                        border: Border.all(width: 2, color: AppColors.primaryColor),
                                        image: DecorationImage(
                                          image: NetworkImage(
                                            user?.imageUrl ??
                                                'https://t3.ftcdn.net/jpg/09/48/09/30/360_F_948093078_6kRWXnAWFNEaakRMX5OM9CRNNj2gdIfw.jpg',
                                          ),
                                          fit: BoxFit.cover,
                                        ),
                                      ),
                                    ),
                                  ),
                        ),
                      ),
                    ],
                  ),
                // Text("Room ID: $_activeCallId"),
                // ElevatedButton(
                //   onPressed: () async {
                //     if (_activeCallId != null) {
                //       await _webrtcService.dispose(_activeCallId!);
                //       setState(() {
                //         _activeCallId = null;
                //       });
                //     }
                //   },
                //   child: const Text('Hang Up'),
                //   ),
                // Positioned(
                //   top: 30,
                //   right: 20,
                //   width: 120,
                //   height: 160,
                //   child: Container(
                //     decoration: BoxDecoration(
                //       border: Border.all(color: Colors.white54),
                //       borderRadius: BorderRadius.circular(8),
                //     ),
                //     child: RTCVideoView(_localRenderer, mirror: true),
                //   ),
                // ),

                // Call controls
                Positioned(
                  bottom: 50,
                  left: 0,
                  right: 0,
                  child: Center(
                    child: FloatingActionButton(
                      onPressed: () async {
                        context.read<CallCubit>().callEnded();
                      },
                      backgroundColor: Colors.red,
                      child: const Icon(Icons.call_end),
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
