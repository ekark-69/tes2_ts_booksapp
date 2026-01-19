// CHATGPT COPAS

import 'package:flutter/material.dart';
import 'bookmodel.dart';

class BookTile extends StatelessWidget {
  final BookModel? bookModelObj;

  const BookTile({Key? key, required this.bookModelObj}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final volume = bookModelObj?.volumeInfo;
    final imageLinks = volume?.imageLinks;

    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10.0),
      ),
      elevation: 5,
      margin: EdgeInsets.all(10),
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            // LEFT SIDE: TITLE + AUTHOR
            Flexible(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Text(
                    volume?.title ?? "No Title",
                    style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
                  ),

                  SizedBox(height: 4),

                  (volume?.authors != null && volume!.authors!.isNotEmpty)
                      ? Text(
                    "Author(s): ${volume!.authors!.join(", ")}",
                    style: TextStyle(fontSize: 13),
                  )
                      : Text(
                    "Unknown Author",
                    style: TextStyle(fontSize: 13, color: Colors.grey),
                  ),
                ],
              ),
            ),

            SizedBox(width: 10),

            // RIGHT SIDE: THUMBNAIL
            imageLinks?.thumbnail != null
                ? Image.network(
              imageLinks!.thumbnail!,
              width: 60,
              height: 90,
              fit: BoxFit.cover,
            )
                : Container(
              width: 60,
              height: 90,
              color: Colors.grey.shade300,
              child: Icon(Icons.image_not_supported),
            ),
          ],
        ),
      ),
    );
  }
}
