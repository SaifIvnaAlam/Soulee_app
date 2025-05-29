import 'dart:convert';

import 'package:flutter_webrtc/flutter_webrtc.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:http/http.dart' as http;
import 'package:soulee/src/core/helpers/firebase_helper.dart';
import 'package:uuid/uuid.dart';

class WebRTCService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final Map<String, RTCPeerConnection> _peerConnections = {};
  final Map<String, MediaStream> _localStreams = {};
  final Map<String, MediaStream> _remoteStreams = {};

  Future<MediaStream> _createMediaStream({bool video = true}) async {
    final mediaConstraints = {
      'audio': true,
      'video': video ? {'facingMode': 'user', 'width': 640, 'height': 480, 'frameRate': 30} : false,
    };
    return await navigator.mediaDevices.getUserMedia(mediaConstraints);
  }

  Future<void> startCall({required String callerId, required String receiverId, bool isVideoCall = true}) async {
    final receiverFcmToken = await getDeviceToken(receiverId);

    final callId = const Uuid().v4();
    final localStream = await _createMediaStream(video: isVideoCall);
    _localStreams[callId] = localStream;

    final peerConnection = await _createPeerConnection(callId, callerId, receiverId, isOfferer: true);
    _peerConnections[callId] = peerConnection;

    for (var track in localStream.getTracks()) {
      peerConnection.addTrack(track, localStream);
    }

    final offer = await peerConnection.createOffer();
    await peerConnection.setLocalDescription(offer);

    final offerData = SessionDescription(sdp: offer.sdp!, type: offer.type!);
    final callDoc = CallDocument(
      callId: callId,
      callerId: callerId,
      receiverId: receiverId,
      sessionDescription: offerData,
      isVideoCall: isVideoCall,
    );
FirebaseHelper.users.doc(receiverId).get();

    await _firestore.collection('calls').doc(callId).set(callDoc.toMap());
    await sendFCMToCall(
      callId: callId,
      callerId: callerId,
      callerName: 'Caller Name', // Replace with actual caller name
      receiverFcmToken: receiverFcmToken!,
      isVideoCall: isVideoCall,
    );
  }

  Future<String?> getDeviceToken(String receiverId) async {
    try {
      DocumentSnapshot<Map<String, dynamic>> snapshot =
          await FirebaseFirestore.instance.collection('users').doc(receiverId).get();

      if (snapshot.exists) {
        final data = snapshot.data();
        if (data != null && data.containsKey('deviceId')) {
          return data['deviceId'] as String?;
        } else {
          print('Device token not found for user: $receiverId');
          return null;
        }
      } else {
        print('User document does not exist for ID: $receiverId');
        return null;
      }
    } catch (e) {
      print('Error retrieving device token for user $receiverId: $e');
      return null;
    }
  }

  Future<void> sendFCMToCall({
    required String callId,
    required String callerId,
    required String callerName,
    required String receiverFcmToken,
    required bool isVideoCall,
  }) async {
    final uri = Uri.parse('https://us-central1-soulee-d16d5.cloudfunctions.net/sendNotification');

    final response = await http.post(
      uri,
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        'token': receiverFcmToken,
        'type': 'call',
        'callId': callId,
        'callerId': callerId,
        'callerName': callerName,
        'isVideoCall': isVideoCall.toString(),
      }),
    );

    if (response.statusCode != 200) {
      print('❌ Failed to send call notification: ${response.statusCode} ${response.body}');
    } else {
      print('✅ Call notification sent to $receiverFcmToken');
    }
  }


  Future<void> answerCall(String callId, String receiverId) async {
    final doc = await _firestore.collection('calls').doc(callId).get();
    if (!doc.exists) return;

    final data = CallDocument.fromMap(doc.data()!);
    final localStream = await _createMediaStream(video: data.isVideoCall);
    _localStreams[callId] = localStream;

    final peerConnection = await _createPeerConnection(callId, data.callerId, receiverId);
    _peerConnections[callId] = peerConnection;

    for (var track in localStream.getTracks()) {
      peerConnection.addTrack(track, localStream);
    }

    final remoteDesc = RTCSessionDescription(data.sessionDescription.sdp, data.sessionDescription.type);
    await peerConnection.setRemoteDescription(remoteDesc);

    final answer = await peerConnection.createAnswer();
    await peerConnection.setLocalDescription(answer);

    final answerData = SessionDescription(sdp: answer.sdp!, type: answer.type!);
    await _firestore.collection('calls').doc(callId).update({
      'sdpAnswer': answerData.sdp,
      'typeAnswer': answerData.type,
    });
  }

  Future<RTCPeerConnection> _createPeerConnection(
    String callId,
    String callerId,
    String receiverId, {
    bool isOfferer = false,
  }) async {
    final config = {
      'iceServers': [
        {'urls': 'stun:stun.l.google.com:19302'},
      ],
    };
    final pc = await createPeerConnection(config);

    pc.onIceCandidate = (candidate) {
      final candidateData = IceCandidateData(
        candidate: candidate.candidate!,
        sdpMid: candidate.sdpMid,
        sdpMLineIndex: candidate.sdpMLineIndex,
        from: isOfferer ? callerId : receiverId,
      );
      _firestore.collection('calls').doc(callId).collection('candidates').add(candidateData.toMap());
    };

    pc.onTrack = (event) {
      if (event.track.kind == 'video' || event.track.kind == 'audio') {
        _remoteStreams[callId] = event.streams.first;
      }
    };

    _firestore.collection('calls').doc(callId).collection('candidates').snapshots().listen((snapshot) {
      for (var change in snapshot.docChanges) {
        if (change.type == DocumentChangeType.added) {
          final data = IceCandidateData.fromMap(change.doc.data()!);
          if (data.from != (isOfferer ? callerId : receiverId)) {
            final candidate = RTCIceCandidate(data.candidate, data.sdpMid, data.sdpMLineIndex);
            pc.addCandidate(candidate);
          }
        }
      }
    });

    return pc;
  }

  MediaStream? getLocalStream(String callId) => _localStreams[callId];
  MediaStream? getRemoteStream(String callId) => _remoteStreams[callId];

  Future<void> endCall(String callId) async {
    await _peerConnections[callId]?.close();
    _peerConnections.remove(callId);

    await _localStreams[callId]?.dispose();
    await _remoteStreams[callId]?.dispose();
    _localStreams.remove(callId);
    _remoteStreams.remove(callId);

    await _firestore.collection('calls').doc(callId).delete();
  }
}

