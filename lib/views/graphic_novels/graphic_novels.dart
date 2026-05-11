import 'package:flutter/material.dart';

class BookDetailCard extends StatelessWidget {
  final List<BookDetailItem> details;

  const BookDetailCard({Key? key, required this.details}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 5),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(0),
          border: Border.all(color: Colors.black, width: 0.5),
        ),
        child: Column(
          children: [
            for (int i = 0; i < details.length; i++) ...[
              Padding(
                padding:
                const EdgeInsets.symmetric(horizontal: 7, vertical: 4),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Image.asset(
                      details[i].iconPath,
                      color: const Color(0xff323232),
                      width: 22,
                      height: 22,
                    ),
                    const SizedBox(width: 5),
                    Text(
                      '${details[i].label} :  ',
                      style: const TextStyle(
                        fontSize: 16,
                        color: Colors.black,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    Expanded(
                      child: Text(
                        details[i].value,
                        style: const TextStyle(
                          fontSize: 16,
                          color: Colors.blue,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              if (i != details.length - 1)
                const Divider(color: Colors.black, thickness: 0.5),
            ],
          ],
        ),
      ),
    );
  }
}

class BookDetailItem {
  final String iconPath;
  final String label;
  final String value;

  BookDetailItem({
    required this.iconPath,
    required this.label,
    required this.value,
  });
}
