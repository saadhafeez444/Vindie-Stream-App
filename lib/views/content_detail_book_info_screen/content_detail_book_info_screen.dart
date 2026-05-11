import 'dart:io';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_pdfview/flutter_pdfview.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../model/book_model_class.dart';
import '../../widgets/action_button.dart';
import '../../widgets/watch_list.dart';
import '../books_pdf/books.pdf.dart';
import '../specific_channel_page/specific_channel_page.dart';
import '../upload_book_screen/upload_book_screen.dart';

class ContentDetailBookInfoScreen extends StatefulWidget {
  final Book book;
  const ContentDetailBookInfoScreen({Key? key, required this.book}) : super(key: key);

  @override
  _ContentDetailBookInfoScreenState createState() => _ContentDetailBookInfoScreenState();
}

class _ContentDetailBookInfoScreenState extends State<ContentDetailBookInfoScreen> {
  // String? localPath;

  PDFViewController? _pdfViewController;
  bool isSearching = false;
  TextEditingController _searchController = TextEditingController();
  int currentPage = 0;
  int? totalPages;
  int? lastPage;

  @override
  void initState() {
    super.initState();

    loadLastPage();
    _loadSubscriptionStatus();
  }

  bool isSubscribed = false;
  bool isPlaying = false;
  int selectedTabIndex = 0;

