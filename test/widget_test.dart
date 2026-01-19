import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

// Ganti impor ini ke file main Anda yang sebenarnya jika berbeda
import 'package:tes2_ts_booksapp/main.dart';

void main() {
  // Ganti nama tes agar lebih relevan
  testWidgets('BooksApp renders correctly and shows title', (WidgetTester tester) async {
    // Build aplikasi BooksApp Anda, bukan MyApp.
    await tester.pumpWidget(const BooksApp());

    // Beri waktu bagi FutureBuilder untuk menyelesaikan pengambilan data (jika ada)
    // dan render ulang UI. pumpAndSettle akan menunggu semua animasi selesai.
    await tester.pumpAndSettle();

    // Verifikasi bahwa judul "Books Listing" muncul di AppBar.
    // Ini adalah tes yang lebih relevan untuk aplikasi Anda.
    expect(find.text('Books Listing'), findsOneWidget);

    // Anda juga bisa memeriksa apakah ikon untuk mengubah tema ada.
    expect(find.byIcon(Icons.dark_mode), findsOneWidget);
  });
}
