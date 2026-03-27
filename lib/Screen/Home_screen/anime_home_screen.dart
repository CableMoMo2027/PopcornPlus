// import 'package:flutter/material.dart';


// class AnimeHomeScreen extends StatelessWidget {
//   const AnimeHomeScreen({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: const Color(0xFF121212),
//       body: SafeArea(
//         child: SingleChildScrollView(
//           padding: const EdgeInsets.all(16.0),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               // Top Navigation
//               Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 children: [
//                   Container(
//                     padding: const EdgeInsets.all(8),
//                     decoration: BoxDecoration(
//                       color: const Color.fromARGB(255, 255, 255, 255),
//                       borderRadius: BorderRadius.circular(12),
//                     ),
//                     child: const Icon(Icons.menu, color: Colors.black),
//                   ),
//                   Container(
//                     padding: const EdgeInsets.all(8),
//                     decoration: BoxDecoration(
//                       color: const Color(0xFF2A2A2A),
//                       borderRadius: BorderRadius.circular(12),
//                     ),
//                     child: const Icon(Icons.notifications_outlined, color: Colors.white),
//                   ),
//                 ],
//               ),
              
//               const SizedBox(height: 24),
              
//               // Featured Anime Card (Demon Slayer)
//               Container(
//                 height: 320,
//                 decoration: BoxDecoration(
//                   borderRadius: BorderRadius.circular(20),
//                   image: const DecorationImage(
//                     image: NetworkImage(
//                       'https://images.immediate.co.uk/production/volatile/sites/3/2025/03/DSICDateAnnouncementKV2x3UK-1-Cropped-5bb23a9.png?resize=1366,910',
//                     ),
//                     fit: BoxFit.cover,
//                   ),
//                 ),
//                 child: Container(
//                   decoration: BoxDecoration(
//                     borderRadius: BorderRadius.circular(20),
//                     gradient: LinearGradient(
//                       begin: Alignment.topCenter,
//                       end: Alignment.bottomCenter,
//                       colors: [
//                         Colors.transparent,
//                         Colors.black.withOpacity(0.8),
//                       ],
//                     ),
//                   ),
//                   child: Stack(
//                     children: [
//                       // Top Logo
//                       Positioned(
//                         top: 16,
//                         left: 16,
//                         child: Container(
//                           padding: const EdgeInsets.all(8),
//                           decoration: BoxDecoration(
//                             color: Colors.white,
//                             borderRadius: BorderRadius.circular(8),
//                           ),
//                           child: const Text(
//                             'New',
//                             style: TextStyle(
//                               color: Colors.black,
//                               fontWeight: FontWeight.bold,
//                               fontSize: 18,
//                             ),
//                           ),
//                         ),
//                       ),
                      
//                       // Content
//                       Positioned(
//                         bottom: 16,
//                         left: 16,
//                         right: 16,
//                         child: Column(
//                           crossAxisAlignment: CrossAxisAlignment.start,
//                           children: [
//                             const Text(
//                               'DEMON\nSLAYER',
//                               style: TextStyle(
//                                 color: Colors.white,
//                                 fontSize: 32,
//                                 fontWeight: FontWeight.bold,
//                                 height: 0.9,
//                               ),
//                             ),
//                             const SizedBox(height: 8),
//                             Text(
//                               'Demon Slayer Infinity Castle ›',
//                               style: TextStyle(
//                                 color: Colors.white.withOpacity(0.8),
//                                 fontSize: 16,
//                               ),
//                             ),
//                           ],
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//               ),
              
//               const SizedBox(height: 32),
              
//               // Continue Watching Section
//               Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 children: [
//                   const Text(
//                     'Continue Watching',
//                     style: TextStyle(
//                       color: Colors.white,
//                       fontSize: 20,
//                       fontWeight: FontWeight.bold,
//                     ),
//                   ),
//                   Text(
//                     'See all 24 ›',
//                     style: TextStyle(
//                       color: Colors.white.withOpacity(0.6),
//                       fontSize: 14,
//                     ),
//                   ),
//                 ],
//               ),
              
//               const SizedBox(height: 16),
              
//           // Continue Watching Horizontal List
//           SizedBox(
//             height: 200,
//             child: ListView.builder(
//               scrollDirection: Axis.horizontal,
//               itemCount: 7,
//               itemBuilder: (context, index) {
//                 final animeList = [
//                   {'title': 'Attack on Titan', 'subtitle': 'Season 3 Episode 2', 'image': 'https://f.ptcdn.info/308/072/000/qn6t4lif1QHkxjajDw-o.jpg'},
//                   {'title': 'One Piece', 'subtitle': 'Episode 1140', 'image': 'https://static.beebom.com/wp-content/uploads/2023/11/official-poster.jpg?w=530'},
//                   {'title': 'My Hero Academia', 'subtitle': 'Season 7 Episode 8', 'image': 'https://m.media-amazon.com/images/S/pv-target-images/2d91f2d189f181e31a98bd6573977619ed1e0b8425905b8ba2df17ad6b4ccb07.jpg'},
//                   {'title': 'Jujutsu Kaisen', 'subtitle': 'Season 2 Episode 12', 'image': 'https://static.wikia.nocookie.net/jujutsu-kaisen/images/e/e2/Anime_Key_Visual_12.png/revision/latest/scale-to-width-down/1200?cb=20230903230129'},
//                   {'title': 'Chainsaw Man', 'subtitle': 'Episode 5', 'image': 'https://www.bloggang.com/data/i/iamzeon/picture/1659702974.jpg'},
//                   {'title': 'one punch man', 'subtitle': 'Episode 9', 'image': 'https://www.animeseven.com/upload/9638355b86398bccc2f5145330592542.jpg'},
//                   {'title': 'Delicious in Dungeon', 'subtitle': 'Episode 8', 'image': 'https://m.media-amazon.com/images/M/MV5BNmU3ZGFhMmYtNzczYy00NTE0LThkYjgtNWFiYTY2NzRkM2QzXkEyXkFqcGc@._V1_.jpg'},
//                 ];