class SessionDescription {
  final String sdp;
  final String type;

  SessionDescription({required this.sdp, required this.type});

  Map<String, dynamic> toMap() => {'sdp': sdp, 'type': type};

  factory SessionDescription.fromMap(Map<String, dynamic> map) =>
      SessionDescription(sdp: map['sdp'], type: map['type']);
}

class CallDocument {
  final String callId;
  final String callerId;
  final String receiverId;
  final SessionDescription sessionDescription;
  final bool isVideoCall;

  CallDocument({
    required this.callId,
    required this.callerId,
    required this.receiverId,
    required this.sessionDescription,
    required this.isVideoCall,
  });

  Map<String, dynamic> toMap() => {
    'callId': callId,
    'callerId': callerId,
    'receiverId': receiverId,
    'sdp': sessionDescription.sdp,
    'type': sessionDescription.type,
    'isVideoCall': isVideoCall,
    'createdAt': FieldValue.serverTimestamp(),
  };

  factory CallDocument.fromMap(Map<String, dynamic> map) => CallDocument(
    callId: map['callId'] ?? '',
    callerId: map['callerId'],
    receiverId: map['receiverId'],
    sessionDescription: SessionDescription(sdp: map['sdp'], type: map['type']),
    isVideoCall: map['isVideoCall'],
  );
}

class IceCandidateData {
  final String candidate;
  final String? sdpMid;
  final int? sdpMLineIndex;
  final String from;

  IceCandidateData({required this.candidate, required this.sdpMid, required this.sdpMLineIndex, required this.from});

  Map<String, dynamic> toMap() => {
    'candidate': candidate,
    'sdpMid': sdpMid,
    'sdpMLineIndex': sdpMLineIndex,
    'from': from,
  };

  factory IceCandidateData.fromMap(Map<String, dynamic> map) => IceCandidateData(
    candidate: map['candidate'],
    sdpMid: map['sdpMid'],
    sdpMLineIndex: map['sdpMLineIndex'],
    from: map['from'],
  );
}
