
import 'package:flutter/material.dart';
import 'package:zego_uikit_prebuilt_call/zego_uikit_prebuilt_call.dart';



class CallPage extends StatelessWidget {
  const CallPage({super.key, required this.callID, required this.userName, required this.userId});
  final String callID;
  final String userName;
  final String userId;

  @override
  Widget build(BuildContext context) {
    print(callID);
    print("callID");
    return ZegoUIKitPrebuiltCall(
      appID: 1915755239, // Fill in the appID that you get from ZEGOCLOUD Admin Console.
      appSign: "9346a48d2754d972e814b500124e1d4b7b93d4e14af011faf61d3e5a68c7ef9c", // Fill in the appSign that you get from ZEGOCLOUD Admin Console.
      userID: userId,
      userName: userName,
      callID: callID,
      // You can also use groupVideo/groupVoice/oneOnOneVoice to make more types of calls.
      config: ZegoUIKitPrebuiltCallConfig.oneOnOneVideoCall()
        ..topMenuBar.isVisible = true
        ..topMenuBar.buttons = [
          ZegoCallMenuBarButtonName.minimizingButton,
          ZegoCallMenuBarButtonName.showMemberListButton,
          ZegoCallMenuBarButtonName.soundEffectButton,
        ]
        ..turnOnCameraWhenJoining = false,

    )

    ;
  }
}