//                 final anime = animeList[index];

//                 return Container(
//                   width: 160,
//                   margin: const EdgeInsets.only(right: 16),
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Container(
//                         height: 120,
//                         decoration: BoxDecoration(
//                           borderRadius: BorderRadius.circular(12),
//                           image: DecorationImage(
//                             image: NetworkImage(anime['image']!),
//                             fit: BoxFit.cover,
//                           ),
//                         ),
//                         child: Container(
//                           decoration: BoxDecoration(
//                             borderRadius: BorderRadius.circular(12),
//                             gradient: LinearGradient(
//                               begin: Alignment.topCenter,
//                               end: Alignment.bottomCenter,
//                               colors: [
//                                 Colors.transparent,
//                                 const Color.fromARGB(255, 0, 0, 0).withOpacity(0.4),
//                               ],
//                             ),
//                           ),
//                           child: const Align(
//                             alignment: Alignment.center,
//                             child: Icon(
//                               Icons.play_circle_fill,
//                               color: Colors.white,
//                               size: 40,
//                             ),
//                           ),
//                         ),
//                       ),
//                       const SizedBox(height: 8),
//                       Text(
//                         anime['title']!,
//                         style: const TextStyle(
//                           color: Colors.white,
//                           fontSize: 14,
//                           fontWeight: FontWeight.bold,
//                         ),
//                         maxLines: 1,
//                         overflow: TextOverflow.ellipsis,
//                       ),
//                       const SizedBox(height: 4),
//                       Text(
//                         anime['subtitle']!,
//                         style: TextStyle(
//                           color: Colors.white.withOpacity(0.6),
//                           fontSize: 12,
//                         ),
//                         maxLines: 1,
//                         overflow: TextOverflow.ellipsis,
//                       ),
//                     ],
//                   ),
//                 );
//               },
//             ),
//           ),
          
//           const SizedBox(height: 32),
          
//           // Upcoming Section
//           Row(
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             children: [
//               const Text(
//                 'Upcoming',
//                 style: TextStyle(
//                   color: Colors.white,
//                   fontSize: 20,
//                   fontWeight: FontWeight.bold,
//                 ),
//               ),
//               Text(
//                 'See all ›',
//                 style: TextStyle(
//                   color: Colors.white.withOpacity(0.6),
//                   fontSize: 14,
//                 ),
//               ),
//             ],
//           ),
          
//           const SizedBox(height: 16),
          
//           // Upcoming Horizontal List
//           SizedBox(
//             height: 180,
//             child: ListView.builder(
//               scrollDirection: Axis.horizontal,
//               itemCount: 8,
//               itemBuilder: (context, index) {
//                 final upcomingList = [
//                   'https://u.livechart.me/anime/12236/poster_image/c9c728d23a8a7e7ab7653e144d3295ba.webp/large.jpg',
//                   'https://u.livechart.me/anime/13245/poster_image/f6badca88e962d943b31a9bf5c352005.webp/large.jpg',
//                   'https://u.livechart.me/anime/12692/poster_image/83449c689498000bc686eda7082b1bd4.webp/large.jpg',
//                   'https://u.livechart.me/anime/12882/poster_image/f712732196e0ac801b6e7b749396e5c4.webp/large.jpg',
//                   'https://u.livechart.me/anime/12459/poster_image/dfc50931897111ad358e956f40018e6c.webp/large.jpg',
//                   'https://u.livechart.me/anime/12651/poster_image/9067476d2f486f0e4be41e37d59ad1d2.webp/large.jpg',
//                   'https://u.livechart.me/anime/12388/poster_image/63032e766b50c33746837d154c35c4a5.webp/large.jpg',
//                   'https://u.livechart.me/anime/12697/poster_image/f9851587661198d1decac4bdaa590671.webp/large.jpg',
//                 ];
                
//                 return Container(
//                   width: 120,
//                   margin: const EdgeInsets.only(right: 12),
//                   decoration: BoxDecoration(
//                     borderRadius: BorderRadius.circular(12),
//                     image: DecorationImage(
//                       image: NetworkImage(upcomingList[index % upcomingList.length]),
//                       fit: BoxFit.cover,
//                     ),
//                   ),
//                   child: Container(
//                     decoration: BoxDecoration(
//                       borderRadius: BorderRadius.circular(12),
//                       gradient: LinearGradient(
//                         begin: Alignment.topCenter,
//                         end: Alignment.bottomCenter,
//                         colors: [
//                           Colors.transparent,
//                           Colors.black.withOpacity(0.6),
//                         ],
//                       ),
//                     ),
//                   ),
//                 );
//               },
//             ),
//           ),
              
//                         const SizedBox(height: 20),
//                       ],
//                     ),
//                   ),
//                 ),
//               );
//             }
//           }

