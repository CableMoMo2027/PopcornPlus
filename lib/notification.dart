// import 'package:flutter/material.dart';

// class NotiScreen extends StatefulWidget {
//   const NotiScreen({super.key});

//   @override
//   State<NotiScreen> createState() => _NotiScreenState();
// }

// class _NotiScreenState extends State<NotiScreen> {
//   final List<NotificationItem> notifications = [
//     NotificationItem(
//       title: 'New Movie Available',
//       message: 'Avatar: The Way of Water is now streaming',
//       time: '2 hours ago',
//       isRead: false,
//       icon: Icons.movie,
//     ),
//     NotificationItem(
//       title: 'Recommendation for You',
//       message: 'Based on your watching history, you might like "Inception"',
//       time: '5 hours ago',
//       isRead: false,
//       icon: Icons.thumb_up,
//     ),
//     NotificationItem(
//       title: 'New Episode Released',
//       message: 'The Last of Us - Episode 5 is now available',
//       time: '1 day ago',
//       isRead: true,
//       icon: Icons.tv,
//     ),
//     NotificationItem(
//       title: 'Coming Soon',
//       message: 'Guardians of the Galaxy Vol. 3 releases next week',
//       time: '2 days ago',
//       isRead: true,
//       icon: Icons.schedule,
//     ),
//     NotificationItem(
//       title: 'Update Available',
//       message: 'New features and improvements are available',
//       time: '3 days ago',
//       isRead: true,
//       icon: Icons.system_update,
//     ),
//   ];

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: const Color(0xFF121212),
//       appBar: AppBar(
//         backgroundColor: const Color(0xFF1F1F1F),
//         elevation: 0,
//         leading: IconButton(
//           icon: const Icon(Icons.arrow_back, color: Colors.white),
//           onPressed: () => Navigator.pop(context),
//         ),
//         title: const Text(
//           'Notifications',
//           style: TextStyle(
//             color: Colors.white,
//             fontSize: 20,
//             fontWeight: FontWeight.bold,
//           ),
//         ),
//         actions: [
//           TextButton(
//             onPressed: () {
//               setState(() {
//                 for (var notification in notifications) {
//                   notification.isRead = true;
//                 }
//               });
//             },
//             child: const Text(
//               'Mark all as read',
//               style: TextStyle(
//                 color: Colors.red,
//                 fontSize: 14,
//               ),
//             ),
//           ),
//         ],
//       ),
//       body: notifications.isEmpty
//           ? Center(
//               child: Column(
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 children: [
//                   Icon(
//                     Icons.notifications_off_outlined,
//                     size: 80,
//                     color: Colors.white.withOpacity(0.3),
//                   ),
//                   const SizedBox(height: 16),
//                   Text(
//                     'No notifications yet',
//                     style: TextStyle(
//                       color: Colors.white.withOpacity(0.6),
//                       fontSize: 18,
//                     ),
//                   ),
//                 ],
//               ),
//             )
//           : ListView.builder(
//               itemCount: notifications.length,
//               itemBuilder: (context, index) {
//                 final notification = notifications[index];
//                 return Dismissible(
//                   key: Key(notification.title + index.toString()),
//                   background: Container(
//                     color: Colors.red,
//                     alignment: Alignment.centerRight,
//                     padding: const EdgeInsets.only(right: 20),
//                     child: const Icon(Icons.delete, color: Colors.white),
//                   ),
//                   direction: DismissDirection.endToStart,
//                   onDismissed: (direction) {
//                     setState(() {
//                       notifications.removeAt(index);
//                     });
//                     ScaffoldMessenger.of(context).showSnackBar(
//                       const SnackBar(
//                         content: Text('Notification deleted'),
//                         duration: Duration(seconds: 2),
//                       ),
//                     );
//                   },
//                   child: InkWell(
//                     onTap: () {
//                       setState(() {
//                         notification.isRead = true;
//                       });
//                     },
//                     child: Container(
//                       color: notification.isRead
//                           ? Colors.transparent
//                           : const Color(0xFF1F1F1F),
//                       padding: const EdgeInsets.symmetric(
//                         horizontal: 16,
//                         vertical: 12,
//                       ),
//                       child: Row(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           Container(
//                             width: 48,
//                             height: 48,
//                             decoration: BoxDecoration(
//                               color: Colors.red.withOpacity(0.2),
//                               shape: BoxShape.circle,
//                             ),
//                             child: Icon(
//                               notification.icon,
//                               color: Colors.red,
//                               size: 24,
//                             ),
//                           ),
//                           const SizedBox(width: 12),
//                           Expanded(
//                             child: Column(
//                               crossAxisAlignment: CrossAxisAlignment.start,
//                               children: [
//                                 Text(
//                                   notification.title,
//                                   style: TextStyle(
//                                     color: Colors.white,
//                                     fontSize: 16,
//                                     fontWeight: notification.isRead
//                                         ? FontWeight.normal
//                                         : FontWeight.bold,
//                                   ),
//                                 ),
//                                 const SizedBox(height: 4),
//                                 Text(
//                                   notification.message,
//                                   style: TextStyle(
//                                     color: Colors.white.withOpacity(0.7),
//                                     fontSize: 14,
//                                   ),
//                                   maxLines: 2,
//                                   overflow: TextOverflow.ellipsis,
//                                 ),
//                                 const SizedBox(height: 4),
//                                 Text(
//                                   notification.time,
//                                   style: TextStyle(
//                                     color: Colors.white.withOpacity(0.5),
//                                     fontSize: 12,
//                                   ),
//                                 ),
//                               ],
//                             ),
//                           ),
//                           if (!notification.isRead)
//                             Container(
//                               width: 8,
//                               height: 8,
//                               decoration: const BoxDecoration(
//                                 color: Colors.red,
//                                 shape: BoxShape.circle,
//                               ),
//                             ),
//                         ],
//                       ),
//                     ),
//                   ),
//                 );
//               },
//             ),
//     );
//   }
// }

// class NotificationItem {
//   final String title;
//   final String message;
//   final String time;
//   bool isRead;
//   final IconData icon;

//   NotificationItem({
//     required this.title,
//     required this.message,
//     required this.time,
//     required this.isRead,
//     required this.icon,
//   });
// }


// import 'package:flutter/material.dart';

// class NotificationPage extends StatefulWidget {
//   const NotificationPage({super.key});

//   @override
//   State<NotificationPage> createState() => _NotificationPageState();
// }

// class _NotificationPageState extends State<NotificationPage> {
//   final List<NotificationItem> notifications = [
//     NotificationItem(
//       title: 'New Movie Available',
//       message: 'Avatar: The Way of Water is now streaming',
//       time: '2 hours ago',
//       isRead: false,
//       icon: Icons.movie,
//       details: 'Avatar: The Way of Water is now available for streaming. Join Jake Sully and Neytiri as they explore the underwater world of Pandora. This epic adventure continues the story with stunning visuals and an emotional journey.',
//     ),
//     NotificationItem(
//       title: 'Recommendation for You',
//       message: 'Based on your watching history, you might like "Inception"',
//       time: '5 hours ago',
//       isRead: false,
//       icon: Icons.thumb_up,
//       details: 'We think you\'ll love "Inception" directed by Christopher Nolan. A thief who steals corporate secrets through dream-sharing technology is given the inverse task of planting an idea. This mind-bending thriller has everything you enjoy.',
//     ),
//     NotificationItem(
//       title: 'New Episode Released',
//       message: 'The Last of Us - Episode 5 is now available',
//       time: '1 day ago',
//       isRead: true,
//       icon: Icons.tv,
//       details: 'The Last of Us Episode 5 "Endure and Survive" is now streaming. Joel and Ellie encounter a group of survivors in Kansas City. Don\'t miss this intense episode that expands the post-apocalyptic world.',
//     ),
//     NotificationItem(
//       title: 'Coming Soon',
//       message: 'Guardians of the Galaxy Vol. 3 releases next week',
//       time: '2 days ago',
//       isRead: true,
//       icon: Icons.schedule,
//       details: 'Get ready! Guardians of the Galaxy Vol. 3 will be available next week. The final chapter in the trilogy follows the team as they face their most dangerous mission yet. Set your reminder so you don\'t miss it!',
//     ),
//     NotificationItem(
//       title: 'Update Available',
//       message: 'New features and improvements are available',
//       time: '3 days ago',
//       isRead: true,
//       icon: Icons.system_update,
//       details: 'Version 2.5.0 is now available! What\'s new:\n\n• Improved video player performance\n• New recommendation algorithm\n• Bug fixes and stability improvements\n• Enhanced user interface\n\nUpdate now to enjoy the latest features!',
//     ),
//   ];

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: const Color(0xFF121212),
//       appBar: AppBar(
//         backgroundColor: const Color(0xFF1F1F1F),
//         elevation: 0,
//         leading: IconButton(
//           icon: const Icon(Icons.arrow_back, color: Colors.white),
//           onPressed: () => Navigator.pop(context),
//         ),
//         title: const Text(
//           'Notifications',
//           style: TextStyle(
//             color: Colors.white,
//             fontSize: 20,
//             fontWeight: FontWeight.bold,
//           ),
//         ),
//         actions: [
//           TextButton(
//             onPressed: () {
//               setState(() {
//                 for (var notification in notifications) {
//                   notification.isRead = true;
//                 }
//               });
//             },
//             child: const Text(
//               'Mark all as read',
//               style: TextStyle(
//                 color: Colors.red,
//                 fontSize: 14,
//               ),
//             ),
//           ),
//         ],
//       ),
//       body: notifications.isEmpty
//           ? Center(
//               child: Column(
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 children: [
//                   Icon(
//                     Icons.notifications_off_outlined,
//                     size: 80,
//                     color: Colors.white.withOpacity(0.3),
//                   ),
//                   const SizedBox(height: 16),
//                   Text(
//                     'No notifications yet',
//                     style: TextStyle(
//                       color: Colors.white.withOpacity(0.6),
//                       fontSize: 18,
//                     ),
//                   ),
//                 ],
//               ),
//             )
//           : ListView.builder(
//               itemCount: notifications.length,
//               itemBuilder: (context, index) {
//                 final notification = notifications[index];
//                 return Dismissible(
//                   key: Key(notification.title + index.toString()),
//                   background: Container(
//                     color: Colors.red,
//                     alignment: Alignment.centerRight,
//                     padding: const EdgeInsets.only(right: 20),
//                     child: const Icon(Icons.delete, color: Colors.white),
//                   ),
//                   direction: DismissDirection.endToStart,
//                   onDismissed: (direction) {
//                     setState(() {
//                       notifications.removeAt(index);
//                     });
//                     ScaffoldMessenger.of(context).showSnackBar(
//                       const SnackBar(
//                         content: Text('Notification deleted'),
//                         duration: Duration(seconds: 2),
//                       ),
//                     );
//                   },
//                   child: InkWell(
//                     onTap: () {
//                       setState(() {
//                         notification.isRead = true;
//                       });
//                       Navigator.push(
//                         context,
//                         MaterialPageRoute(
//                           builder: (context) => NotificationDetailPage(
//                             notification: notification,
//                           ),
//                         ),
//                       );
//                     },
//                     child: Container(
//                       color: notification.isRead
//                           ? Colors.transparent
//                           : const Color(0xFF1F1F1F),
//                       padding: const EdgeInsets.symmetric(
//                         horizontal: 16,
//                         vertical: 12,
//                       ),
//                       child: Row(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           Container(
//                             width: 48,
//                             height: 48,
//                             decoration: BoxDecoration(
//                               color: Colors.red.withOpacity(0.2),
//                               shape: BoxShape.circle,
//                             ),
//                             child: Icon(
//                               notification.icon,
//                               color: Colors.red,
//                               size: 24,
//                             ),
//                           ),
//                           const SizedBox(width: 12),
//                           Expanded(
//                             child: Column(
//                               crossAxisAlignment: CrossAxisAlignment.start,
//                               children: [
//                                 Text(
//                                   notification.title,
//                                   style: TextStyle(
//                                     color: Colors.white,
//                                     fontSize: 16,
//                                     fontWeight: notification.isRead
//                                         ? FontWeight.normal
//                                         : FontWeight.bold,
//                                   ),
//                                 ),
//                                 const SizedBox(height: 4),
//                                 Text(
//                                   notification.message,
//                                   style: TextStyle(
//                                     color: Colors.white.withOpacity(0.7),
//                                     fontSize: 14,
//                                   ),
//                                   maxLines: 2,
//                                   overflow: TextOverflow.ellipsis,
//                                 ),
//                                 const SizedBox(height: 4),
//                                 Text(
//                                   notification.time,
//                                   style: TextStyle(
//                                     color: Colors.white.withOpacity(0.5),
//                                     fontSize: 12,
//                                   ),
//                                 ),
//                               ],
//                             ),
//                           ),
//                           Column(
//                             children: [
//                               if (!notification.isRead)
//                                 Container(
//                                   width: 8,
//                                   height: 8,
//                                   decoration: const BoxDecoration(
//                                     color: Colors.red,
//                                     shape: BoxShape.circle,
//                                   ),
//                                 ),
//                               const SizedBox(height: 8),
//                               Icon(
//                                 Icons.chevron_right,
//                                 color: Colors.white.withOpacity(0.5),
//                               ),
//                             ],
//                           ),
//                         ],
//                       ),
//                     ),
//                   ),
//                 );
//               },
//             ),
//     );
//   }
// }

// class NotificationDetailPage extends StatelessWidget {
//   final NotificationItem notification;

//   const NotificationDetailPage({
//     super.key,
//     required this.notification,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: const Color(0xFF121212),
//       appBar: AppBar(
//         backgroundColor: const Color(0xFF1F1F1F),
//         elevation: 0,
//         leading: IconButton(
//           icon: const Icon(Icons.arrow_back, color: Colors.white),
//           onPressed: () => Navigator.pop(context),
//         ),
//         title: const Text(
//           'Notification Details',
//           style: TextStyle(
//             color: Colors.white,
//             fontSize: 20,
//             fontWeight: FontWeight.bold,
//           ),
//         ),
//       ),
//       body: SingleChildScrollView(
//         child: Padding(
//           padding: const EdgeInsets.all(16),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Center(
//                 child: Container(
//                   width: 80,
//                   height: 80,
//                   decoration: BoxDecoration(
//                     color: Colors.red.withOpacity(0.2),
//                     shape: BoxShape.circle,
//                   ),
//                   child: Icon(
//                     notification.icon,
//                     color: Colors.red,
//                     size: 40,
//                   ),
//                 ),
//               ),
//               const SizedBox(height: 24),
//               Text(
//                 notification.title,
//                 style: const TextStyle(
//                   color: Colors.white,
//                   fontSize: 24,
//                   fontWeight: FontWeight.bold,
//                 ),
//               ),
//               const SizedBox(height: 8),
//               Text(
//                 notification.time,
//                 style: TextStyle(
//                   color: Colors.white.withOpacity(0.5),
//                   fontSize: 14,
//                 ),
//               ),
//               const SizedBox(height: 24),
//               Container(
//                 width: double.infinity,
//                 padding: const EdgeInsets.all(16),
//                 decoration: BoxDecoration(
//                   color: const Color(0xFF1F1F1F),
//                   borderRadius: BorderRadius.circular(12),
//                 ),
//                 child: Text(
//                   notification.details,
//                   style: TextStyle(
//                     color: Colors.white.withOpacity(0.9),
//                     fontSize: 16,
//                     height: 1.6,
//                   ),
//                 ),
//               ),
//               const SizedBox(height: 24),
//               SizedBox(
//                 width: double.infinity,
//                 child: ElevatedButton(
//                   onPressed: () {
//                     Navigator.pop(context);
//                   },
//                   style: ElevatedButton.styleFrom(
//                     backgroundColor: Colors.red,
//                     padding: const EdgeInsets.symmetric(vertical: 16),
//                     shape: RoundedRectangleBorder(
//                       borderRadius: BorderRadius.circular(8),
//                     ),
//                   ),
//                   child: const Text(
//                     'Got it',
//                     style: TextStyle(
//                       color: Colors.white,
//                       fontSize: 16,
//                       fontWeight: FontWeight.bold,
//                     ),
//                   ),
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }

// class NotificationItem {
//   final String title;
//   final String message;
//   final String time;
//   bool isRead;
//   final IconData icon;
//   final String details;

//   NotificationItem({
//     required this.title,
//     required this.message,
//     required this.time,
//     required this.isRead,
//     required this.icon,
//     required this.details,
//   });
// }









// import 'package:flutter/material.dart';

// class NotificationPage extends StatefulWidget {
//   const NotificationPage({super.key});

//   @override
//   State<NotificationPage> createState() => _NotificationPageState();
// }

// class _NotificationPageState extends State<NotificationPage> {
//   final List<NotificationItem> notifications = [
//     NotificationItem(
//       title: 'New Movie Available',
//       message: 'Avatar: The Way of Water is now streaming',
//       time: '2 hours ago',
//       isRead: false,
//       icon: Icons.movie,
//       details: 'Avatar: The Way of Water is now available for streaming. Join Jake Sully and Neytiri as they explore the underwater world of Pandora. This epic adventure continues the story with stunning visuals and an emotional journey.',
//     ),
//     NotificationItem(
//       title: 'Recommendation for You',
//       message: 'Based on your watching history, you might like "Inception"',
//       time: '5 hours ago',
//       isRead: false,
//       icon: Icons.thumb_up,
//       details: 'We think you\'ll love "Inception" directed by Christopher Nolan. A thief who steals corporate secrets through dream-sharing technology is given the inverse task of planting an idea. This mind-bending thriller has everything you enjoy.',
//     ),
//     NotificationItem(
//       title: 'New Episode Released',
//       message: 'The Last of Us - Episode 5 is now available',
//       time: '1 day ago',
//       isRead: true,
//       icon: Icons.tv,
//       details: 'The Last of Us Episode 5 "Endure and Survive" is now streaming. Joel and Ellie encounter a group of survivors in Kansas City. Don\'t miss this intense episode that expands the post-apocalyptic world.',
//     ),
//     NotificationItem(
//       title: 'Coming Soon',
//       message: 'Guardians of the Galaxy Vol. 3 releases next week',
//       time: '2 days ago',
//       isRead: true,
//       icon: Icons.schedule,
//       details: 'Get ready! Guardians of the Galaxy Vol. 3 will be available next week. The final chapter in the trilogy follows the team as they face their most dangerous mission yet. Set your reminder so you don\'t miss it!',
//     ),
//     NotificationItem(
//       title: 'Update Available',
//       message: 'New features and improvements are available',
//       time: '3 days ago',
//       isRead: true,
//       icon: Icons.system_update,
//       details: 'Version 2.5.0 is now available! What\'s new:\n\n• Improved video player performance\n• New recommendation algorithm\n• Bug fixes and stability improvements\n• Enhanced user interface\n\nUpdate now to enjoy the latest features!',
//     ),
//   ];

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: const Color(0xFF121212),
//       appBar: AppBar(
//         backgroundColor: const Color(0xFF1F1F1F),
//         elevation: 0,
//         automaticallyImplyLeading: false,
//         title: const Text(
//           'Notifications',
//           style: TextStyle(
//             color: Colors.white,
//             fontSize: 20,
//             fontWeight: FontWeight.bold,
//           ),
//         ),
//         actions: [
//           TextButton(
//             onPressed: () {
//               setState(() {
//                 for (var notification in notifications) {
//                   notification.isRead = true;
//                 }
//               });
//             },
//             child: const Text(
//               'Mark all as read',
//               style: TextStyle(
//                 color: Colors.red,
//                 fontSize: 14,
//               ),
//             ),
//           ),
//         ],
//       ),
//       body: notifications.isEmpty
//           ? Center(
//               child: Column(
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 children: [
//                   Icon(
//                     Icons.notifications_off_outlined,
//                     size: 80,
//                     color: Colors.white.withOpacity(0.3),
//                   ),
//                   const SizedBox(height: 16),
//                   Text(
//                     'No notifications yet',
//                     style: TextStyle(
//                       color: Colors.white.withOpacity(0.6),
//                       fontSize: 18,
//                     ),
//                   ),
//                 ],
//               ),
//             )
//           : ListView.builder(
//               itemCount: notifications.length,
//               itemBuilder: (context, index) {
//                 final notification = notifications[index];
//                 return Dismissible(
//                   key: Key(notification.title + index.toString()),
//                   background: Container(
//                     color: Colors.red,
//                     alignment: Alignment.centerRight,
//                     padding: const EdgeInsets.only(right: 20),
//                     child: const Icon(Icons.delete, color: Colors.white),
//                   ),
//                   direction: DismissDirection.endToStart,
//                   onDismissed: (direction) {
//                     setState(() {
//                       notifications.removeAt(index);
//                     });
//                     ScaffoldMessenger.of(context).showSnackBar(
//                       const SnackBar(
//                         content: Text('Notification deleted'),
//                         duration: Duration(seconds: 2),
//                       ),
//                     );
//                   },
//                   child: InkWell(
//                     onTap: () {
//                       setState(() {
//                         notification.isRead = true;
//                       });
//                       Navigator.push(
//                         context,
//                         MaterialPageRoute(
//                           builder: (context) => NotificationDetailPage(
//                             notification: notification,
//                           ),
//                         ),
//                       );
//                     },
//                     child: Container(
//                       color: notification.isRead
//                           ? Colors.transparent
//                           : const Color(0xFF1F1F1F),
//                       padding: const EdgeInsets.symmetric(
//                         horizontal: 16,
//                         vertical: 12,
//                       ),
//                       child: Row(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           Container(
//                             width: 48,
//                             height: 48,
//                             decoration: BoxDecoration(
//                               color: Colors.red.withOpacity(0.2),
//                               shape: BoxShape.circle,
//                             ),
//                             child: Icon(
//                               notification.icon,
//                               color: Colors.red,
//                               size: 24,
//                             ),
//                           ),
//                           const SizedBox(width: 12),
//                           Expanded(
//                             child: Column(
//                               crossAxisAlignment: CrossAxisAlignment.start,
//                               children: [
//                                 Text(
//                                   notification.title,
//                                   style: TextStyle(
//                                     color: Colors.white,
//                                     fontSize: 16,
//                                     fontWeight: notification.isRead
//                                         ? FontWeight.normal
//                                         : FontWeight.bold,
//                                   ),
//                                 ),
//                                 const SizedBox(height: 4),
//                                 Text(
//                                   notification.message,
//                                   style: TextStyle(
//                                     color: Colors.white.withOpacity(0.7),
//                                     fontSize: 14,
//                                   ),
//                                   maxLines: 2,
//                                   overflow: TextOverflow.ellipsis,
//                                 ),
//                                 const SizedBox(height: 4),
//                                 Text(
//                                   notification.time,
//                                   style: TextStyle(
//                                     color: Colors.white.withOpacity(0.5),
//                                     fontSize: 12,
//                                   ),
//                                 ),
//                               ],
//                             ),
//                           ),
//                           Column(
//                             children: [
//                               if (!notification.isRead)
//                                 Container(
//                                   width: 8,
//                                   height: 8,
//                                   decoration: const BoxDecoration(
//                                     color: Colors.red,
//                                     shape: BoxShape.circle,
//                                   ),
//                                 ),
//                               const SizedBox(height: 8),
//                               Icon(
//                                 Icons.chevron_right,
//                                 color: Colors.white.withOpacity(0.5),
//                               ),
//                             ],
//                           ),
//                         ],
//                       ),
//                     ),
//                   ),
//                 );
//               },
//             ),
//     );
//   }
// }

// class NotificationDetailPage extends StatelessWidget {
//   final NotificationItem notification;

//   const NotificationDetailPage({
//     super.key,
//     required this.notification,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: const Color(0xFF121212),
//       appBar: AppBar(
//         backgroundColor: const Color(0xFF1F1F1F),
//         elevation: 0,
//         automaticallyImplyLeading: false,
//         title: const Text(
//           'Notification Details',
//           style: TextStyle(
//             color: Colors.white,
//             fontSize: 20,
//             fontWeight: FontWeight.bold,
//           ),
//         ),
//       ),
//       body: SingleChildScrollView(
//         child: Padding(
//           padding: const EdgeInsets.all(16),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Center(
//                 child: Container(
//                   width: 80,
//                   height: 80,
//                   decoration: BoxDecoration(
//                     color: Colors.red.withOpacity(0.2),
//                     shape: BoxShape.circle,
//                   ),
//                   child: Icon(
//                     notification.icon,
//                     color: Colors.red,
//                     size: 40,
//                   ),
//                 ),
//               ),
//               const SizedBox(height: 24),
//               Text(
//                 notification.title,
//                 style: const TextStyle(
//                   color: Colors.white,
//                   fontSize: 24,
//                   fontWeight: FontWeight.bold,
//                 ),
//               ),
//               const SizedBox(height: 8),
//               Text(
//                 notification.time,
//                 style: TextStyle(
//                   color: Colors.white.withOpacity(0.5),
//                   fontSize: 14,
//                 ),
//               ),
//               const SizedBox(height: 24),
//               Container(
//                 width: double.infinity,
//                 padding: const EdgeInsets.all(16),
//                 decoration: BoxDecoration(
//                   color: const Color(0xFF1F1F1F),
//                   borderRadius: BorderRadius.circular(12),
//                 ),
//                 child: Text(
//                   notification.details,
//                   style: TextStyle(
//                     color: Colors.white.withOpacity(0.9),
//                     fontSize: 16,
//                     height: 1.6,
//                   ),
//                 ),
//               ),
//               const SizedBox(height: 24),
//               SizedBox(
//                 width: double.infinity,
//                 child: ElevatedButton(
//                   onPressed: () {
//                     Navigator.pop(context);
//                   },
//                   style: ElevatedButton.styleFrom(
//                     backgroundColor: Colors.red,
//                     padding: const EdgeInsets.symmetric(vertical: 16),
//                     shape: RoundedRectangleBorder(
//                       borderRadius: BorderRadius.circular(8),
//                     ),
//                   ),
//                   child: const Text(
//                     'Got it',
//                     style: TextStyle(
//                       color: Colors.white,
//                       fontSize: 16,
//                       fontWeight: FontWeight.bold,
//                     ),
//                   ),
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }

// class NotificationItem {
//   final String title;
//   final String message;
//   final String time;
//   bool isRead;
//   final IconData icon;
//   final String details;

//   NotificationItem({
//     required this.title,
//     required this.message,
//     required this.time,
//     required this.isRead,
//     required this.icon,
//     required this.details,
//   });
// }




import 'package:flutter/material.dart';

// ===== Models =====
class Movie {
  final String id;
  final String title;
  final String genre;
  final String imageUrl;
  final double rating;
  final String releaseDate;

  Movie({
    required this.id,
    required this.title,
    required this.genre,
    required this.imageUrl,
    required this.rating,
    required this.releaseDate,
  });
}

class UserPreferences {
  final List<String> favoriteGenres;
  final List<String> watchedMovieIds;
  final List<String> followedMovieIds;
  final bool notificationsEnabled;
  final List<String> notificationGenres;

  UserPreferences({
    required this.favoriteGenres,
    required this.watchedMovieIds,
    required this.followedMovieIds,
    this.notificationsEnabled = true,
    required this.notificationGenres,
  });
}

class SmartNotification {
  final String id;
  final String title;
  final String message;
  final String time;
  bool isRead;
  final IconData icon;
  final String details;
  final NotificationType type;
  final String? movieId;
  final String? genre;
  final Movie? relatedMovie;

  SmartNotification({
    required this.id,
    required this.title,
    required this.message,
    required this.time,
    required this.isRead,
    required this.icon,
    required this.details,
    required this.type,
    this.movieId,
    this.genre,
    this.relatedMovie,
  });
}

enum NotificationType {
  newMovie,
  genreRecommendation,
  followedMovieUpdate,
  personalizedPick,
  trending,
  watchlistReminder,
}

// ===== Notification Service =====
class SmartNotificationService {
  // จำลองการสร้างการแจ้งเตือนอัจฉริยะตามความชอบของผู้ใช้
  static List<SmartNotification> generateSmartNotifications(
    UserPreferences userPrefs,
    List<Movie> newMovies,
  ) {
    List<SmartNotification> notifications = [];

    // 1. แจ้งเตือนหนังใหม่ตามแนวที่ชอบ
    for (var movie in newMovies) {
      if (userPrefs.notificationGenres.contains(movie.genre)) {
        notifications.add(SmartNotification(
          id: 'new_${movie.id}',
          title: '🎬 ${movie.genre}ใหม่มาแล้ว!',
          message: '${movie.title} - เรตติ้ง ${movie.rating}/10',
          time: _getRandomTime(),
          isRead: false,
          icon: Icons.movie_creation,
          details:
              'หนังแนว${movie.genre}ที่คุณชื่นชอบเพิ่งมาใหม่! "${movie.title}" ได้รับคะแนนเรตติ้ง ${movie.rating}/10 จากผู้ชม\n\nเข้าฉายเมื่อ: ${movie.releaseDate}\n\nอย่าพลาดหนังดีๆ ที่เราคัดสรรมาเพื่อคุณโดยเฉพาะ!',
          type: NotificationType.newMovie,
          movieId: movie.id,
          genre: movie.genre,
          relatedMovie: movie,
        ));
      }
    }

    // 2. แจ้งเตือนหนังที่ติดตาม
    for (var movieId in userPrefs.followedMovieIds) {
      final movie = newMovies.firstWhere(
        (m) => m.id == movieId,
        orElse: () => Movie(
          id: movieId,
          title: 'หนังที่คุณติดตาม',
          genre: 'Action',
          imageUrl: '',
          rating: 8.5,
          releaseDate: 'เร็วๆ นี้',
        ),
      );

      notifications.add(SmartNotification(
        id: 'followed_$movieId',
        title: '⭐ หนังที่คุณติดตามพร้อมแล้ว!',
        message: '${movie.title} สามารถรับชมได้แล้ววันนี้',
        time: _getRandomTime(),
        isRead: false,
        icon: Icons.star,
        details:
            'ดีใจด้วย! หนังที่คุณรอคอยมาเปิดให้รับชมแล้ว\n\n"${movie.title}"\n\nคุณได้เพิ่มหนังเรื่องนี้ไว้ในรายการติดตามตั้งแต่ต้น ตอนนี้พร้อมให้คุณดูได้เลย ไม่ต้องรอแล้ว! 🎉',
        type: NotificationType.followedMovieUpdate,
        movieId: movie.id,
        relatedMovie: movie,
      ));
    }

    // 3. แนะนำส่วนตัว
    if (userPrefs.favoriteGenres.isNotEmpty) {
      final topGenre = userPrefs.favoriteGenres.first;
      notifications.add(SmartNotification(
        id: 'personal_rec_${DateTime.now().millisecondsSinceEpoch}',
        title: '💡 คัดมาแล้วสำหรับคุณ',
        message: 'หนัง$topGenreที่คุณอาจพลาด - ดูกันเลย!',
        time: '3 ชั่วโมงที่แล้ว',
        isRead: false,
        icon: Icons.recommend,
        details:
            'จากประวัติการรับชมของคุณ เราพบว่าคุณชอบหนังแนว$topGenre\n\nเราได้คัดสรรหนังยอดนิยมและหนังซ่อนเร้นในแนวนี้มาให้คุณแล้ว พร้อมรับชมได้ตอนนี้เลย!\n\n✨ อัลกอริทึม AI ของเราวิเคราะห์จากรสนิยมของคุณโดยเฉพาะ',
        type: NotificationType.personalizedPick,
        genre: topGenre,
      ));
    }

    return notifications;
  }

  static String _getRandomTime() {
    final times = [
      '10 นาทีที่แล้ว',
      '30 นาทีที่แล้ว',
      '1 ชั่วโมงที่แล้ว',
      '2 ชั่วโมงที่แล้ว',
    ];
    return times[DateTime.now().second % times.length];
  }
}

// ===== Main Notification Page =====
class SmartNotificationPage extends StatefulWidget {
  const SmartNotificationPage({super.key});

  @override
  State<SmartNotificationPage> createState() => _SmartNotificationPageState();
}

class _SmartNotificationPageState extends State<SmartNotificationPage> {
  late List<SmartNotification> notifications;
  late UserPreferences userPreferences;

  @override
  void initState() {
    super.initState();
    _initializeData();
  }

  void _initializeData() {
    // จำลองข้อมูลผู้ใช้
    userPreferences = UserPreferences(
      favoriteGenres: ['สยองขวัญ', 'แอ็คชั่น', 'ไซไฟ'],
      watchedMovieIds: ['1', '2', '3'],
      followedMovieIds: ['movie_5', 'movie_6'],
      notificationGenres: ['สยองขวัญ', 'แอ็คชั่น', 'ไซไฟ'],
    );

    // จำลองหนังใหม่
    final newMovies = [
      Movie(
        id: 'movie_1',
        title: 'The Haunted Manor',
        genre: 'สยองขวัญ',
        imageUrl: 'https://placeholder.com/movie1.jpg',
        rating: 8.7,
        releaseDate: '15 ต.ค. 2025',
      ),
      Movie(
        id: 'movie_2',
        title: 'Cyber Revolution',
        genre: 'ไซไฟ',
        imageUrl: 'https://placeholder.com/movie2.jpg',
        rating: 9.1,
        releaseDate: '20 ต.ค. 2025',
      ),
      Movie(
        id: 'movie_3',
        title: 'Thunder Strike',
        genre: 'แอ็คชั่น',
        imageUrl: 'https://placeholder.com/movie3.jpg',
        rating: 8.3,
        releaseDate: '18 ต.ค. 2025',
      ),
      Movie(
        id: 'movie_5',
        title: 'Dune: Part Three',
        genre: 'ไซไฟ',
        imageUrl: 'https://placeholder.com/movie5.jpg',
        rating: 9.5,
        releaseDate: 'วันนี้',
      ),
    ];

    // สร้างการแจ้งเตือนอัจฉริยะ
    notifications = SmartNotificationService.generateSmartNotifications(
      userPreferences,
      newMovies,
    );

    // เพิ่มการแจ้งเตือนทั่วไป
    notifications.addAll([
      SmartNotification(
        id: 'trending_1',
        title: '🔥 กำลังฮิตตอนนี้',
        message: 'Top 10 หนังยอดนิยมประจำสัปดาห์',
        time: '5 ชั่วโมงที่แล้ว',
        isRead: true,
        icon: Icons.trending_up,
        details:
            'อัปเดตรายการหนังยอดนิยม 10 อันดับแรกของสัปดาห์นี้!\n\n🎬 คนดูมากที่สุด\n🌟 เรตติ้งสูงสุด\n💬 พูดถึงมากที่สุดในโซเชียล\n\nมาดูกันว่าหนังไหนติดอันดับบ้าง!',
        type: NotificationType.trending,
      ),
      SmartNotification(
        id: 'reminder_1',
        title: '📝 รายการรอชมของคุณ',
        message: 'คุณมี 5 เรื่องที่ยังไม่ได้ดู - ดูกันเลย!',
        time: '1 วันที่แล้ว',
        isRead: true,
        icon: Icons.playlist_play,
        details:
            'คุณมีหนังในรายการรอชมที่ยังไม่ได้เปิดดูอยู่ 5 เรื่อง\n\nหนังดีๆ กำลังรอคุณอยู่! อย่าลืมนำกลับมาดูในเวลาว่างนะคะ\n\n💡 เคล็ดลับ: คุณสามารถตั้งเวลาเตือนสำหรับหนังที่อยากดูได้',
        type: NotificationType.watchlistReminder,
      ),
    ]);
  }

  @override
  Widget build(BuildContext context) {
    final unreadCount = notifications.where((n) => !n.isRead).length;

    return Scaffold(
      backgroundColor: const Color(0xFF121212),
      appBar: AppBar(
        backgroundColor: const Color(0xFF1F1F1F),
        elevation: 0,
        automaticallyImplyLeading: false,
        title: Row(
          children: [
            const Text(
              'การแจ้งเตือน',
              style: TextStyle(
                color: Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            if (unreadCount > 0) ...[
              const SizedBox(width: 8),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                decoration: BoxDecoration(
                  color: Colors.red,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  '$unreadCount',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ],
        ),
        actions: [
          IconButton(
            onPressed: () {
              _showNotificationSettings(context);
            },
            icon: const Icon(Icons.settings, color: Colors.white),
          ),
          TextButton(
            onPressed: () {
              setState(() {
                for (var notification in notifications) {
                  notification.isRead = true;
                }
              });
            },
            child: const Text(
              'อ่านทั้งหมด',
              style: TextStyle(
                color: Colors.red,
                fontSize: 14,
              ),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          // Smart Insights Banner
          Container(
            margin: const EdgeInsets.all(16),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Colors.red.withOpacity(0.3),
                  Colors.purple.withOpacity(0.3),
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: Colors.red.withOpacity(0.3),
                width: 1,
              ),
            ),
            child: Row(
              children: [
                const Icon(Icons.auto_awesome, color: Colors.red, size: 32),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'การแจ้งเตือนอัจฉริยะ',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'คัดสรรมาเฉพาะคุณตามความชอบ',
                        style: TextStyle(
                          color: Colors.white.withOpacity(0.7),
                          fontSize: 14,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          // Notification List
          Expanded(
            child: notifications.isEmpty
                ? _buildEmptyState()
                : ListView.builder(
                    itemCount: notifications.length,
                    itemBuilder: (context, index) {
                      final notification = notifications[index];
                      return _buildNotificationItem(notification, index);
                    },
                  ),
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.notifications_off_outlined,
            size: 80,
            color: Colors.white.withOpacity(0.3),
          ),
          const SizedBox(height: 16),
          Text(
            'ยังไม่มีการแจ้งเตือน',
            style: TextStyle(
              color: Colors.white.withOpacity(0.6),
              fontSize: 18,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'เราจะแจ้งเตือนเมื่อมีหนังใหม่ที่คุณชอบ',
            style: TextStyle(
              color: Colors.white.withOpacity(0.4),
              fontSize: 14,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNotificationItem(SmartNotification notification, int index) {
    return Dismissible(
      key: Key(notification.id),
      background: Container(
        color: Colors.red,
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.only(right: 20),
        child: const Icon(Icons.delete, color: Colors.white),
      ),
      direction: DismissDirection.endToStart,
      onDismissed: (direction) {
        setState(() {
          notifications.removeAt(index);
        });
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('ลบการแจ้งเตือนแล้ว'),
            duration: Duration(seconds: 2),
          ),
        );
      },
      child: InkWell(
        onTap: () {
          setState(() {
            notification.isRead = true;
          });
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => NotificationDetailPage(
                notification: notification,
                onMovieAction: () {
                  // จำลองการไปหน้าหนัง
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('กำลังเปิดหนัง...'),
                      duration: Duration(seconds: 1),
                    ),
                  );
                },
              ),
            ),
          );
        },
        child: Container(
          color: notification.isRead
              ? Colors.transparent
              : const Color(0xFF1F1F1F),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  gradient: _getGradientForType(notification.type),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  notification.icon,
                  color: Colors.white,
                  size: 24,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      notification.title,
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: notification.isRead
                            ? FontWeight.normal
                            : FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      notification.message,
                      style: TextStyle(
                        color: Colors.white.withOpacity(0.7),
                        fontSize: 14,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      notification.time,
                      style: TextStyle(
                        color: Colors.white.withOpacity(0.5),
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),
              Column(
                children: [
                  if (!notification.isRead)
                    Container(
                      width: 8,
                      height: 8,
                      decoration: const BoxDecoration(
                        color: Colors.red,
                        shape: BoxShape.circle,
                      ),
                    ),
                  const SizedBox(height: 8),
                  Icon(
                    Icons.chevron_right,
                    color: Colors.white.withOpacity(0.5),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  LinearGradient _getGradientForType(NotificationType type) {
    switch (type) {
      case NotificationType.newMovie:
        return LinearGradient(
          colors: [Colors.red.withOpacity(0.8), Colors.orange.withOpacity(0.8)],
        );
      case NotificationType.followedMovieUpdate:
        return LinearGradient(
          colors: [Colors.purple.withOpacity(0.8), Colors.pink.withOpacity(0.8)],
        );
      case NotificationType.personalizedPick:
        return LinearGradient(
          colors: [Colors.blue.withOpacity(0.8), Colors.cyan.withOpacity(0.8)],
        );
      default:
        return LinearGradient(
          colors: [Colors.red.withOpacity(0.6), Colors.red.withOpacity(0.4)],
        );
    }
  }

  void _showNotificationSettings(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: const Color(0xFF1F1F1F),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => NotificationSettingsSheet(
        userPreferences: userPreferences,
        onSave: (newPrefs) {
          setState(() {
            userPreferences = newPrefs;
            _initializeData();
          });
        },
      ),
    );
  }
}

// ===== Notification Detail Page =====
class NotificationDetailPage extends StatelessWidget {
  final SmartNotification notification;
  final VoidCallback? onMovieAction;

  const NotificationDetailPage({
    super.key,
    required this.notification,
    this.onMovieAction,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF121212),
      appBar: AppBar(
        backgroundColor: const Color(0xFF1F1F1F),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'รายละเอียด',
          style: TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  width: 80,
                  height: 80,
                  decoration: BoxDecoration(
                    gradient: _getGradientForType(notification.type),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    notification.icon,
                    color: Colors.white,
                    size: 40,
                  ),
                ),
              ),
              const SizedBox(height: 24),
              Text(
                notification.title,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                notification.time,
                style: TextStyle(
                  color: Colors.white.withOpacity(0.5),
                  fontSize: 14,
                ),
              ),
              const SizedBox(height: 24),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: const Color(0xFF1F1F1F),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  notification.details,
                  style: TextStyle(
                    color: Colors.white.withOpacity(0.9),
                    fontSize: 16,
                    height: 1.6,
                  ),
                ),
              ),
              if (notification.relatedMovie != null) ...[
                const SizedBox(height: 24),
                _buildMovieCard(notification.relatedMovie!),
              ],
              const SizedBox(height: 24),
              Row(
                children: [
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF2F2F2F),
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      child: const Text(
                        'ปิด',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                  if (notification.relatedMovie != null) ...[
                    const SizedBox(width: 12),
                    Expanded(
                      flex: 2,
                      child: ElevatedButton(
                        onPressed: () {
                          if (onMovieAction != null) {
                            onMovieAction!();
                          }
                          Navigator.pop(context);
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.red,
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                        child: const Text(
                          '▶ ดูเลย',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildMovieCard(Movie movie) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF1F1F1F),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: Colors.red.withOpacity(0.3),
          width: 1,
        ),
      ),
      child: Row(
        children: [
          Container(
            width: 80,
            height: 120,
            decoration: BoxDecoration(
              color: Colors.grey[800],
              borderRadius: BorderRadius.circular(8),
            ),
            child: const Icon(
              Icons.movie,
              color: Colors.white,
              size: 40,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  movie.title,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.red.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Text(
                    movie.genre,
                    style: const TextStyle(
                      color: Colors.red,
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    const Icon(Icons.star, color: Colors.amber, size: 16),
                    const SizedBox(width: 4),
                    Text(
                      '${movie.rating}/10',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  LinearGradient _getGradientForType(NotificationType type) {
    switch (type) {
      case NotificationType.newMovie:
        return LinearGradient(
          colors: [Colors.red.withOpacity(0.8), Colors.orange.withOpacity(0.8)],
        );
      case NotificationType.followedMovieUpdate:
        return LinearGradient(
          colors: [Colors.purple.withOpacity(0.8), Colors.pink.withOpacity(0.8)],
        );
      case NotificationType.personalizedPick:
        return LinearGradient(
          colors: [Colors.blue.withOpacity(0.8), Colors.cyan.withOpacity(0.8)],
        );
      default:
        return LinearGradient(
          colors: [Colors.red.withOpacity(0.6), Colors.red.withOpacity(0.4)],
        );
    }
  }
}

// ===== Notification Settings Sheet =====
class NotificationSettingsSheet extends StatefulWidget {
  final UserPreferences userPreferences;
  final Function(UserPreferences) onSave;

  const NotificationSettingsSheet({
    super.key,
    required this.userPreferences,
    required this.onSave,
  });

  @override
  State<NotificationSettingsSheet> createState() =>
      _NotificationSettingsSheetState();
}

class _NotificationSettingsSheetState extends State<NotificationSettingsSheet> {
  late List<String> selectedGenres;
  final List<String> availableGenres = [
    'สยองขวัญ',
    'แอ็คชั่น',
    'ไซไฟ',
    'คอมเมดี้',
    'โรแมนติก',
    'ดราม่า',
    'ผจญภัย',
    'แฟนตาซี',
    'ระทึกขวัญ',
    'อนิเมชั่น',
  ];

  @override
  void initState() {
    super.initState();
    selectedGenres = List.from(widget.userPreferences.notificationGenres);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'ตั้งค่าการแจ้งเตือน',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              IconButton(
                onPressed: () => Navigator.pop(context),
                icon: const Icon(Icons.close, color: Colors.white),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            'เลือกแนวหนังที่คุณสนใจ',
            style: TextStyle(
              color: Colors.white.withOpacity(0.7),
              fontSize: 14,
            ),
          ),
          const SizedBox(height: 24),
          Expanded(
            child: GridView.builder(
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 2.5,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
              ),
              itemCount: availableGenres.length,
              itemBuilder: (context, index) {
                final genre = availableGenres[index];
                final isSelected = selectedGenres.contains(genre);

                return InkWell(
                  onTap: () {
                    setState(() {
                      if (isSelected) {
                        selectedGenres.remove(genre);
                      } else {
                        selectedGenres.add(genre);
                      }
                    });
                  },
                  child: Container(
                    decoration: BoxDecoration(
                      color: isSelected
                          ? Colors.red
                          : const Color(0xFF2F2F2F),
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(
                        color: isSelected
                            ? Colors.red
                            : Colors.white.withOpacity(0.2),
                        width: 1,
                      ),
                    ),
                    child: Center(
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          if (isSelected)
                            const Icon(
                              Icons.check_circle,
                              color: Colors.white,
                              size: 16,
                            ),
                          if (isSelected) const SizedBox(width: 8),
                          Text(
                            genre,
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 14,
                              fontWeight: isSelected
                                  ? FontWeight.bold
                                  : FontWeight.normal,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.blue.withOpacity(0.1),
              borderRadius: BorderRadius.circular(8),
              border: Border.all(
                color: Colors.blue.withOpacity(0.3),
                width: 1,
              ),
            ),
            child: Row(
              children: [
                const Icon(Icons.info_outline, color: Colors.blue, size: 20),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    'เลือก ${selectedGenres.length} แนว - เราจะแจ้งเตือนเฉพาะหนังที่คุณชอบ',
                    style: const TextStyle(
                      color: Colors.blue,
                      fontSize: 12,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {
                final newPrefs = UserPreferences(
                  favoriteGenres: widget.userPreferences.favoriteGenres,
                  watchedMovieIds: widget.userPreferences.watchedMovieIds,
                  followedMovieIds: widget.userPreferences.followedMovieIds,
                  notificationGenres: selectedGenres,
                );
                widget.onSave(newPrefs);
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('✅ บันทึกการตั้งค่าเรียบร้อย'),
                    duration: Duration(seconds: 2),
                    backgroundColor: Colors.green,
                  ),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              child: const Text(
                'บันทึกการตั้งค่า',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}