import 'package:flutter/material.dart';

import '../profile_screen/profile_screen_light.dart';

import 'package:flutter/widgets.dart';


// class WatchlistScreen extends StatefulWidget {
//   final List<MovieProfile> watchlist;
//
//   const WatchlistScreen({Key? key, required this.watchlist}) : super(key: key);
//
//   @override
//   State<WatchlistScreen> createState() => _WatchlistScreenState();
// }
//
// class _WatchlistScreenState extends State<WatchlistScreen> {
//   late List<MovieProfile> _filteredWatchlist;
//   final TextEditingController _searchController = TextEditingController();
//
//   @override
//   void initState() {
//     super.initState();
//
//     _filteredWatchlist = widget.watchlist;
//     _searchController.addListener(_filterWatchlist);
//   }
//
//   @override
//   void didUpdateWidget(covariant WatchlistScreen oldWidget) {
//     super.didUpdateWidget(oldWidget);
//
//     if (widget.watchlist != oldWidget.watchlist) {
//       _filteredWatchlist = widget.watchlist;
//       _filterWatchlist(); // Re-apply the filter after the update
//     }
//   }
//
//   @override
//   void dispose() {
//     _searchController.removeListener(_filterWatchlist);
//     _searchController.dispose();
//     super.dispose();
//   }
//
//   void _filterWatchlist() {
//     final query = _searchController.text.toLowerCase();
//     setState(() {
//       _filteredWatchlist = widget.watchlist.where((movie) {
//         return movie.title.toLowerCase().contains(query);
//       }).toList();
//     });
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.white,
//       appBar: AppBar(
//         backgroundColor: Colors.white,
//         automaticallyImplyLeading: false,
//         title: const Text(
//           'Your Watchlist',
//           style: TextStyle(
//             fontSize: 22,
//             fontWeight: FontWeight.w700,
//             color: Color(0xff2C2D54),
//           ),
//         ),
//         centerTitle: true,
//       ),
//       body: Column(
//         children: [
//           Padding(
//             padding: const EdgeInsets.all(16.0),
//             child: TextField(
//               controller: _searchController,
//               decoration: InputDecoration(
//                 hintText: 'Search your watchlist...',
//                 hintStyle: const TextStyle(color: Color(0xffA0A4C4)),
//                 prefixIcon: const Icon(Icons.search, color: Color(0xffA0A4C4)),
//                 filled: true,
//                 fillColor: const Color(0xffF0F1F5),
//                 border: OutlineInputBorder(
//                   borderRadius: BorderRadius.circular(20.0),
//                   borderSide: BorderSide.none,
//                 ),
//               ),
//               style: const TextStyle(color: Color(0xff2C2D54)),
//             ),
//           ),
//           Expanded(
//             child: _filteredWatchlist.isEmpty
//                 ? const Center(
//               child: Text(
//                 'No results found or your watchlist is empty.',
//                 style: TextStyle(color: Color(0xff7379BA)),
//               ),
//             )
//                 : GridView.builder(
//               padding: const EdgeInsets.all(8),
//               gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
//                 crossAxisCount: 3,
//                 crossAxisSpacing: 8,
//                 mainAxisSpacing: 8,
//                 childAspectRatio: 0.70,
//               ),
//               itemCount: _filteredWatchlist.length,
//               itemBuilder: (context, index) {
//                 final movie = _filteredWatchlist[index];
//                 final imageUrl = movie.moviePoster.isNotEmpty
//                     ? movie.moviePoster
//                     : 'https://images.unsplash.com/photo-1616530940355-351fabd9524b?q=80&w=435&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D';
//                 return Stack(
//                   children: [
//                     ClipRRect(
//                       borderRadius: BorderRadius.circular(8),
//                       child: Image.network(
//                         imageUrl,
//                         fit: BoxFit.cover,
//                         width: double.infinity,
//                         height: double.infinity,
//                         errorBuilder: (context, error, stackTrace) {
//                           return Container(
//                             color: Colors.grey[300],
//                             child: const Icon(Icons.error, color: Colors.red),
//                           );
//                         },
//                       ),
//                     ),
//                     Align(
//                       alignment: Alignment.bottomCenter,
//                       child: Container(
//                         width: double.infinity,
//                         padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 8),
//                         decoration: BoxDecoration(
//                           color: Colors.black.withOpacity(0.6),
//                           borderRadius: const BorderRadius.vertical(
//                             bottom: Radius.circular(8),
//                           ),
//                         ),
//                         child: Text(
//                           movie.title,
//                           textAlign: TextAlign.center,
//                           maxLines: 2,
//                           overflow: TextOverflow.ellipsis,
//                           style: const TextStyle(
//                             color: Colors.white,
//                             fontSize: 12,
//                             fontWeight: FontWeight.bold,
//                           ),
//                         ),
//                       ),
//                     ),
//                   ],
//                 );
//               },
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }










