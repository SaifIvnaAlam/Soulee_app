import 'package:flutter/material.dart';
import 'package:flutter_webrtc/flutter_webrtc.dart';
import 'package:soulee/src/features/Chat/infrastructure/webrtc_service.dart';
import 'package:soulee/src/features/auth/infrastructure/auth_repository.dart';

class CallScreen extends StatefulWidget {
  final String callId;
  final bool isCaller;
  final bool isVideoCall;
  final String localId;
  final String remoteId;

  const CallScreen({
    super.key,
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
  final _webrtcService = WebRTCService();
  final RTCVideoRenderer _localRenderer = RTCVideoRenderer();
  final RTCVideoRenderer _remoteRenderer = RTCVideoRenderer();

  @override
  void initState() {
    super.initState();
    _initializeRenderers();
    _startOrAnswerCall();
  }

  Future<void> _initializeRenderers() async {
    await _localRenderer.initialize();
    await _remoteRenderer.initialize();
  }

  Future<void> _startOrAnswerCall() async {
var user = await AuthRepository().getCurrentUserData();
    if (widget.isCaller) {
      await _webrtcService.startCall(
        callId: '',
        callerId: user!.uuid,
        receiverId: widget.remoteId,
        isVideoCall: widget.isVideoCall,
      );
    } else {
      await _webrtcService.answerCall(widget.callId, widget.localId);
    }

    final localStream = _webrtcService.getLocalStream(widget.callId);
    final remoteStream = _webrtcService.getRemoteStream(widget.callId);

    if (localStream != null) {
      _localRenderer.srcObject = localStream;
    }

    // Watch for changes to the remote stream
    Future.delayed(const Duration(seconds: 1), () {
      setState(() {
        _remoteRenderer.srcObject = remoteStream;
      });
    });
  }

  @override
  void dispose() {
    _webrtcService.endCall(widget.callId);
    _localRenderer.dispose();
    _remoteRenderer.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          // Remote video
          if (widget.isVideoCall)
            Positioned.fill(
              child: RTCVideoView(_remoteRenderer, objectFit: RTCVideoViewObjectFit.RTCVideoViewObjectFitCover),
            )
          else
            const Center(child: Icon(Icons.mic, size: 100, color: Colors.white70)),

          // Local video (small overlay)
          if (widget.isVideoCall)
            Positioned(
              top: 30,
              right: 20,
              width: 120,
              height: 160,
              child: Container(
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.white54),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: RTCVideoView(_localRenderer, mirror: true),
              ),
            ),

          // Call controls
          Positioned(
            bottom: 50,
            left: 0,
            right: 0,
            child: Center(
              child: FloatingActionButton(
                onPressed: () => Navigator.pop(context),
                backgroundColor: Colors.red,
                child: const Icon(Icons.call_end),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