  Future<void> _loadSubscriptionStatus() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      isSubscribed = prefs.getBool(widget.book.title) ?? false;
    });
  }

  Future<void> _toggleSubscription() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      isSubscribed = !isSubscribed;
      prefs.setBool(widget.book.title, isSubscribed);
    });
  }


  Future<void> saveLastPage() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    prefs.setInt('lastPage', currentPage);
    print('Saved last page: $currentPage');
  }

  Future<void> loadLastPage() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    setState(() {
      lastPage = prefs.getInt('lastPage') ?? 0;
      print('Loaded last page: $lastPage');
    });
  }

  void sharePDF() {
    if (widget.book.localPath.isNotEmpty) {
      Share.shareXFiles([XFile(widget.book.localPath)], text: 'Sharing PDF');
    }
  }


  void searchPage(String pageNumber) {
    final pageNum = int.tryParse(pageNumber);
    if (pageNum != null && pageNum > 0 && pageNum <= totalPages!) {

      _pdfViewController
          ?.setPage(pageNum - 1);
    }
  }

  AppBar buildAppBar() {
    return AppBar(
      elevation: 0,
      title: isSearching
          ? TextField(
        controller: _searchController,
        keyboardType: TextInputType.number,
        decoration: InputDecoration(
          hintText: 'Enter page number...',
          border: InputBorder.none,
        ),
        onSubmitted: (value) {
          searchPage(value); // Call the page search
          setState(() {
            isSearching = false; // Close search after submission
          });
        },
      )
          : Padding(
        padding: const EdgeInsets.only(top: 4.8),
        child: Text(
          'Jannat Ke Pattay',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w600,
            color: Color(0xff1E1A15),
          ),
        ),
      ),
      backgroundColor: Colors.white,
      // centerTitle: true,
      leading: IconButton(
        onPressed: () {

        },
        icon: Icon(
          Icons.arrow_back,
          color: Colors.black,
        ),
      ),
      actions: [
        IconButton(
          icon: Icon(isSearching ? Icons.close : Icons.search),
          color: Colors.black,
          onPressed: () {
            setState(() {
              isSearching = !isSearching;
              if (!isSearching) _searchController.clear();
            });
          },
        ),
        IconButton(
          icon: Icon(Icons.share),
          color: Colors.black,
          onPressed: sharePDF,
        ),
      ],
    );
  }



  Widget _buildTabContent() {
    switch (selectedTabIndex) {
      case 0:
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              ListTile(
                title: Text("Title" , style: TextStyle(fontWeight: FontWeight.bold, color: Colors.black)),
                subtitle: Text(widget.book.title),
              ),
              SizedBox(height: 10,),
              ListTile(
                title: Text("Description" ,  style: TextStyle(fontWeight: FontWeight.bold, color: Colors.black)),
                subtitle: Text(widget.book.introduction),
              ),
              const SizedBox(height: 10),
              ListTile(
                title: const Text('Cast' ,  style: TextStyle(fontWeight: FontWeight.bold, color: Colors.black)),
                subtitle: Text(widget.book.cast.join(', ')),
              ),
              const SizedBox(height: 10),
              ListTile(
                title: const Text('Director' ,  style: TextStyle(fontWeight: FontWeight.bold, color: Colors.black)),
                subtitle: Text(widget.book.director),
              ),
              const SizedBox(height: 10),
              ListTile(
                title: const Text('Writer' ,  style: TextStyle(fontWeight: FontWeight.bold, color: Colors.black)),
                subtitle: Text(widget.book.writer),
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: SizedBox(
                  width: double.infinity,
                  child: Wrap(
                    alignment:  WrapAlignment.start,
                    spacing: 10,
                    children: [
                      Chip(label: Text('IMDb: ${widget.book.imdbRating}'),
                        backgroundColor: Color(0xffE3E4F1),
                      ),
                      Chip(label: Text('Duration: ${widget.book.duration}'),
                        backgroundColor: Color(0xffE3E4F1),
                      ),
                      Chip(label: Text('Release: ${widget.book.releaseDate}'),
                        backgroundColor: Color(0xffE3E4F1),
                      ),
                    ],
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Align(
                    alignment: Alignment.centerLeft,
                    child: Text('Genres' , style: TextStyle(fontWeight: FontWeight.bold, color: Colors.black))),
              ),

              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8.0),
                child: _buildChoiceChips(widget.book.genres),
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Align(
                    alignment: Alignment.centerLeft,
                    child: Text('Languages', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.black))),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8.0),
                child: _buildChoiceChips(widget.book.languages),
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Align(
                    alignment: Alignment.centerLeft,
                    child: Text('Subtitles', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.black))),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8.0),
                child: _buildChoiceChips(widget.book.subtitles),
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Align(
                    alignment: Alignment.centerLeft,
                    child: Text('Tags' , style: TextStyle(fontWeight: FontWeight.bold, color: Colors.black))),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8.0),
                child: _buildChoiceChips(widget.book.tags),
              ),
            ],
          ),
        );

      case 1:
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.only(left: 8.0 , bottom: 8),
                child: Text(widget.book.title, style: TextStyle(fontSize: 18 , fontWeight: FontWeight.w600 ,
                color: Color(0xff2C2D54),
                ),),
              ),
              Container(
                width: double.infinity,
                height: 120,
                decoration: BoxDecoration(
                  color: Color(0xffEBEBF5),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    SizedBox(
                      width: MediaQuery.of(context).size.width * 0.5,
                      height: 120,

                      child: widget.book.localPath.isNotEmpty
                          ? PDFView(
                        filePath: widget.book.localPath,
                        enableSwipe: true,
                        pageFling: true,
                        fitPolicy: FitPolicy.BOTH,
                        onViewCreated: (PDFViewController pdfViewController) async {
                          _pdfViewController = pdfViewController;
                          if (lastPage != null) {
                            await _pdfViewController?.setPage(lastPage!);
                            print('Jumped to last saved page: $lastPage');
                          }
                        },
                        onPageChanged: (int? page, int? total) {
                          setState(() {
                            currentPage = page ?? 0;
                            totalPages = total;
                            saveLastPage();
                          });
                        },
                        onRender: (pages) {
                          setState(() {
                            totalPages = pages;
                          });
                        },
                      )
                          : const Center(child: CircularProgressIndicator()),
                    ),
                    GestureDetector(
                      onTap: (){
                        Navigator.push(context, MaterialPageRoute(builder: (context) => UploadBookScreen()));
                      },
                      child: Container(
                        padding: EdgeInsets.all(12),
                        width: MediaQuery.of(context).size.width * 0.4,
                        height: 120,
                        decoration: BoxDecoration(
                          color: Color(0xffEBEBF5),
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(widget.book.title , style: TextStyle(fontSize: 18 , fontWeight: FontWeight.w600,
                            color: Color(0xff2C2D54),
                            ),),

                            Text(widget.book.writer),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );

      default:
        return Container();
    }
  }


  @override
  void dispose() {

    super.dispose();
  }

  Widget _buildChoiceChips(List<String> options) {
    return SizedBox(
      width: double.infinity,
      child: Wrap(
        alignment: WrapAlignment.start,
        spacing: 8.0,
        children: options
            .map((option) => ChoiceChip(
          backgroundColor: Color(0xffE3E4F1),
          label: Text(option),
          selected: false,
          onSelected: (_) {},
        ))
            .toList(),
      ),
    );
  }




  @override
  Widget build(BuildContext context) {

        return Scaffold(
          backgroundColor : Colors.white,
          appBar: AppBar(

            title: Text(widget.book.title ,style: TextStyle(color:  Colors.black,

              fontWeight: FontWeight.bold,
            ),),
            backgroundColor: Colors.white,

          ),
          body: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                SizedBox(
                  height: 300,
                  width: double.infinity,
                  child: widget.book.localPath.isNotEmpty
                      ? PDFView(
                    filePath: widget.book.localPath,
                    enableSwipe: true,
                    pageFling: true,
                    fitPolicy: FitPolicy.BOTH,
                    onViewCreated: (PDFViewController pdfViewController) async {
                      _pdfViewController = pdfViewController;
                      if (lastPage != null) {
                        await _pdfViewController?.setPage(lastPage!);
                        print('Jumped to last saved page: $lastPage');
                      }
                    },
                    onPageChanged: (int? page, int? total) {
                      setState(() {
                        currentPage = page ?? 0;
                        totalPages = total;
                      });
                    },
                    fitEachPage: true,
                    onRender: (pages) {
                      setState(() {
                        totalPages = pages;
                      });
                    },
                  )
                      : const Center(child: CircularProgressIndicator()),
                ),

                SizedBox(height: 10),
                Center(
                  child: CustomActionButton(
                    text: "Read Now",
                    width: MediaQuery.of(context).size.width * 0.91,
                    iconAssetPath:
                         'assets/images/book_icon.png',
                    onPressed:(){
                      Navigator.push(context, MaterialPageRoute(builder: (context) => PDFViewerScreen(
                        pdfPath: widget.book.localPath,
                      )));
                    },
                  ),
                ),
                SizedBox(height: 15,),

                buildToggleButtons(),
                SizedBox(height: 10,),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: GestureDetector(
                    onTap: (){
                      Navigator.push(context, MaterialPageRoute(builder: (context) => SpecificChannelPage(
                        // channelName: 'Vindie Stream',
                        creatorId: "",
                        // channelImg: 'assets/images/Logo2.png',
                      )));
                    },
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            Image.asset('assets/images/Logo2.png', height: 50, width: 50,),
                            const SizedBox(width: 10),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text('Vindie Stream'),
                                const SizedBox(height: 3),
                                const Text('965K'),
                              ],
                            ),
                          ],
                        ),

                        Row(
                          children: [
                            CustomActionButton(text: isSubscribed ?  'Subscribe' : 'Subscribed' ,
                              onPressed: _toggleSubscription,
                              width: MediaQuery.of(context).size.width * 0.33,
                              backgroundColor: isSubscribed ? Color(0xff7379BA) : Colors.red,

                              height: 50,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 10),

                // Center(child: Padding(
                //   padding: const EdgeInsets.symmetric(horizontal: 8.0),
                //   child: WatchlistActions(),
                // )),
                const SizedBox(height: 10),
                const SizedBox(height: 10),
                _buildTabContent(),
                const SizedBox(height: 7),
                
              ],
            ),
          ),
        );


  }


  Widget buildToggleButtons() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: Container(
        padding: EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: Colors.grey.shade50,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Row(
          children: List.generate(2, (index) {
            final isSelected = selectedTabIndex == index;
            final iconPaths = [
              "assets/images/info-circle.png",
              "assets/images/book_toggle.png",
            ];
            final labels = ["Info", "Book"];

            return Expanded(
              child: GestureDetector(
                onTap: () {
                  setState(() {
                    selectedTabIndex = index;
                  });
                },
                child: Container(
                  padding: const EdgeInsets.symmetric(vertical: 10),
                  decoration: BoxDecoration(
                    color: isSelected ? const Color(0xffEBEBF5) : Colors.transparent,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Image.asset(iconPaths[index], width: 24, height: 24),
                      const SizedBox(height: 5),
                      Text(
                        labels[index],
                        style: TextStyle(
                          color: isSelected ? Colors.black : Colors.black,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          }),
        ),
      ),
    );
  }

}



class MovieCard extends StatelessWidget {
  final String title;
  final String duration;
  final String videoId;
  final VoidCallback onTap;
  final String thumbnailUrl;

  const MovieCard({
    required this.title,
    required this.duration,
    required this.videoId,
    required this.onTap,
    required this.thumbnailUrl,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 8),
        decoration: BoxDecoration(

          color: Color(0xffEBEBF5),

        ),
        child: Row(
          children: [
            Stack(
              children: [
                Image.network(

                  thumbnailUrl,
                  width: MediaQuery.of(context).size.width * 0.4,
                  height: 120,
                  fit: BoxFit.fill,
                ),
                Positioned.fill(
                  child: Center(
                    child: Icon(
                      Icons.play_circle_fill,
                      color: Colors.white.withOpacity(0.9),
                      size: 36,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 16,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      duration,
                      style: const TextStyle(color: Colors.grey),
                    ),
                  ],
                ),
              ),
            ),

          ],
        ),
      ),
    );
  }
}