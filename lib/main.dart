import 'package:flutter/material.dart';

import 'modul2/column_widget_page.dart';
import 'modul2/hello_world_page.dart';
import 'modul2/modul2_home_page.dart';
import 'modul2/produk_form_page.dart';
import 'modul2/produk_page.dart';
import 'modul2/row_widget_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Toko Kita',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
        useMaterial3: true,
      ),
      initialRoute: '/',
      routes: {
        '/': (_) => const Modul2HomePage(),
        '/hello': (_) => const HelloWorldPage(),
        '/column': (_) => const ColumnWidgetPage(),
        '/row': (_) => const RowWidgetPage(),
        '/form': (_) => const ProdukFormPage(),
        '/produk': (_) => const ProdukPage(),
      },
    );
  }
}