class WatchlistScreen extends StatefulWidget {
  // 1. Changed the type from MovieProfile to ContentItem
  final List<ContentItem> watchlist;

  const WatchlistScreen({Key? key, required this.watchlist}) : super(key: key);

  @override
  State<WatchlistScreen> createState() => _WatchlistScreenState();
}

class _WatchlistScreenState extends State<WatchlistScreen> {
  // 2. Changed the type from MovieProfile to ContentItem
  late List<ContentItem> _filteredWatchlist;
  final TextEditingController _searchController = TextEditingController();


  @override
  void initState() {
    super.initState();

    _filteredWatchlist = widget.watchlist;
    _searchController.addListener(_filterWatchlist);
  }

  @override
  void didUpdateWidget(covariant WatchlistScreen oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (widget.watchlist != oldWidget.watchlist) {
      // Re-initialize and re-filter if the list changes externally
      _filteredWatchlist = widget.watchlist;
      _filterWatchlist();
    }
  }

  @override
  void dispose() {
    _searchController.removeListener(_filterWatchlist);
    _searchController.dispose();
    super.dispose();
  }

  void _filterWatchlist() {
    final query = _searchController.text.toLowerCase();
    setState(() {
      _filteredWatchlist = widget.watchlist.where((item) {
        // Use 'item' for content item instead of 'movie'
        return item.title.toLowerCase().contains(query);
      }).toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        automaticallyImplyLeading: false,
        title: const Text(
          'Your Watchlist',
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.w700,
            color: Color(0xff2C2D54),
          ),
        ),
        centerTitle: true,
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: TextField(
              controller: _searchController,
              decoration: InputDecoration(
                hintText: 'Search your watchlist...',
                hintStyle: const TextStyle(color: Color(0xffA0A4C4)),
                prefixIcon: const Icon(Icons.search, color: Color(0xffA0A4C4)),
                filled: true,
                fillColor: const Color(0xffF0F1F5),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(20.0),
                  borderSide: BorderSide.none,
                ),
              ),
              style: const TextStyle(color: Color(0xff2C2D54)),
            ),
          ),
          Expanded(
            child: _filteredWatchlist.isEmpty
                ? const Center(
              child: Text(
                'No results found or your watchlist is empty.',
                style: TextStyle(color: Color(0xff7379BA)),
              ),
            )
                : GridView.builder(
              padding: const EdgeInsets.all(8),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                crossAxisSpacing: 8,
                mainAxisSpacing: 8,
                childAspectRatio: 0.70,
              ),
              itemCount: _filteredWatchlist.length,
              itemBuilder: (context, index) {
                // 3. Use 'item' instead of 'movie'
                final item = _filteredWatchlist[index];

                // 4. Safely access moviePoster (which is nullable in ContentItem)
                final imageUrl = item.moviePoster != null && item.moviePoster!.isNotEmpty
                    ? item.moviePoster!
                    : 'https://images.unsplash.com/photo-1616530940355-351fabd9524b?q=80&w=435&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D';

                return Stack(
                  children: [
                    GestureDetector(
                      onTap: () {
                        // Implement navigation to the video/movie detail screen here
                        // You can use 'item' to pass the details
                      },
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: Image.network(
                          imageUrl,
                          fit: BoxFit.cover,
                          width: double.infinity,
                          height: double.infinity,
                          errorBuilder: (context, error, stackTrace) {
                            return Container(
                              color: Colors.grey[300],
                              child: const Icon(Icons.error, color: Colors.red),
                            );
                          },
                        ),
                      ),
                    ),
                    Align(
                      alignment: Alignment.bottomCenter,
                      child: Container(
                        width: double.infinity,
                        padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 8),
                        decoration: BoxDecoration(
                          color: Colors.black.withOpacity(0.6),
                          borderRadius: const BorderRadius.vertical(
                            bottom: Radius.circular(8),
                          ),
                        ),
                        child: Text(
                          item.title, // Use item.title
                          textAlign: TextAlign.center,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}