// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
// import '../../app_state.dart';
//
// class BlockerScreen extends StatefulWidget {
//   static const String routeName = 'BlockScreen';
//   static const String routePath = '/block-screen';
//   const BlockerScreen({super.key});
//
//   @override
//   State<BlockerScreen> createState() => _BlockerScreenState();
// }
//
// class _BlockerScreenState extends State<BlockerScreen> {
//   bool canProceed = false;
//   bool proceeded = false;
//
//   @override
//   void initState() {
//     super.initState();
//
//     // Start cooldown timer
//     int cooldownSeconds = FFAppState().blockerCooldownDuration.toInt();
//     Future.delayed(Duration(seconds: cooldownSeconds), () {
//       setState(() => canProceed = true);
//     });
//   }
//
//   void _proceed() {
//     setState(() {
//       proceeded = true;
//     });
//
//     // Increase daily session count
//     FFAppState().dailySessionCount += 1;
//
//     // Navigate to the next screen (maybe a redirect to TikTok via Shortcut)
//     Navigator.of(context).pop(); // or go to another screen if needed
//   }
//
//   @override
//   void dispose() {
//     super.dispose();
//
//     if (!proceeded) {
//       // User dismissed or avoided
//       FFAppState().addTodaySessionLog(
//         used: FFAppState().dailySessionCount,
//         limit: FFAppState().dailySessionsLimits.toInt(),
//         sessionLength: FFAppState().blockerSessionLength,
//       );
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     final appState = context.watch<FFAppState>();
//
//     bool isLimitReached =
//         appState.dailySessionCount >= appState.dailySessionsLimits;
//
//     return Scaffold(
//       backgroundColor: Colors.blue.shade100,
//       body: Center(
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             Text(
//               "Do you really want to proceed?",
//               style: TextStyle(fontSize: 20),
//             ),
//             const SizedBox(height: 40),
//
//             ElevatedButton(
//               onPressed: (canProceed && !isLimitReached) ? _proceed : null,
//               child: Text(
//                 isLimitReached
//                     ? "Limit Reached"
//                     : (canProceed ? "Proceed Anyway" : "Please wait..."),
//               ),
//             ),
//
//             const SizedBox(height: 20),
//             Text("Cooldown: ${appState.blockerCooldownDuration.toInt()}s"),
//             Text("Remaining sessions: ${(appState.dailySessionsLimits - appState.dailySessionCount).toInt()}"),
//           ],
//         ),
//       ),
//     );
//   }
// }
