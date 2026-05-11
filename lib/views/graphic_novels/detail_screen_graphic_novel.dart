
import 'package:flutter/material.dart';
import '../navigation_screen/navigation_screen.dart';
import '../upload_graphic_novels_mangas_screen/upload_graphic_novels_mangas_screen.dart';
import 'graphic_novel_pdf.dart';
import 'graphic_novels.dart';

class ComicDetailScreen extends StatefulWidget {
  final String img;
  final String name;

  const ComicDetailScreen({super.key, required this.img, required this.name});
  @override
  _ComicDetailScreenState createState() => _ComicDetailScreenState();
}

class _ComicDetailScreenState extends State<ComicDetailScreen> {
  String _selectedStatus = "On Wish List";

  void _showCollectionStatusDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setState) {
            return AlertDialog(
              title: const Text("Change Collection Status",
                  style: TextStyle(fontWeight: FontWeight.bold)),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  _buildStatusOption(context, setState, "In Collection", Icons.check),
                  _buildStatusOption(context, setState, "For Sale", Icons.attach_money),
                  _buildStatusOption(context, setState, "On Wish List", Icons.list),
                  _buildStatusOption(context, setState, "On Order", Icons.shopping_cart),
                  _buildStatusOption(context, setState, "Not in Collection", Icons.close),
                ],
              ),
            );
          },
        );
      },
    );
  }

  Widget _buildStatusOption(BuildContext context, StateSetter setState, String title, IconData icon) {
    bool isSelected = _selectedStatus == title;

    return ListTile(
      leading: Icon(icon, color: isSelected ? const Color(0xff6a11cb) : Colors.black),
      title: Text(
        title,
        style: TextStyle(color: isSelected ? const Color(0xff6a11cb) : Colors.black),
      ),
      trailing: isSelected ? const Icon(Icons.check, color: Color(0xff6a11cb)) : null,
      onTap: () {
        setState(() {
          _selectedStatus = isSelected ? "" : title; // Toggle selection
        });
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.blue.shade50,
        onPressed: (){
          Navigator.push(context, MaterialPageRoute(builder: (context) => UploadScreen()));
        }, child: Icon(Icons.cloud_upload, color: Color(0xff6a11cb),),),
      backgroundColor: Color(0xff6a11cb),
      appBar: AppBar(
        leading: IconButton(onPressed: (){
          Navigator.push(context, MaterialPageRoute(builder: (context) => NavigationScreen()));
        }, icon: Icon(Icons.arrow_back, color: Colors.white,)),
        centerTitle: true,
          backgroundColor: Color(0xff6a11cb),
          title: const Text('Graphic Novels', style: TextStyle(color: Colors.white,
      fontWeight: FontWeight.bold,
      ),)),
      body: Padding(
        padding: const EdgeInsets.all(10.0),
        child: ListView(
          children: [
            _buildComicInfo(),
            const SizedBox(height: 10),
            _buildSectionTitle("Plot",),
            _buildPlot(),
            const SizedBox(height: 10),
            _buildSectionTitle("Creators"),
            _buildCreatorsList(),
            const SizedBox(height: 10),
            // _buildBookDetails(),
            const SizedBox(height: 20),
            _buildOpenPDFButton(),
          ],
        ),
      ),
    );
  }

  /// Comic Information Widget
  Widget _buildComicInfo() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 160,
          height: 195,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            // image: DecorationImage(image: AssetImage("assets/images/title.jpg", ),fit: BoxFit.fill),
            image: DecorationImage(image: AssetImage(widget.img, ),fit: BoxFit.fill),
          ),
        ),

        SizedBox(width: 10),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
               Text(
                widget.name,
                style: TextStyle(color: Colors.white,fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const Text(
                "World Without Superman - The Sleepers, Part 4",
                style: TextStyle(color: Colors.white),
              ),
              const SizedBox(height: 5),
              const Text("DC Comics", style: TextStyle(color: Colors.white),),
              const Text("Release: Jun 10, 2009", style: TextStyle(color: Colors.white),),
              const Text("Cover: Aug 2009", style: TextStyle(color: Colors.white),),
              const Text("#878", style: TextStyle(color: Colors.white),),
              const SizedBox(height: 5),
              Row(
                children: [
                  const Icon(Icons.attach_money, size: 16, color: Colors.white,),
                  const Text("4.95", style: TextStyle(color: Colors.white,),),
                  const Spacer(),
                  GestureDetector(
                    onTap: () => _showCollectionStatusDialog(context),
                    child: Container(
                      padding: const EdgeInsets.all(5),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(5),
                        boxShadow: const [BoxShadow(color: Colors.grey, blurRadius: 2)],
                      ),
                      child: const Icon(Icons.list, color: Color(0xff6a11cb)),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }

  /// Section Title Widget
  Widget _buildSectionTitle(String title) {
    return Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: Colors.white,));
  }

  /// Plot Widget
  Widget _buildPlot() {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5.0, horizontal: 3),
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 12, horizontal: 8),
        width: double.infinity,
        decoration: BoxDecoration(
          color: Color(0xff6a11cb),
          borderRadius: BorderRadius.circular(7),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 10,
              spreadRadius: 5,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        child: const Text(
          style: TextStyle(color: Colors.white,),
          "Nightwing and Flamebird meet Nadira Vo-Dim and Az-Rel, the Bonnie and Clyde of Krypton. "
              "They've got all of your powers but absolutely none of your morals.",
          textAlign: TextAlign.justify,
        ),
      ),
    );
  }

  // Widget _buildCreatorsList() {
  //   final creators = {
  //     "Writer": "Greg Rucka",
  //     "Artist": "Diego Olmos",
  //     "Colorist": "Rod Reis",
  //     "Letterer": "Rob Leigh",
  //     "Cover Artist": "Andrew Robinson",
  //     "Editor": "Matt Idelson",
  //     "Editor In Chief": "Dan DiDio",
  //
  //   };
  //
  //   return Column(
  //     children: creators.entries.map((entry) => _buildCreatorRow(entry.key, entry.value)).toList(),
  //   );
  // }
  // /// Creator Row Widget
  // Widget _buildCreatorRow(String role, String name) {
  //   return Padding(
  //     padding: const EdgeInsets.symmetric(vertical: 5.0, horizontal: 3),
  //     child: Container(
  //       padding: EdgeInsets.symmetric(vertical: 12, horizontal: 8),
  //       width: double.infinity,
  //       decoration: BoxDecoration(
  //         color: Color(0xff6a11cb),
  //         borderRadius: BorderRadius.circular(7),
  //         boxShadow: [
  //           BoxShadow(
  //             color: Colors.black.withOpacity(0.1),
  //             blurRadius: 10,
  //             spreadRadius: 5,
  //             offset: const Offset(0, 5),
  //           ),
  //         ],
  //       ),
  //       child: Row(
  //         children: [
  //           Expanded(flex: 2, child: Text(role, style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.white))),
  //           Expanded(flex: 3, child: Text(name, style: TextStyle(color: Colors.white),)),
  //         ],
  //       ),
  //     ),
  //   );
  // }


  final Map<String, IconData> roleIcons = {
    "Writer": Icons.edit,
    "Artist": Icons.brush,
    "Colorist": Icons.palette,
    "Letterer": Icons.text_fields,
    "Cover Artist": Icons.image,
    "Editor": Icons.check,
    "Editor In Chief": Icons.star,
  };

  /// Builds the list of creators
  Widget _buildCreatorsList() {
    final creators = {
      "Writer": "Greg Rucka",
      "Artist": "Diego Olmos",
      "Colorist": "Rod Reis",
      "Letterer": "Rob Leigh",
      "Cover Artist": "Andrew Robinson",
      "Editor": "Matt Idelson",
      "Editor In Chief": "Dan DiDio",
    };

    return Column(
      children: creators.entries
          .map((entry) => _buildCreatorRow(entry.key, entry.value))
          .toList(),
    );
  }

  /// Creator Row Widget with dynamic icons
  Widget _buildCreatorRow(String role, String name) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5.0, horizontal: 3),
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 12, horizontal: 8),
        width: double.infinity,
        decoration: BoxDecoration(
          color: Color(0xff6a11cb),
          borderRadius: BorderRadius.circular(7),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 10,
              spreadRadius: 5,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        child: Row(
          children: [
            Icon(
              roleIcons[role] ?? Icons.person, // Default to person icon if role not found
              color: Colors.white,
            ),
            SizedBox(width: 8), // Spacing
            Expanded(
              flex: 2,
              child: Text(
                role,
                style: const TextStyle(
                    fontWeight: FontWeight.bold, color: Colors.white),
              ),
            ),
            Expanded(
              flex: 3,
              child: Text(
                name,
                style: TextStyle(color: Colors.white),
              ),
            ),
          ],
        ),
      ),
    );
  }


  /// Book Details Widget
  Widget _buildBookDetails() {
    return BookDetailCard(
      details: [
        BookDetailItem(iconPath: 'assets/images/profileicon.png', label: 'Author', value: 'Rabail Rani'),
        BookDetailItem(iconPath: 'assets/images/publish.png', label: 'Published', value: 'August 2021'),
        BookDetailItem(iconPath: 'assets/images/price.png', label: 'Price', value: 'Rs 1,700 PKR'),
        BookDetailItem(iconPath: 'assets/images/isbn.png', label: 'ISBN', value: '978-969-749-142-1'),
        BookDetailItem(iconPath: 'assets/images/language.png', label: 'Language', value: 'Urdu'),
        BookDetailItem(iconPath: 'assets/images/bookpageround.png', label: 'Total Pages', value: '654'),
        BookDetailItem(iconPath: 'assets/images/paperquality.png', label: 'Paper Quality', value: 'Imported Cream Book Paper'),
        BookDetailItem(iconPath: 'assets/images/binding.png', label: 'Binding', value: 'Paperback Perfect Bound'),
        BookDetailItem(iconPath: 'assets/images/genre.png', label: 'Genre', value: 'Novel, Urdu'),
      ],
    );
  }

  /// Open PDF Button
  Widget _buildOpenPDFButton() {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton.icon(
        onPressed: () {
          Navigator.push(context, MaterialPageRoute(builder: (context) => PdfViewerScreen(
            img: widget.img,
            name: widget.name,
          )));
        },
        icon: const Icon(Icons.picture_as_pdf_rounded, color: Colors.black),
        label: const Text("Open PDF", style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600,
        color: Colors.black)),
        style: ElevatedButton.styleFrom(
          backgroundColor:  Colors.blue.shade50,
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          padding: const EdgeInsets.symmetric(vertical: 12),
        ),
      ),
    );
  }
}
