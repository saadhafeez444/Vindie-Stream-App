import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_pdfview/flutter_pdfview.dart';
import 'package:path_provider/path_provider.dart';


import '../../model/book_model_class.dart';
import '../content_detail_book_info_screen/content_detail_book_info_screen.dart';


class BookListScreen extends StatefulWidget {
  const BookListScreen({super.key});

  @override
  State<BookListScreen> createState() => _BookListScreenState();
}

class _BookListScreenState extends State<BookListScreen> {
  List<Book> books = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    prepareBooks();
  }

  Future<String> loadPdfFromAssets(String assetPath, String filename) async {
    final byteData = await rootBundle.load(assetPath);
    final file = File('${(await getTemporaryDirectory()).path}/$filename');
    await file.writeAsBytes(byteData.buffer.asUint8List(), flush: true);
    return file.path;
  }

  Future<void> prepareBooks() async {
    String mainPdf = await loadPdfFromAssets('assets/sample.pdf', 'main1.pdf');
    List<String> trailers = [];
    for (int i = 2; i <= 5; i++) {
      trailers.add(await loadPdfFromAssets('assets/sample.pdf', 'trailer$i.pdf'));
    }
    List<String> seasons = [];
    for (int i = 6; i <= 9; i++) {
      seasons.add(await loadPdfFromAssets('assets/sample.pdf', 'season$i.pdf'));
    }
    List<String> episodes = [];
    for (int i = 10; i <= 12; i++) {
      episodes.add(await loadPdfFromAssets('assets/sample.pdf', 'episode$i.pdf'));
    }

    setState(() {
      books = [
        Book(
          bookImg: 'assets/images/trending3.jpg',
          title: "The Face of the Moon",
          localPath: mainPdf,
          introduction: "The people of Anatolia were forced...",
          cast: ['Christian Bale', 'Heath Ledger'],
          director: 'Director A',
          writer: 'Writer A',
          imdbRating: '9.0',
          duration: '1h 34m',
          releaseDate: '2021-07-15',
          genres: ['Action', 'Drama'],
          languages: ['English', 'Urdu'],
          subtitles: ['English', 'Urdu'],
          tags: ['IMAX', '4K'],
          trailers: trailers,
          seasons: seasons,
          episodes: episodes,
        ),
        Book(
          bookImg: 'assets/images/upcoming1.jpg',
          title: "Cosmos of Time",
          localPath: mainPdf,
          introduction: "The people of Anatolia were forced...",
          cast: ['Christian Bale', 'Heath Ledger'],
          director: 'Director A',
          writer: 'Writer A',
          imdbRating: '9.0',
          duration: '1h 34m',
          releaseDate: '2021-07-15',
          genres: ['Action', 'Drama'],
          languages: ['English', 'Urdu'],
          subtitles: ['English', 'Urdu'],
          tags: ['IMAX', '4K'],
          trailers: trailers,
          seasons: seasons,
          episodes: episodes,
        ),
        Book(
          bookImg: 'assets/images/ebook3.jpg',
          title: "Conscious Endurance",
          localPath: mainPdf,
          introduction: "The people of Anatolia were forced...",
          cast: ['Christian Bale', 'Heath Ledger'],
          director: 'Director A',
          writer: 'Writer A',
          imdbRating: '9.0',
          duration: '1h 34m',
          releaseDate: '2021-07-15',
          genres: ['Action', 'Drama'],
          languages: ['English', 'Urdu'],
          subtitles: ['English', 'Urdu'],
          tags: ['IMAX', '4K'],
          trailers: trailers,
          seasons: seasons,
          episodes: episodes,
        ),
        Book(
          bookImg: 'assets/images/suspense1.jpg',
          title: "Qalandar: Earth Needed A Superhero",
          localPath: mainPdf,
          introduction: "The people of Anatolia were forced...",
          cast: ['Christian Bale', 'Heath Ledger'],
          director: 'Director A',
          writer: 'Writer A',
          imdbRating: '9.0',
          duration: '1h 34m',
          releaseDate: '2021-07-15',
          genres: ['Action', 'Drama'],
          languages: ['English', 'Urdu'],
          subtitles: ['English', 'Urdu'],
          tags: ['IMAX', '4K'],
          trailers: trailers,
          seasons: seasons,
          episodes: episodes,
        ),
        Book(
          bookImg: 'assets/images/suspense2.jpg',
          title: "Divided Species",
          localPath: mainPdf,
          introduction: "The people of Anatolia were forced...",
          cast: ['Christian Bale', 'Heath Ledger'],
          director: 'Director A',
          writer: 'Writer A',
          imdbRating: '9.0',
          duration: '1h 34m',
          releaseDate: '2021-07-15',
          genres: ['Action', 'Drama'],
          languages: ['English', 'Urdu'],
          subtitles: ['English', 'Urdu'],
          tags: ['IMAX', '4K'],
          trailers: trailers,
          seasons: seasons,
          episodes: episodes,
        ),
        Book(
          bookImg: 'assets/images/suspense5.jpg',
          title: "Spectacle of a Deceit – True Story",
          localPath: mainPdf,
          introduction: "The people of Anatolia were forced...",
          cast: ['Christian Bale', 'Heath Ledger'],
          director: 'Director A',
          writer: 'Writer A',
          imdbRating: '9.0',
          duration: '1h 34m',
          releaseDate: '2021-07-15',
          genres: ['Action', 'Drama'],
          languages: ['English', 'Urdu'],
          subtitles: ['English', 'Urdu'],
          tags: ['IMAX', '4K'],
          trailers: trailers,
          seasons: seasons,
          episodes: episodes,
        ),
        Book(
          bookImg: 'assets/images/fantasy7.jpg',
          title: "Murder Mystery 1",
          localPath: mainPdf,
          introduction: "The people of Anatolia were forced...",
          cast: ['Christian Bale', 'Heath Ledger'],
          director: 'Director A',
          writer: 'Writer A',
          imdbRating: '9.0',
          duration: '1h 34m',
          releaseDate: '2021-07-15',
          genres: ['Action', 'Drama'],
          languages: ['English', 'Urdu'],
          subtitles: ['English', 'Urdu'],
          tags: ['IMAX', '4K'],
          trailers: trailers,
          seasons: seasons,
          episodes: episodes,
        ),

        Book(
          bookImg: 'assets/images/life.jpg',
          title: "Life Lessons",
          localPath: mainPdf,
          introduction: "The people of Anatolia were forced...",
          cast: ['Christian Bale', 'Heath Ledger'],
          director: 'Director A',
          writer: 'Writer A',
          imdbRating: '9.0',
          duration: '1h 34m',
          releaseDate: '2021-07-15',
          genres: ['Action', 'Drama'],
          languages: ['English', 'Urdu'],
          subtitles: ['English', 'Urdu'],
          tags: ['IMAX', '4K'],
          trailers: trailers,
          seasons: seasons,
          episodes: episodes,
        ),

      ];
      isLoading = false;
    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
   backgroundColor: Colors.white,
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : Padding(
        padding: const EdgeInsets.only(left: 8.0, right: 8.0, top: 8.0, bottom: 75),
        child: GridView.builder(
          itemCount: books.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 10,
            mainAxisSpacing: 10,
            childAspectRatio: 0.80,
          ),
          itemBuilder: (context, index) {
            final book = books[index];
            return GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => ContentDetailBookInfoScreen(book: book),
                  ),
                );
              },
              child: Container(
                decoration: BoxDecoration(
                  color: const Color(0xffE3E4F1),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Expanded(
                      child: ClipRRect(
                        borderRadius: const BorderRadius.vertical(top: Radius.circular(10)),
                        child: Image.asset(
                          book.bookImg,
                          fit: BoxFit.fill,
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Text(
                        book.title,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),

                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }

}



class PDFViewerScreen extends StatelessWidget {
  final String pdfPath;
  const PDFViewerScreen({super.key, required this.pdfPath});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("PDF Viewer")),
      body: PDFView(
        filePath: pdfPath,
        enableSwipe: true,
        pageFling: true,
      ),
    );
  }
}
